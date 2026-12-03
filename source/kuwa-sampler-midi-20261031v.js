var MIDI_ENGINE_KIND="sampler";
// Local MIDI/MPE handling: no LLM, network or MCP in the performance path.
autowatch=0;inlets=1;outlets=2;
var V=[],held={},channels=[],serial=0,status=0,bytes=[],root=0,scaleNotes=[0,2,4,5,7,9,11];
var settings={bendrange:48,masterrange:2,follow:1,playmode:0,harmony:0,slot:0,capturelength:4,capture_mode:0,release:1.3,source_root:60,autotrim:0,zone:0,autobend:1};
var sample={head:0,length:8000,root:60,ready:0,peak:0,trim:0}, releaseTask=null,voiceTasks=[],auditionForce=false;
for(var i=0;i<16;i++)channels.push({bend:0,pressure:0,slide:.5,sustain:false,rpnMSB:127,rpnLSB:127,range:null,rangeCents:0,bendRaw:0});
for(var i=0;i<12;i++)V.push({on:false,stamp:0,ch:0,key:0,note:60,pending:false,released:true,releaseStamp:0});
function send(k,v){outlet(0,k,v);}
function master(){return settings.zone===1?15:0;}
function range(ch){return settings.autobend&&channels[ch].range!==null?channels[ch].range+channels[ch].rangeCents/100:(ch===master()?settings.masterrange:settings.bendrange);}
var lastTouch={ch:0,key:0,velocity:0,pressure:0,slide:.5,bend:0},touchTask=null;
function touchStatus(){
    var o=this.patcher.getnamed('performance_status');if(!o)return;
    var count=0;for(var i=0;i<V.length;i++)if(V[i].on)count++;
    o.message('set',count+' voices / Ch '+(lastTouch.ch+1)+' / V '+lastTouch.velocity+' / X '+lastTouch.bend.toFixed(2)+' st / Y '+Math.round(lastTouch.slide*127)+' / Z '+Math.round(lastTouch.pressure*127));
}
function command(){var a=arrayfromargs(arguments);outlet(1,a);}
function statuslabel(s){var o=this.patcher.getnamed('sample_status');if(o)o.message('set',s);}
function slotstate(head,length,sourceRoot,ready,peak,trim,levelGain,capturePeak){
    sample={head:head,length:length,root:sourceRoot,ready:ready,peak:peak,trim:Math.max(0,Number(trim)||0)};
    sample.gain=Math.max(.1258925,Math.min(7.94328235,Number(levelGain)||1));send('samplegain',settings.autolevel?sample.gain:1);send('head',head);send('sampleframes',length);send('sourceroot',sourceRoot);
    var label=this.patcher.getnamed('input_level');if(label)label.message('set','INPUT '+(peak>.00001?(20*Math.log(peak)/Math.LN10).toFixed(1)+' dB':'silent'));
    statuslabel(ready>0?'READY / play MIDI or Audition / source '+sourceRoot.toFixed(1):ready<0?'CAPTURING / wait for READY':'INPUT LIVE / press Capture');
}
function scale(r,count,list){root=r;scaleNotes=String(list).split(' ').map(Number);}
function snap(note){
    if(!settings.follow)return note;
    var best=note,dist=999;
    for(var n=note-6;n<=note+6;n++)if(scaleNotes.indexOf(((n-root)%12+12)%12)>=0&&Math.abs(n-note)<dist){best=n;dist=Math.abs(n-note);}
    return best;
}
function chord(note){
    if(settings.harmony<=0||settings.harmony===3)return [snap(note)];
    var base=snap(note),degrees=[];
    for(var n=base;n<=base+30;n++)if(scaleNotes.indexOf(((n-root)%12+12)%12)>=0)degrees.push(n);
    return settings.harmony===2?[degrees[0],degrees[2],degrees[4],degrees[6]]:[degrees[0],degrees[2],degrees[4]];
}
function noteon(key,vel,ch){
    if(MIDI_ENGINE_KIND==='sampler'&&sample.ready<=0)return;
    if(releaseTask)releaseTask.cancel();
    if(MIDI_ENGINE_KIND==='sampler')command('grab');
    var notes=MIDI_ENGINE_KIND==='sampler'?chord(key):[snap(key)];
    for(var j=0;j<notes.length;j++){
        var index=-1;
        if(settings.playmode===1&&MIDI_ENGINE_KIND==='attractor')index=0;
        if(index<0){for(var i=0;i<12;i++)if(!V[i].on&&(index<0||V[i].releaseStamp<V[index].releaseStamp))index=i;}
        if(index<0){index=0;for(var i=1;i<12;i++)if(V[i].stamp<V[index].stamp)index=i;}
        if(voiceTasks[index])voiceTasks[index].cancel();
        var v=V[index];v.on=true;v.released=false;v.stamp=++serial;v.ch=ch;v.key=key;v.note=notes[j];v.pending=false;
        send('note'+index,notes[j]);send('velocity'+index,vel/127);send('bend'+index,ch===master()?0:channels[ch].bend);
        send('pressure'+index,channels[ch].pressure);send('slide'+index,channels[ch].slide);
        if(MIDI_ENGINE_KIND==='sampler'){
            send('start'+index,sample.head);send('root'+index,settings.autopitch?sample.root:settings.manualroot);send('length'+index,Math.max(1,sample.length-(settings.autotrim?sample.trim:0)));
        }
        send('trigger'+index,serial);
        send('gate'+index,1);
        v.oneShot=MIDI_ENGINE_KIND==='sampler'&&!settings.sampleloop;
        if(v.oneShot)scheduleVoiceEnd(index,v.stamp);
    }
    held[ch+':'+key]={key:key,vel:vel,ch:ch,stamp:serial};
    lastTouch={ch:ch,key:key,velocity:vel,pressure:channels[ch].pressure,slide:channels[ch].slide,bend:channels[ch].bend};
}
function releaseVoice(i){if(voiceTasks[i])voiceTasks[i].cancel();V[i].releaseStamp=++serial;V[i].on=false;V[i].released=true;V[i].pending=false;send('gate'+i,0);}
function noteoff(key,ch){
    delete held[ch+':'+key];
    for(var i=0;i<12;i++)if(V[i].on&&V[i].key===key&&V[i].ch===ch){
        if(V[i].oneShot&&!auditionForce){V[i].released=true;}else if(channels[ch].sustain||channels[master()].sustain)V[i].pending=true;else releaseVoice(i);
    }
    if(MIDI_ENGINE_KIND==='attractor'&&settings.playmode===1&&!V[0].on){
        var last=null;for(var h in held)if(!last||held[h].stamp>last.stamp)last=held[h];
        if(last)noteon(last.key,last.vel,last.ch);
    }
    if(MIDI_ENGINE_KIND==='sampler'&&Object.keys(held).length===0){
        releaseTask=new Task(function(){resumeIfIdle();},this);
        releaseTask.schedule(Math.min(5000,settings.release*1000));
    }
}
function expression(ch,key,value){
    channels[ch][key]=value;
    if(ch===lastTouch.ch)lastTouch[key]=value;
    if(ch===master()&&key==='bend'){send('masterbend',value);return;}
    for(var i=0;i<12;i++)if(V[i].on&&!V[i].released&&(V[i].ch===ch||ch===master()))send(key+i,value);
}
function message(type,ch,a,b){
    if(type===9&&b>0)noteon(a,b,ch);else if(type===8||(type===9&&b===0))noteoff(a,ch);
    else if(type===14){channels[ch].bendRaw=((a+b*128)-8192)/8192;expression(ch,'bend',channels[ch].bendRaw*range(ch));}
    else if(type===13)expression(ch,'pressure',a/127);
    else if(type===10){for(var i=0;i<12;i++)if(V[i].on&&V[i].ch===ch&&V[i].key===a)send('pressure'+i,b/127);if(ch===lastTouch.ch&&a===lastTouch.key)lastTouch.pressure=b/127;}
    else if(type===11){
        if(a===74)expression(ch,'slide',b/127);
        if(a===101)channels[ch].rpnMSB=b;if(a===100)channels[ch].rpnLSB=b;
        if((a===6||a===38)&&channels[ch].rpnMSB===0&&channels[ch].rpnLSB===0){
            if(a===6)channels[ch].range=Math.max(0,Math.min(96,b));else channels[ch].rangeCents=Math.min(99,b);
            expression(ch,'bend',channels[ch].bendRaw*range(ch));
        }
        if(a===64){channels[ch].sustain=b>=64;if(b<64)for(var i=0;i<12;i++)if(V[i].pending&&(V[i].ch===ch||ch===master())&&!channels[V[i].ch].sustain&&!channels[master()].sustain)releaseVoice(i);}
        if(a===120||a===123)panic(0);
    }
}
function msg_int(v){
    if(v>=248)return;
    if(v>=128){status=v<240?v:0;bytes=[];return;}
    if(!status)return;bytes.push(v);var type=status>>4,needed=(type===12||type===13)?1:2;
    if(bytes.length===needed){message(type,status&15,bytes[0],bytes[1]||0);bytes=[];}
}
function sample_capture(v){if(v>0)command('capture',settings.capturelength,settings.capture_mode);}
function slot(v){panic(0);settings.slot=Math.max(0,Math.min(7,Math.floor(v)));var o=this.patcher.getnamed('sample_receive');if(o)o.message('set','emuk_sample_state_'+(settings.slot+1));o=this.patcher.getnamed('sample_commands');if(o)o.message('send','emuk_sample_cmd_'+(settings.slot+1));send('slot',settings.slot);sample.ready=0;statuslabel('Select source slot / waiting');}
function panic(v){cancelAudition();for(var i=0;i<12;i++)releaseVoice(i);held={};for(var i=0;i<16;i++){channels[i].sustain=false;channels[i].bend=0;channels[i].bendRaw=0;}send('masterbend',0);send('panic',v||0);if(MIDI_ENGINE_KIND==='sampler')command('ungrab');}
function anything(){var a=arrayfromargs(arguments),k=messagename;if(k==='ready'){if(MIDI_ENGINE_KIND==='sampler')slot(settings.slot);else panic(0);if(!touchTask){touchTask=new Task(touchStatus,this);touchTask.interval=50;touchTask.repeat();}return;}if(k==='zone')panic(0);settings[k]=a[0];if(k==='autolevel')send('samplegain',settings.autolevel?(sample.gain||1):1);}
function notifydeleted(){panic(0);if(releaseTask)releaseTask.cancel();if(touchTask)touchTask.cancel();}

// Audition the captured root through the actual sampler voice without a keyboard.
var auditionTask=null, auditionKey=-1;
function cancelAudition(){
 if(auditionTask)auditionTask.cancel();auditionTask=null;
 var key=auditionKey;auditionKey=-1;if(key>=0){auditionForce=true;noteoff(key,master());auditionForce=false;}
 var o=this.patcher.getnamed('audition');if(o)o.message('set',0);
}
function audition(v){
 cancelAudition();if(!v||sample.ready<=0){if(v)statuslabel('NO SAMPLE / Capture from the matching audio Slot first');return;}
 auditionKey=Math.max(0,Math.min(127,Math.round(settings.autopitch?sample.root:settings.manualroot)));
 noteon(auditionKey,90,master());var o=this.patcher.getnamed('audition');if(o)o.message('set',1);
 var ms=Math.max(1,sample.length-(settings.autotrim?sample.trim:0)),speed=Math.max(.25,Math.min(4,Number(settings.playbackrate)||1));
 if(settings.timemode>0&&settings.stretchbeats){var beats=settings.stretchbeats<0?-settings.stretchbeats*(settings.barbeats||4):settings.stretchbeats;ms=beats*60000/Math.max(30,Math.min(300,settings.tempo||120));}else ms/=speed;
 auditionTask=new Task(cancelAudition,this);auditionTask.schedule(Math.min(128000,Math.max(100,ms)));
}

function resumeIfIdle(){if(Object.keys(held).length)return;for(var i=0;i<V.length;i++)if(V[i].on)return;command('ungrab');}
function voiceDuration(v){var ms=Math.max(1,sample.length-(settings.autotrim?sample.trim:0)),rate=Math.max(.25,Math.min(4,Number(settings.playbackrate)||1));
 if(settings.timemode>0){if(settings.stretchbeats){var beats=settings.stretchbeats<0?-settings.stretchbeats*(settings.barbeats||4):settings.stretchbeats;ms=beats*60000/Math.max(30,Math.min(300,settings.tempo||120));}else ms/=rate;}
 else{var source=settings.autopitch?sample.root:settings.manualroot;ms/=Math.pow(2,(v.note+(channels[v.ch].bend||0)-(Number(source)||60))/12)*rate;}
 return Math.max(1,Math.min(512000,ms));}
function scheduleVoiceEnd(i,stamp){var task=new Task(function(){if(V[i].stamp!==stamp)return;releaseVoice(i);resumeIfIdle();},this);voiceTasks[i]=task;task.schedule(voiceDuration(V[i])+Math.max(.025,settings.release||.3)*3000);}
