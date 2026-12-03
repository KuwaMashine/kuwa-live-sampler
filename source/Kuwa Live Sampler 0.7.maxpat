{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 1,
      "revision": 2,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      80,
      80,
      1250,
      850
    ],
    "openrect": [
      0,
      0,
      720,
      169
    ],
    "bglocked": 0,
    "openinpresentation": 1,
    "default_fontsize": 10,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      8.0,
      8.0
    ],
    "gridsnaponopen": 1,
    "objectsnaponopen": 1,
    "statusbarvisible": 2,
    "toolbarvisible": 1,
    "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0,
    "righttoolbarpinned": 0,
    "bottomtoolbarpinned": 0,
    "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0,
    "boxanimatetime": 500,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "devicewidth": 720,
    "description": "",
    "digest": "",
    "tags": "",
    "style": "",
    "subpatcher_template": "",
    "title": "Max Instrument",
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "dsp.gen",
            "rect": [
              80,
              80,
              1000,
              700
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "codebox",
                  "patching_rect": [
                    100,
                    70,
                    850,
                    540
                  ],
                  "code": "// VOICE SCOPED LOCALS\n\n\n// Bounded 5 ms note transitions, 2026-11-17.\nHistory previousL0(0),previousR0(0),handoverL0(0),handoverR0(0),handoverPhase0(1),handoverSeen0(0);\nHistory previousL1(0),previousR1(0),handoverL1(0),handoverR1(0),handoverPhase1(1),handoverSeen1(0);\nHistory previousL2(0),previousR2(0),handoverL2(0),handoverR2(0),handoverPhase2(1),handoverSeen2(0);\nHistory previousL3(0),previousR3(0),handoverL3(0),handoverR3(0),handoverPhase3(1),handoverSeen3(0);\nHistory previousL4(0),previousR4(0),handoverL4(0),handoverR4(0),handoverPhase4(1),handoverSeen4(0);\nHistory previousL5(0),previousR5(0),handoverL5(0),handoverR5(0),handoverPhase5(1),handoverSeen5(0);\nHistory previousL6(0),previousR6(0),handoverL6(0),handoverR6(0),handoverPhase6(1),handoverSeen6(0);\nHistory previousL7(0),previousR7(0),handoverL7(0),handoverR7(0),handoverPhase7(1),handoverSeen7(0);\nHistory previousL8(0),previousR8(0),handoverL8(0),handoverR8(0),handoverPhase8(1),handoverSeen8(0);\nHistory previousL9(0),previousR9(0),handoverL9(0),handoverR9(0),handoverPhase9(1),handoverSeen9(0);\nHistory previousL10(0),previousR10(0),handoverL10(0),handoverR10(0),handoverPhase10(1),handoverSeen10(0);\nHistory previousL11(0),previousR11(0),handoverL11(0),handoverR11(0),handoverPhase11(1),handoverSeen11(0);\nParam slot(0),sampleloop(0),reverse(0),attack(.008),release(.3),tone(12000),output(-9),panic(0),masterbend(0),pressureDepth(.3),samplegain(1);\nParam timemode(0),stretchbeats(0),playbackrate(1),grainms(60),autotrim(0);\nParam head(0),sampleframes(1),sourceroot(60),capture_mode(0),capturelength(4),sample_capture(0),harmony(0),autopitch(1),manualroot(60),bendrange(48),masterrange(2);\nParam tempo(120),running(0),barbeats(4),scalehost(0),scalecount(7);\nParam s0(0),s1(2),s2(4),s3(5),s4(7),s5(9),s6(11),s7(0),s8(0),s9(0),s10(0),s11(0);\nHistory outputGain(.35),mutegain(1);\nBuffer sample1(\"emuk_live_sample_1\");\nBuffer sample2(\"emuk_live_sample_2\");\nBuffer sample3(\"emuk_live_sample_3\");\nBuffer sample4(\"emuk_live_sample_4\");\nBuffer sample5(\"emuk_live_sample_5\");\nBuffer sample6(\"emuk_live_sample_6\");\nBuffer sample7(\"emuk_live_sample_7\");\nBuffer sample8(\"emuk_live_sample_8\");\n\nParam note0(60),velocity0(0),gate0(0),bend0(0),pressure0(.5),slide0(.5),start0(0),root0(60),length0(1),trigger0(0);\nHistory age0(0),outAge0(0),grainAnchorOne0(0),grainAnchorTwo0(0),grainPhaseOne0(1),grainPhaseTwo0(1),lastTrigger0(0),env0(0),lpL0(0),lpR0(0),smoothBend0(0);\n\nParam note1(60),velocity1(0),gate1(0),bend1(0),pressure1(.5),slide1(.5),start1(0),root1(60),length1(1),trigger1(0);\nHistory age1(0),outAge1(0),grainAnchorOne1(0),grainAnchorTwo1(0),grainPhaseOne1(1),grainPhaseTwo1(1),lastTrigger1(0),env1(0),lpL1(0),lpR1(0),smoothBend1(0);\n\nParam note2(60),velocity2(0),gate2(0),bend2(0),pressure2(.5),slide2(.5),start2(0),root2(60),length2(1),trigger2(0);\nHistory age2(0),outAge2(0),grainAnchorOne2(0),grainAnchorTwo2(0),grainPhaseOne2(1),grainPhaseTwo2(1),lastTrigger2(0),env2(0),lpL2(0),lpR2(0),smoothBend2(0);\n\nParam note3(60),velocity3(0),gate3(0),bend3(0),pressure3(.5),slide3(.5),start3(0),root3(60),length3(1),trigger3(0);\nHistory age3(0),outAge3(0),grainAnchorOne3(0),grainAnchorTwo3(0),grainPhaseOne3(1),grainPhaseTwo3(1),lastTrigger3(0),env3(0),lpL3(0),lpR3(0),smoothBend3(0);\n\nParam note4(60),velocity4(0),gate4(0),bend4(0),pressure4(.5),slide4(.5),start4(0),root4(60),length4(1),trigger4(0);\nHistory age4(0),outAge4(0),grainAnchorOne4(0),grainAnchorTwo4(0),grainPhaseOne4(1),grainPhaseTwo4(1),lastTrigger4(0),env4(0),lpL4(0),lpR4(0),smoothBend4(0);\n\nParam note5(60),velocity5(0),gate5(0),bend5(0),pressure5(.5),slide5(.5),start5(0),root5(60),length5(1),trigger5(0);\nHistory age5(0),outAge5(0),grainAnchorOne5(0),grainAnchorTwo5(0),grainPhaseOne5(1),grainPhaseTwo5(1),lastTrigger5(0),env5(0),lpL5(0),lpR5(0),smoothBend5(0);\n\nParam note6(60),velocity6(0),gate6(0),bend6(0),pressure6(.5),slide6(.5),start6(0),root6(60),length6(1),trigger6(0);\nHistory age6(0),outAge6(0),grainAnchorOne6(0),grainAnchorTwo6(0),grainPhaseOne6(1),grainPhaseTwo6(1),lastTrigger6(0),env6(0),lpL6(0),lpR6(0),smoothBend6(0);\n\nParam note7(60),velocity7(0),gate7(0),bend7(0),pressure7(.5),slide7(.5),start7(0),root7(60),length7(1),trigger7(0);\nHistory age7(0),outAge7(0),grainAnchorOne7(0),grainAnchorTwo7(0),grainPhaseOne7(1),grainPhaseTwo7(1),lastTrigger7(0),env7(0),lpL7(0),lpR7(0),smoothBend7(0);\n\nParam note8(60),velocity8(0),gate8(0),bend8(0),pressure8(.5),slide8(.5),start8(0),root8(60),length8(1),trigger8(0);\nHistory age8(0),outAge8(0),grainAnchorOne8(0),grainAnchorTwo8(0),grainPhaseOne8(1),grainPhaseTwo8(1),lastTrigger8(0),env8(0),lpL8(0),lpR8(0),smoothBend8(0);\n\nParam note9(60),velocity9(0),gate9(0),bend9(0),pressure9(.5),slide9(.5),start9(0),root9(60),length9(1),trigger9(0);\nHistory age9(0),outAge9(0),grainAnchorOne9(0),grainAnchorTwo9(0),grainPhaseOne9(1),grainPhaseTwo9(1),lastTrigger9(0),env9(0),lpL9(0),lpR9(0),smoothBend9(0);\n\nParam note10(60),velocity10(0),gate10(0),bend10(0),pressure10(.5),slide10(.5),start10(0),root10(60),length10(1),trigger10(0);\nHistory age10(0),outAge10(0),grainAnchorOne10(0),grainAnchorTwo10(0),grainPhaseOne10(1),grainPhaseTwo10(1),lastTrigger10(0),env10(0),lpL10(0),lpR10(0),smoothBend10(0);\n\nParam note11(60),velocity11(0),gate11(0),bend11(0),pressure11(.5),slide11(.5),start11(0),root11(60),length11(1),trigger11(0);\nHistory age11(0),outAge11(0),grainAnchorOne11(0),grainAnchorTwo11(0),grainPhaseOne11(1),grainPhaseTwo11(1),lastTrigger11(0),env11(0),lpL11(0),lpR11(0),smoothBend11(0);\nl=0;r=0;outputGain+=(pow(10,output/20)-outputGain)*(1-exp(-1/(samplerate*.02)));\nmutegain+=((panic>0?0:1)-mutegain)*(1-exp(-1/(samplerate*.003)));bufferLength=dim(sample1);\nif(slot==1){bufferLength=dim(sample2);}\nif(slot==2){bufferLength=dim(sample3);}\nif(slot==3){bufferLength=dim(sample4);}\nif(slot==4){bufferLength=dim(sample5);}\nif(slot==5){bufferLength=dim(sample6);}\nif(slot==6){bufferLength=dim(sample7);}\nif(slot==7){bufferLength=dim(sample8);}\n\n// Branch-free voice processing; inactive instrument is disabled by rack selection.\nif(trigger0!=lastTrigger0){age0=0;outAge0=0;grainPhaseOne0=1;grainPhaseTwo0=1;lastTrigger0=trigger0;}\nsmoothBend0+=(bend0+masterbend-smoothBend0)*(1-exp(-1/(samplerate*.007)));\nratio_v0=pow(2,(note0+smoothBend0-root0)/12);\nwindow_v0=min(max(1,length0*samplerate/1000),max(1,bufferLength));\ntargetDuration_v0=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v0/clamp(playbackrate,.25,4);\ngrainLength_v0=clamp(grainms,20,120)*samplerate/1000;\ngp1_v0=wrap(outAge0/grainLength_v0,0,1);gp2_v0=wrap(gp1_v0+.5,0,1);\nif(gp1_v0<grainPhaseOne0){grainAnchorOne0=age0-gp1_v0*grainLength_v0*ratio_v0;}\nif(gp2_v0<grainPhaseTwo0){grainAnchorTwo0=age0-gp2_v0*grainLength_v0*ratio_v0;}\ngrainPhaseOne0=gp1_v0;grainPhaseTwo0=gp2_v0;\nraw1_v0=wrap(grainAnchorOne0+gp1_v0*grainLength_v0*ratio_v0,0,window_v0);raw2_v0=wrap(grainAnchorTwo0+gp2_v0*grainLength_v0*ratio_v0,0,window_v0);\npos1_v0=wrap(start0*samplerate/1000-window_v0+(reverse>0?window_v0-1-raw1_v0:raw1_v0),0,max(1,bufferLength));\npos2_v0=wrap(start0*samplerate/1000-window_v0+(reverse>0?window_v0-1-raw2_v0:raw2_v0),0,max(1,bufferLength));\nweight1_v0=.5-.5*cos(gp1_v0*twopi);weight2_v0=1-weight1_v0;\npos_v0=wrap(start0*samplerate/1000-window_v0+(reverse>0?window_v0-1-wrap(age0,0,window_v0):wrap(age0,0,window_v0)),0,max(1,bufferLength));\na_v0=0;b_v0=0;\nif(slot==0){\n    if(timemode>0){a_v0=peek(sample1,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample1,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample1,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample1,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample1,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample1,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v0=peek(sample2,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample2,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample2,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample2,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample2,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample2,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v0=peek(sample3,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample3,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample3,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample3,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample3,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample3,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v0=peek(sample4,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample4,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample4,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample4,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample4,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample4,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v0=peek(sample5,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample5,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample5,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample5,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample5,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample5,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v0=peek(sample6,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample6,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample6,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample6,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample6,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample6,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v0=peek(sample7,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample7,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample7,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample7,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample7,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample7,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v0=peek(sample8,pos1_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample8,pos2_v0,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;\n        b_v0=peek(sample8,pos1_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v0+peek(sample8,pos2_v0,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v0;}\n    else{a_v0=peek(sample8,pos_v0,0,interp=\"linear\",boundmode=\"wrap\");b_v0=peek(sample8,pos_v0,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v0=gate0>0&&(sampleloop>0||(timemode>0?outAge0<targetDuration_v0:age0<window_v0))?1:0;\nenv0+=(target_v0-env0)*(1-exp(-1/(samplerate*(target_v0>env0?max(.003,attack):max(.025,release)))));\ncut_v0=clamp(tone*pow(2,(slide0-.5)*3),100,min(16000,samplerate*.4));coeff_v0=1-exp(-2*pi*cut_v0/samplerate);\nlpL0+=(a_v0-lpL0)*coeff_v0;lpR0+=(b_v0-lpR0)*coeff_v0;\namp_v0=env0*velocity0*(1+pressure0*pressureDepth*.6)*samplegain;\namp_v0*=sampleloop>0?1:clamp((timemode>0?targetDuration_v0-outAge0:window_v0-age0)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger0!=handoverSeen0){handoverL0=previousL0;handoverR0=previousR0;handoverPhase0=0;handoverSeen0=trigger0;}\nhandoverMix0=handoverPhase0*handoverPhase0*(3-2*handoverPhase0);\nnextL0=mix(handoverL0,lpL0*amp_v0,handoverMix0);nextR0=mix(handoverR0,lpR0*amp_v0,handoverMix0);\nhandoverPhase0=min(1,handoverPhase0+1/(samplerate*.005));\npreviousL0=nextL0;previousR0=nextR0;l+=nextL0;r+=nextR0;age0+=timemode>0?window_v0/max(1,targetDuration_v0):ratio_v0*clamp(playbackrate,.25,4);outAge0+=1;\n\n\n\nif(trigger1!=lastTrigger1){age1=0;outAge1=0;grainPhaseOne1=1;grainPhaseTwo1=1;lastTrigger1=trigger1;}\nsmoothBend1+=(bend1+masterbend-smoothBend1)*(1-exp(-1/(samplerate*.007)));\nratio_v1=pow(2,(note1+smoothBend1-root1)/12);\nwindow_v1=min(max(1,length1*samplerate/1000),max(1,bufferLength));\ntargetDuration_v1=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v1/clamp(playbackrate,.25,4);\ngrainLength_v1=clamp(grainms,20,120)*samplerate/1000;\ngp1_v1=wrap(outAge1/grainLength_v1,0,1);gp2_v1=wrap(gp1_v1+.5,0,1);\nif(gp1_v1<grainPhaseOne1){grainAnchorOne1=age1-gp1_v1*grainLength_v1*ratio_v1;}\nif(gp2_v1<grainPhaseTwo1){grainAnchorTwo1=age1-gp2_v1*grainLength_v1*ratio_v1;}\ngrainPhaseOne1=gp1_v1;grainPhaseTwo1=gp2_v1;\nraw1_v1=wrap(grainAnchorOne1+gp1_v1*grainLength_v1*ratio_v1,0,window_v1);raw2_v1=wrap(grainAnchorTwo1+gp2_v1*grainLength_v1*ratio_v1,0,window_v1);\npos1_v1=wrap(start1*samplerate/1000-window_v1+(reverse>0?window_v1-1-raw1_v1:raw1_v1),0,max(1,bufferLength));\npos2_v1=wrap(start1*samplerate/1000-window_v1+(reverse>0?window_v1-1-raw2_v1:raw2_v1),0,max(1,bufferLength));\nweight1_v1=.5-.5*cos(gp1_v1*twopi);weight2_v1=1-weight1_v1;\npos_v1=wrap(start1*samplerate/1000-window_v1+(reverse>0?window_v1-1-wrap(age1,0,window_v1):wrap(age1,0,window_v1)),0,max(1,bufferLength));\na_v1=0;b_v1=0;\nif(slot==0){\n    if(timemode>0){a_v1=peek(sample1,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample1,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample1,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample1,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample1,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample1,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v1=peek(sample2,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample2,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample2,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample2,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample2,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample2,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v1=peek(sample3,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample3,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample3,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample3,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample3,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample3,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v1=peek(sample4,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample4,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample4,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample4,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample4,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample4,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v1=peek(sample5,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample5,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample5,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample5,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample5,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample5,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v1=peek(sample6,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample6,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample6,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample6,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample6,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample6,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v1=peek(sample7,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample7,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample7,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample7,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample7,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample7,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v1=peek(sample8,pos1_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample8,pos2_v1,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;\n        b_v1=peek(sample8,pos1_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v1+peek(sample8,pos2_v1,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v1;}\n    else{a_v1=peek(sample8,pos_v1,0,interp=\"linear\",boundmode=\"wrap\");b_v1=peek(sample8,pos_v1,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v1=gate1>0&&(sampleloop>0||(timemode>0?outAge1<targetDuration_v1:age1<window_v1))?1:0;\nenv1+=(target_v1-env1)*(1-exp(-1/(samplerate*(target_v1>env1?max(.003,attack):max(.025,release)))));\ncut_v1=clamp(tone*pow(2,(slide1-.5)*3),100,min(16000,samplerate*.4));coeff_v1=1-exp(-2*pi*cut_v1/samplerate);\nlpL1+=(a_v1-lpL1)*coeff_v1;lpR1+=(b_v1-lpR1)*coeff_v1;\namp_v1=env1*velocity1*(1+pressure1*pressureDepth*.6)*samplegain;\namp_v1*=sampleloop>0?1:clamp((timemode>0?targetDuration_v1-outAge1:window_v1-age1)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger1!=handoverSeen1){handoverL1=previousL1;handoverR1=previousR1;handoverPhase1=0;handoverSeen1=trigger1;}\nhandoverMix1=handoverPhase1*handoverPhase1*(3-2*handoverPhase1);\nnextL1=mix(handoverL1,lpL1*amp_v1,handoverMix1);nextR1=mix(handoverR1,lpR1*amp_v1,handoverMix1);\nhandoverPhase1=min(1,handoverPhase1+1/(samplerate*.005));\npreviousL1=nextL1;previousR1=nextR1;l+=nextL1;r+=nextR1;age1+=timemode>0?window_v1/max(1,targetDuration_v1):ratio_v1*clamp(playbackrate,.25,4);outAge1+=1;\n\n\n\nif(trigger2!=lastTrigger2){age2=0;outAge2=0;grainPhaseOne2=1;grainPhaseTwo2=1;lastTrigger2=trigger2;}\nsmoothBend2+=(bend2+masterbend-smoothBend2)*(1-exp(-1/(samplerate*.007)));\nratio_v2=pow(2,(note2+smoothBend2-root2)/12);\nwindow_v2=min(max(1,length2*samplerate/1000),max(1,bufferLength));\ntargetDuration_v2=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v2/clamp(playbackrate,.25,4);\ngrainLength_v2=clamp(grainms,20,120)*samplerate/1000;\ngp1_v2=wrap(outAge2/grainLength_v2,0,1);gp2_v2=wrap(gp1_v2+.5,0,1);\nif(gp1_v2<grainPhaseOne2){grainAnchorOne2=age2-gp1_v2*grainLength_v2*ratio_v2;}\nif(gp2_v2<grainPhaseTwo2){grainAnchorTwo2=age2-gp2_v2*grainLength_v2*ratio_v2;}\ngrainPhaseOne2=gp1_v2;grainPhaseTwo2=gp2_v2;\nraw1_v2=wrap(grainAnchorOne2+gp1_v2*grainLength_v2*ratio_v2,0,window_v2);raw2_v2=wrap(grainAnchorTwo2+gp2_v2*grainLength_v2*ratio_v2,0,window_v2);\npos1_v2=wrap(start2*samplerate/1000-window_v2+(reverse>0?window_v2-1-raw1_v2:raw1_v2),0,max(1,bufferLength));\npos2_v2=wrap(start2*samplerate/1000-window_v2+(reverse>0?window_v2-1-raw2_v2:raw2_v2),0,max(1,bufferLength));\nweight1_v2=.5-.5*cos(gp1_v2*twopi);weight2_v2=1-weight1_v2;\npos_v2=wrap(start2*samplerate/1000-window_v2+(reverse>0?window_v2-1-wrap(age2,0,window_v2):wrap(age2,0,window_v2)),0,max(1,bufferLength));\na_v2=0;b_v2=0;\nif(slot==0){\n    if(timemode>0){a_v2=peek(sample1,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample1,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample1,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample1,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample1,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample1,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v2=peek(sample2,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample2,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample2,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample2,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample2,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample2,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v2=peek(sample3,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample3,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample3,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample3,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample3,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample3,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v2=peek(sample4,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample4,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample4,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample4,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample4,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample4,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v2=peek(sample5,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample5,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample5,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample5,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample5,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample5,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v2=peek(sample6,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample6,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample6,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample6,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample6,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample6,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v2=peek(sample7,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample7,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample7,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample7,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample7,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample7,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v2=peek(sample8,pos1_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample8,pos2_v2,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;\n        b_v2=peek(sample8,pos1_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v2+peek(sample8,pos2_v2,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v2;}\n    else{a_v2=peek(sample8,pos_v2,0,interp=\"linear\",boundmode=\"wrap\");b_v2=peek(sample8,pos_v2,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v2=gate2>0&&(sampleloop>0||(timemode>0?outAge2<targetDuration_v2:age2<window_v2))?1:0;\nenv2+=(target_v2-env2)*(1-exp(-1/(samplerate*(target_v2>env2?max(.003,attack):max(.025,release)))));\ncut_v2=clamp(tone*pow(2,(slide2-.5)*3),100,min(16000,samplerate*.4));coeff_v2=1-exp(-2*pi*cut_v2/samplerate);\nlpL2+=(a_v2-lpL2)*coeff_v2;lpR2+=(b_v2-lpR2)*coeff_v2;\namp_v2=env2*velocity2*(1+pressure2*pressureDepth*.6)*samplegain;\namp_v2*=sampleloop>0?1:clamp((timemode>0?targetDuration_v2-outAge2:window_v2-age2)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger2!=handoverSeen2){handoverL2=previousL2;handoverR2=previousR2;handoverPhase2=0;handoverSeen2=trigger2;}\nhandoverMix2=handoverPhase2*handoverPhase2*(3-2*handoverPhase2);\nnextL2=mix(handoverL2,lpL2*amp_v2,handoverMix2);nextR2=mix(handoverR2,lpR2*amp_v2,handoverMix2);\nhandoverPhase2=min(1,handoverPhase2+1/(samplerate*.005));\npreviousL2=nextL2;previousR2=nextR2;l+=nextL2;r+=nextR2;age2+=timemode>0?window_v2/max(1,targetDuration_v2):ratio_v2*clamp(playbackrate,.25,4);outAge2+=1;\n\n\n\nif(trigger3!=lastTrigger3){age3=0;outAge3=0;grainPhaseOne3=1;grainPhaseTwo3=1;lastTrigger3=trigger3;}\nsmoothBend3+=(bend3+masterbend-smoothBend3)*(1-exp(-1/(samplerate*.007)));\nratio_v3=pow(2,(note3+smoothBend3-root3)/12);\nwindow_v3=min(max(1,length3*samplerate/1000),max(1,bufferLength));\ntargetDuration_v3=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v3/clamp(playbackrate,.25,4);\ngrainLength_v3=clamp(grainms,20,120)*samplerate/1000;\ngp1_v3=wrap(outAge3/grainLength_v3,0,1);gp2_v3=wrap(gp1_v3+.5,0,1);\nif(gp1_v3<grainPhaseOne3){grainAnchorOne3=age3-gp1_v3*grainLength_v3*ratio_v3;}\nif(gp2_v3<grainPhaseTwo3){grainAnchorTwo3=age3-gp2_v3*grainLength_v3*ratio_v3;}\ngrainPhaseOne3=gp1_v3;grainPhaseTwo3=gp2_v3;\nraw1_v3=wrap(grainAnchorOne3+gp1_v3*grainLength_v3*ratio_v3,0,window_v3);raw2_v3=wrap(grainAnchorTwo3+gp2_v3*grainLength_v3*ratio_v3,0,window_v3);\npos1_v3=wrap(start3*samplerate/1000-window_v3+(reverse>0?window_v3-1-raw1_v3:raw1_v3),0,max(1,bufferLength));\npos2_v3=wrap(start3*samplerate/1000-window_v3+(reverse>0?window_v3-1-raw2_v3:raw2_v3),0,max(1,bufferLength));\nweight1_v3=.5-.5*cos(gp1_v3*twopi);weight2_v3=1-weight1_v3;\npos_v3=wrap(start3*samplerate/1000-window_v3+(reverse>0?window_v3-1-wrap(age3,0,window_v3):wrap(age3,0,window_v3)),0,max(1,bufferLength));\na_v3=0;b_v3=0;\nif(slot==0){\n    if(timemode>0){a_v3=peek(sample1,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample1,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample1,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample1,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample1,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample1,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v3=peek(sample2,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample2,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample2,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample2,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample2,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample2,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v3=peek(sample3,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample3,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample3,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample3,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample3,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample3,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v3=peek(sample4,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample4,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample4,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample4,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample4,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample4,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v3=peek(sample5,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample5,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample5,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample5,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample5,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample5,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v3=peek(sample6,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample6,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample6,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample6,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample6,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample6,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v3=peek(sample7,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample7,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample7,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample7,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample7,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample7,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v3=peek(sample8,pos1_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample8,pos2_v3,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;\n        b_v3=peek(sample8,pos1_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v3+peek(sample8,pos2_v3,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v3;}\n    else{a_v3=peek(sample8,pos_v3,0,interp=\"linear\",boundmode=\"wrap\");b_v3=peek(sample8,pos_v3,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v3=gate3>0&&(sampleloop>0||(timemode>0?outAge3<targetDuration_v3:age3<window_v3))?1:0;\nenv3+=(target_v3-env3)*(1-exp(-1/(samplerate*(target_v3>env3?max(.003,attack):max(.025,release)))));\ncut_v3=clamp(tone*pow(2,(slide3-.5)*3),100,min(16000,samplerate*.4));coeff_v3=1-exp(-2*pi*cut_v3/samplerate);\nlpL3+=(a_v3-lpL3)*coeff_v3;lpR3+=(b_v3-lpR3)*coeff_v3;\namp_v3=env3*velocity3*(1+pressure3*pressureDepth*.6)*samplegain;\namp_v3*=sampleloop>0?1:clamp((timemode>0?targetDuration_v3-outAge3:window_v3-age3)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger3!=handoverSeen3){handoverL3=previousL3;handoverR3=previousR3;handoverPhase3=0;handoverSeen3=trigger3;}\nhandoverMix3=handoverPhase3*handoverPhase3*(3-2*handoverPhase3);\nnextL3=mix(handoverL3,lpL3*amp_v3,handoverMix3);nextR3=mix(handoverR3,lpR3*amp_v3,handoverMix3);\nhandoverPhase3=min(1,handoverPhase3+1/(samplerate*.005));\npreviousL3=nextL3;previousR3=nextR3;l+=nextL3;r+=nextR3;age3+=timemode>0?window_v3/max(1,targetDuration_v3):ratio_v3*clamp(playbackrate,.25,4);outAge3+=1;\n\n\n\nif(trigger4!=lastTrigger4){age4=0;outAge4=0;grainPhaseOne4=1;grainPhaseTwo4=1;lastTrigger4=trigger4;}\nsmoothBend4+=(bend4+masterbend-smoothBend4)*(1-exp(-1/(samplerate*.007)));\nratio_v4=pow(2,(note4+smoothBend4-root4)/12);\nwindow_v4=min(max(1,length4*samplerate/1000),max(1,bufferLength));\ntargetDuration_v4=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v4/clamp(playbackrate,.25,4);\ngrainLength_v4=clamp(grainms,20,120)*samplerate/1000;\ngp1_v4=wrap(outAge4/grainLength_v4,0,1);gp2_v4=wrap(gp1_v4+.5,0,1);\nif(gp1_v4<grainPhaseOne4){grainAnchorOne4=age4-gp1_v4*grainLength_v4*ratio_v4;}\nif(gp2_v4<grainPhaseTwo4){grainAnchorTwo4=age4-gp2_v4*grainLength_v4*ratio_v4;}\ngrainPhaseOne4=gp1_v4;grainPhaseTwo4=gp2_v4;\nraw1_v4=wrap(grainAnchorOne4+gp1_v4*grainLength_v4*ratio_v4,0,window_v4);raw2_v4=wrap(grainAnchorTwo4+gp2_v4*grainLength_v4*ratio_v4,0,window_v4);\npos1_v4=wrap(start4*samplerate/1000-window_v4+(reverse>0?window_v4-1-raw1_v4:raw1_v4),0,max(1,bufferLength));\npos2_v4=wrap(start4*samplerate/1000-window_v4+(reverse>0?window_v4-1-raw2_v4:raw2_v4),0,max(1,bufferLength));\nweight1_v4=.5-.5*cos(gp1_v4*twopi);weight2_v4=1-weight1_v4;\npos_v4=wrap(start4*samplerate/1000-window_v4+(reverse>0?window_v4-1-wrap(age4,0,window_v4):wrap(age4,0,window_v4)),0,max(1,bufferLength));\na_v4=0;b_v4=0;\nif(slot==0){\n    if(timemode>0){a_v4=peek(sample1,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample1,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample1,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample1,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample1,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample1,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v4=peek(sample2,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample2,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample2,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample2,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample2,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample2,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v4=peek(sample3,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample3,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample3,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample3,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample3,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample3,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v4=peek(sample4,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample4,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample4,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample4,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample4,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample4,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v4=peek(sample5,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample5,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample5,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample5,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample5,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample5,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v4=peek(sample6,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample6,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample6,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample6,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample6,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample6,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v4=peek(sample7,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample7,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample7,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample7,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample7,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample7,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v4=peek(sample8,pos1_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample8,pos2_v4,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;\n        b_v4=peek(sample8,pos1_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v4+peek(sample8,pos2_v4,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v4;}\n    else{a_v4=peek(sample8,pos_v4,0,interp=\"linear\",boundmode=\"wrap\");b_v4=peek(sample8,pos_v4,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v4=gate4>0&&(sampleloop>0||(timemode>0?outAge4<targetDuration_v4:age4<window_v4))?1:0;\nenv4+=(target_v4-env4)*(1-exp(-1/(samplerate*(target_v4>env4?max(.003,attack):max(.025,release)))));\ncut_v4=clamp(tone*pow(2,(slide4-.5)*3),100,min(16000,samplerate*.4));coeff_v4=1-exp(-2*pi*cut_v4/samplerate);\nlpL4+=(a_v4-lpL4)*coeff_v4;lpR4+=(b_v4-lpR4)*coeff_v4;\namp_v4=env4*velocity4*(1+pressure4*pressureDepth*.6)*samplegain;\namp_v4*=sampleloop>0?1:clamp((timemode>0?targetDuration_v4-outAge4:window_v4-age4)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger4!=handoverSeen4){handoverL4=previousL4;handoverR4=previousR4;handoverPhase4=0;handoverSeen4=trigger4;}\nhandoverMix4=handoverPhase4*handoverPhase4*(3-2*handoverPhase4);\nnextL4=mix(handoverL4,lpL4*amp_v4,handoverMix4);nextR4=mix(handoverR4,lpR4*amp_v4,handoverMix4);\nhandoverPhase4=min(1,handoverPhase4+1/(samplerate*.005));\npreviousL4=nextL4;previousR4=nextR4;l+=nextL4;r+=nextR4;age4+=timemode>0?window_v4/max(1,targetDuration_v4):ratio_v4*clamp(playbackrate,.25,4);outAge4+=1;\n\n\n\nif(trigger5!=lastTrigger5){age5=0;outAge5=0;grainPhaseOne5=1;grainPhaseTwo5=1;lastTrigger5=trigger5;}\nsmoothBend5+=(bend5+masterbend-smoothBend5)*(1-exp(-1/(samplerate*.007)));\nratio_v5=pow(2,(note5+smoothBend5-root5)/12);\nwindow_v5=min(max(1,length5*samplerate/1000),max(1,bufferLength));\ntargetDuration_v5=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v5/clamp(playbackrate,.25,4);\ngrainLength_v5=clamp(grainms,20,120)*samplerate/1000;\ngp1_v5=wrap(outAge5/grainLength_v5,0,1);gp2_v5=wrap(gp1_v5+.5,0,1);\nif(gp1_v5<grainPhaseOne5){grainAnchorOne5=age5-gp1_v5*grainLength_v5*ratio_v5;}\nif(gp2_v5<grainPhaseTwo5){grainAnchorTwo5=age5-gp2_v5*grainLength_v5*ratio_v5;}\ngrainPhaseOne5=gp1_v5;grainPhaseTwo5=gp2_v5;\nraw1_v5=wrap(grainAnchorOne5+gp1_v5*grainLength_v5*ratio_v5,0,window_v5);raw2_v5=wrap(grainAnchorTwo5+gp2_v5*grainLength_v5*ratio_v5,0,window_v5);\npos1_v5=wrap(start5*samplerate/1000-window_v5+(reverse>0?window_v5-1-raw1_v5:raw1_v5),0,max(1,bufferLength));\npos2_v5=wrap(start5*samplerate/1000-window_v5+(reverse>0?window_v5-1-raw2_v5:raw2_v5),0,max(1,bufferLength));\nweight1_v5=.5-.5*cos(gp1_v5*twopi);weight2_v5=1-weight1_v5;\npos_v5=wrap(start5*samplerate/1000-window_v5+(reverse>0?window_v5-1-wrap(age5,0,window_v5):wrap(age5,0,window_v5)),0,max(1,bufferLength));\na_v5=0;b_v5=0;\nif(slot==0){\n    if(timemode>0){a_v5=peek(sample1,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample1,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample1,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample1,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample1,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample1,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v5=peek(sample2,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample2,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample2,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample2,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample2,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample2,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v5=peek(sample3,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample3,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample3,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample3,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample3,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample3,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v5=peek(sample4,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample4,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample4,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample4,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample4,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample4,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v5=peek(sample5,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample5,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample5,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample5,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample5,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample5,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v5=peek(sample6,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample6,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample6,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample6,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample6,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample6,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v5=peek(sample7,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample7,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample7,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample7,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample7,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample7,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v5=peek(sample8,pos1_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample8,pos2_v5,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;\n        b_v5=peek(sample8,pos1_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v5+peek(sample8,pos2_v5,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v5;}\n    else{a_v5=peek(sample8,pos_v5,0,interp=\"linear\",boundmode=\"wrap\");b_v5=peek(sample8,pos_v5,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v5=gate5>0&&(sampleloop>0||(timemode>0?outAge5<targetDuration_v5:age5<window_v5))?1:0;\nenv5+=(target_v5-env5)*(1-exp(-1/(samplerate*(target_v5>env5?max(.003,attack):max(.025,release)))));\ncut_v5=clamp(tone*pow(2,(slide5-.5)*3),100,min(16000,samplerate*.4));coeff_v5=1-exp(-2*pi*cut_v5/samplerate);\nlpL5+=(a_v5-lpL5)*coeff_v5;lpR5+=(b_v5-lpR5)*coeff_v5;\namp_v5=env5*velocity5*(1+pressure5*pressureDepth*.6)*samplegain;\namp_v5*=sampleloop>0?1:clamp((timemode>0?targetDuration_v5-outAge5:window_v5-age5)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger5!=handoverSeen5){handoverL5=previousL5;handoverR5=previousR5;handoverPhase5=0;handoverSeen5=trigger5;}\nhandoverMix5=handoverPhase5*handoverPhase5*(3-2*handoverPhase5);\nnextL5=mix(handoverL5,lpL5*amp_v5,handoverMix5);nextR5=mix(handoverR5,lpR5*amp_v5,handoverMix5);\nhandoverPhase5=min(1,handoverPhase5+1/(samplerate*.005));\npreviousL5=nextL5;previousR5=nextR5;l+=nextL5;r+=nextR5;age5+=timemode>0?window_v5/max(1,targetDuration_v5):ratio_v5*clamp(playbackrate,.25,4);outAge5+=1;\n\n\n\nif(trigger6!=lastTrigger6){age6=0;outAge6=0;grainPhaseOne6=1;grainPhaseTwo6=1;lastTrigger6=trigger6;}\nsmoothBend6+=(bend6+masterbend-smoothBend6)*(1-exp(-1/(samplerate*.007)));\nratio_v6=pow(2,(note6+smoothBend6-root6)/12);\nwindow_v6=min(max(1,length6*samplerate/1000),max(1,bufferLength));\ntargetDuration_v6=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v6/clamp(playbackrate,.25,4);\ngrainLength_v6=clamp(grainms,20,120)*samplerate/1000;\ngp1_v6=wrap(outAge6/grainLength_v6,0,1);gp2_v6=wrap(gp1_v6+.5,0,1);\nif(gp1_v6<grainPhaseOne6){grainAnchorOne6=age6-gp1_v6*grainLength_v6*ratio_v6;}\nif(gp2_v6<grainPhaseTwo6){grainAnchorTwo6=age6-gp2_v6*grainLength_v6*ratio_v6;}\ngrainPhaseOne6=gp1_v6;grainPhaseTwo6=gp2_v6;\nraw1_v6=wrap(grainAnchorOne6+gp1_v6*grainLength_v6*ratio_v6,0,window_v6);raw2_v6=wrap(grainAnchorTwo6+gp2_v6*grainLength_v6*ratio_v6,0,window_v6);\npos1_v6=wrap(start6*samplerate/1000-window_v6+(reverse>0?window_v6-1-raw1_v6:raw1_v6),0,max(1,bufferLength));\npos2_v6=wrap(start6*samplerate/1000-window_v6+(reverse>0?window_v6-1-raw2_v6:raw2_v6),0,max(1,bufferLength));\nweight1_v6=.5-.5*cos(gp1_v6*twopi);weight2_v6=1-weight1_v6;\npos_v6=wrap(start6*samplerate/1000-window_v6+(reverse>0?window_v6-1-wrap(age6,0,window_v6):wrap(age6,0,window_v6)),0,max(1,bufferLength));\na_v6=0;b_v6=0;\nif(slot==0){\n    if(timemode>0){a_v6=peek(sample1,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample1,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample1,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample1,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample1,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample1,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v6=peek(sample2,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample2,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample2,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample2,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample2,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample2,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v6=peek(sample3,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample3,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample3,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample3,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample3,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample3,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v6=peek(sample4,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample4,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample4,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample4,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample4,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample4,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v6=peek(sample5,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample5,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample5,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample5,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample5,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample5,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v6=peek(sample6,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample6,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample6,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample6,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample6,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample6,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v6=peek(sample7,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample7,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample7,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample7,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample7,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample7,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v6=peek(sample8,pos1_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample8,pos2_v6,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;\n        b_v6=peek(sample8,pos1_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v6+peek(sample8,pos2_v6,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v6;}\n    else{a_v6=peek(sample8,pos_v6,0,interp=\"linear\",boundmode=\"wrap\");b_v6=peek(sample8,pos_v6,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v6=gate6>0&&(sampleloop>0||(timemode>0?outAge6<targetDuration_v6:age6<window_v6))?1:0;\nenv6+=(target_v6-env6)*(1-exp(-1/(samplerate*(target_v6>env6?max(.003,attack):max(.025,release)))));\ncut_v6=clamp(tone*pow(2,(slide6-.5)*3),100,min(16000,samplerate*.4));coeff_v6=1-exp(-2*pi*cut_v6/samplerate);\nlpL6+=(a_v6-lpL6)*coeff_v6;lpR6+=(b_v6-lpR6)*coeff_v6;\namp_v6=env6*velocity6*(1+pressure6*pressureDepth*.6)*samplegain;\namp_v6*=sampleloop>0?1:clamp((timemode>0?targetDuration_v6-outAge6:window_v6-age6)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger6!=handoverSeen6){handoverL6=previousL6;handoverR6=previousR6;handoverPhase6=0;handoverSeen6=trigger6;}\nhandoverMix6=handoverPhase6*handoverPhase6*(3-2*handoverPhase6);\nnextL6=mix(handoverL6,lpL6*amp_v6,handoverMix6);nextR6=mix(handoverR6,lpR6*amp_v6,handoverMix6);\nhandoverPhase6=min(1,handoverPhase6+1/(samplerate*.005));\npreviousL6=nextL6;previousR6=nextR6;l+=nextL6;r+=nextR6;age6+=timemode>0?window_v6/max(1,targetDuration_v6):ratio_v6*clamp(playbackrate,.25,4);outAge6+=1;\n\n\n\nif(trigger7!=lastTrigger7){age7=0;outAge7=0;grainPhaseOne7=1;grainPhaseTwo7=1;lastTrigger7=trigger7;}\nsmoothBend7+=(bend7+masterbend-smoothBend7)*(1-exp(-1/(samplerate*.007)));\nratio_v7=pow(2,(note7+smoothBend7-root7)/12);\nwindow_v7=min(max(1,length7*samplerate/1000),max(1,bufferLength));\ntargetDuration_v7=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v7/clamp(playbackrate,.25,4);\ngrainLength_v7=clamp(grainms,20,120)*samplerate/1000;\ngp1_v7=wrap(outAge7/grainLength_v7,0,1);gp2_v7=wrap(gp1_v7+.5,0,1);\nif(gp1_v7<grainPhaseOne7){grainAnchorOne7=age7-gp1_v7*grainLength_v7*ratio_v7;}\nif(gp2_v7<grainPhaseTwo7){grainAnchorTwo7=age7-gp2_v7*grainLength_v7*ratio_v7;}\ngrainPhaseOne7=gp1_v7;grainPhaseTwo7=gp2_v7;\nraw1_v7=wrap(grainAnchorOne7+gp1_v7*grainLength_v7*ratio_v7,0,window_v7);raw2_v7=wrap(grainAnchorTwo7+gp2_v7*grainLength_v7*ratio_v7,0,window_v7);\npos1_v7=wrap(start7*samplerate/1000-window_v7+(reverse>0?window_v7-1-raw1_v7:raw1_v7),0,max(1,bufferLength));\npos2_v7=wrap(start7*samplerate/1000-window_v7+(reverse>0?window_v7-1-raw2_v7:raw2_v7),0,max(1,bufferLength));\nweight1_v7=.5-.5*cos(gp1_v7*twopi);weight2_v7=1-weight1_v7;\npos_v7=wrap(start7*samplerate/1000-window_v7+(reverse>0?window_v7-1-wrap(age7,0,window_v7):wrap(age7,0,window_v7)),0,max(1,bufferLength));\na_v7=0;b_v7=0;\nif(slot==0){\n    if(timemode>0){a_v7=peek(sample1,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample1,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample1,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample1,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample1,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample1,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v7=peek(sample2,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample2,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample2,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample2,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample2,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample2,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v7=peek(sample3,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample3,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample3,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample3,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample3,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample3,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v7=peek(sample4,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample4,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample4,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample4,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample4,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample4,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v7=peek(sample5,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample5,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample5,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample5,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample5,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample5,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v7=peek(sample6,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample6,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample6,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample6,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample6,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample6,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v7=peek(sample7,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample7,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample7,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample7,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample7,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample7,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v7=peek(sample8,pos1_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample8,pos2_v7,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;\n        b_v7=peek(sample8,pos1_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v7+peek(sample8,pos2_v7,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v7;}\n    else{a_v7=peek(sample8,pos_v7,0,interp=\"linear\",boundmode=\"wrap\");b_v7=peek(sample8,pos_v7,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v7=gate7>0&&(sampleloop>0||(timemode>0?outAge7<targetDuration_v7:age7<window_v7))?1:0;\nenv7+=(target_v7-env7)*(1-exp(-1/(samplerate*(target_v7>env7?max(.003,attack):max(.025,release)))));\ncut_v7=clamp(tone*pow(2,(slide7-.5)*3),100,min(16000,samplerate*.4));coeff_v7=1-exp(-2*pi*cut_v7/samplerate);\nlpL7+=(a_v7-lpL7)*coeff_v7;lpR7+=(b_v7-lpR7)*coeff_v7;\namp_v7=env7*velocity7*(1+pressure7*pressureDepth*.6)*samplegain;\namp_v7*=sampleloop>0?1:clamp((timemode>0?targetDuration_v7-outAge7:window_v7-age7)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger7!=handoverSeen7){handoverL7=previousL7;handoverR7=previousR7;handoverPhase7=0;handoverSeen7=trigger7;}\nhandoverMix7=handoverPhase7*handoverPhase7*(3-2*handoverPhase7);\nnextL7=mix(handoverL7,lpL7*amp_v7,handoverMix7);nextR7=mix(handoverR7,lpR7*amp_v7,handoverMix7);\nhandoverPhase7=min(1,handoverPhase7+1/(samplerate*.005));\npreviousL7=nextL7;previousR7=nextR7;l+=nextL7;r+=nextR7;age7+=timemode>0?window_v7/max(1,targetDuration_v7):ratio_v7*clamp(playbackrate,.25,4);outAge7+=1;\n\n\n\nif(trigger8!=lastTrigger8){age8=0;outAge8=0;grainPhaseOne8=1;grainPhaseTwo8=1;lastTrigger8=trigger8;}\nsmoothBend8+=(bend8+masterbend-smoothBend8)*(1-exp(-1/(samplerate*.007)));\nratio_v8=pow(2,(note8+smoothBend8-root8)/12);\nwindow_v8=min(max(1,length8*samplerate/1000),max(1,bufferLength));\ntargetDuration_v8=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v8/clamp(playbackrate,.25,4);\ngrainLength_v8=clamp(grainms,20,120)*samplerate/1000;\ngp1_v8=wrap(outAge8/grainLength_v8,0,1);gp2_v8=wrap(gp1_v8+.5,0,1);\nif(gp1_v8<grainPhaseOne8){grainAnchorOne8=age8-gp1_v8*grainLength_v8*ratio_v8;}\nif(gp2_v8<grainPhaseTwo8){grainAnchorTwo8=age8-gp2_v8*grainLength_v8*ratio_v8;}\ngrainPhaseOne8=gp1_v8;grainPhaseTwo8=gp2_v8;\nraw1_v8=wrap(grainAnchorOne8+gp1_v8*grainLength_v8*ratio_v8,0,window_v8);raw2_v8=wrap(grainAnchorTwo8+gp2_v8*grainLength_v8*ratio_v8,0,window_v8);\npos1_v8=wrap(start8*samplerate/1000-window_v8+(reverse>0?window_v8-1-raw1_v8:raw1_v8),0,max(1,bufferLength));\npos2_v8=wrap(start8*samplerate/1000-window_v8+(reverse>0?window_v8-1-raw2_v8:raw2_v8),0,max(1,bufferLength));\nweight1_v8=.5-.5*cos(gp1_v8*twopi);weight2_v8=1-weight1_v8;\npos_v8=wrap(start8*samplerate/1000-window_v8+(reverse>0?window_v8-1-wrap(age8,0,window_v8):wrap(age8,0,window_v8)),0,max(1,bufferLength));\na_v8=0;b_v8=0;\nif(slot==0){\n    if(timemode>0){a_v8=peek(sample1,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample1,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample1,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample1,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample1,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample1,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v8=peek(sample2,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample2,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample2,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample2,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample2,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample2,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v8=peek(sample3,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample3,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample3,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample3,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample3,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample3,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v8=peek(sample4,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample4,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample4,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample4,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample4,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample4,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v8=peek(sample5,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample5,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample5,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample5,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample5,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample5,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v8=peek(sample6,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample6,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample6,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample6,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample6,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample6,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v8=peek(sample7,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample7,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample7,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample7,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample7,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample7,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v8=peek(sample8,pos1_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample8,pos2_v8,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;\n        b_v8=peek(sample8,pos1_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v8+peek(sample8,pos2_v8,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v8;}\n    else{a_v8=peek(sample8,pos_v8,0,interp=\"linear\",boundmode=\"wrap\");b_v8=peek(sample8,pos_v8,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v8=gate8>0&&(sampleloop>0||(timemode>0?outAge8<targetDuration_v8:age8<window_v8))?1:0;\nenv8+=(target_v8-env8)*(1-exp(-1/(samplerate*(target_v8>env8?max(.003,attack):max(.025,release)))));\ncut_v8=clamp(tone*pow(2,(slide8-.5)*3),100,min(16000,samplerate*.4));coeff_v8=1-exp(-2*pi*cut_v8/samplerate);\nlpL8+=(a_v8-lpL8)*coeff_v8;lpR8+=(b_v8-lpR8)*coeff_v8;\namp_v8=env8*velocity8*(1+pressure8*pressureDepth*.6)*samplegain;\namp_v8*=sampleloop>0?1:clamp((timemode>0?targetDuration_v8-outAge8:window_v8-age8)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger8!=handoverSeen8){handoverL8=previousL8;handoverR8=previousR8;handoverPhase8=0;handoverSeen8=trigger8;}\nhandoverMix8=handoverPhase8*handoverPhase8*(3-2*handoverPhase8);\nnextL8=mix(handoverL8,lpL8*amp_v8,handoverMix8);nextR8=mix(handoverR8,lpR8*amp_v8,handoverMix8);\nhandoverPhase8=min(1,handoverPhase8+1/(samplerate*.005));\npreviousL8=nextL8;previousR8=nextR8;l+=nextL8;r+=nextR8;age8+=timemode>0?window_v8/max(1,targetDuration_v8):ratio_v8*clamp(playbackrate,.25,4);outAge8+=1;\n\n\n\nif(trigger9!=lastTrigger9){age9=0;outAge9=0;grainPhaseOne9=1;grainPhaseTwo9=1;lastTrigger9=trigger9;}\nsmoothBend9+=(bend9+masterbend-smoothBend9)*(1-exp(-1/(samplerate*.007)));\nratio_v9=pow(2,(note9+smoothBend9-root9)/12);\nwindow_v9=min(max(1,length9*samplerate/1000),max(1,bufferLength));\ntargetDuration_v9=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v9/clamp(playbackrate,.25,4);\ngrainLength_v9=clamp(grainms,20,120)*samplerate/1000;\ngp1_v9=wrap(outAge9/grainLength_v9,0,1);gp2_v9=wrap(gp1_v9+.5,0,1);\nif(gp1_v9<grainPhaseOne9){grainAnchorOne9=age9-gp1_v9*grainLength_v9*ratio_v9;}\nif(gp2_v9<grainPhaseTwo9){grainAnchorTwo9=age9-gp2_v9*grainLength_v9*ratio_v9;}\ngrainPhaseOne9=gp1_v9;grainPhaseTwo9=gp2_v9;\nraw1_v9=wrap(grainAnchorOne9+gp1_v9*grainLength_v9*ratio_v9,0,window_v9);raw2_v9=wrap(grainAnchorTwo9+gp2_v9*grainLength_v9*ratio_v9,0,window_v9);\npos1_v9=wrap(start9*samplerate/1000-window_v9+(reverse>0?window_v9-1-raw1_v9:raw1_v9),0,max(1,bufferLength));\npos2_v9=wrap(start9*samplerate/1000-window_v9+(reverse>0?window_v9-1-raw2_v9:raw2_v9),0,max(1,bufferLength));\nweight1_v9=.5-.5*cos(gp1_v9*twopi);weight2_v9=1-weight1_v9;\npos_v9=wrap(start9*samplerate/1000-window_v9+(reverse>0?window_v9-1-wrap(age9,0,window_v9):wrap(age9,0,window_v9)),0,max(1,bufferLength));\na_v9=0;b_v9=0;\nif(slot==0){\n    if(timemode>0){a_v9=peek(sample1,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample1,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample1,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample1,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample1,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample1,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v9=peek(sample2,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample2,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample2,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample2,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample2,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample2,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v9=peek(sample3,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample3,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample3,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample3,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample3,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample3,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v9=peek(sample4,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample4,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample4,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample4,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample4,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample4,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v9=peek(sample5,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample5,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample5,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample5,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample5,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample5,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v9=peek(sample6,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample6,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample6,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample6,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample6,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample6,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v9=peek(sample7,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample7,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample7,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample7,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample7,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample7,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v9=peek(sample8,pos1_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample8,pos2_v9,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;\n        b_v9=peek(sample8,pos1_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v9+peek(sample8,pos2_v9,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v9;}\n    else{a_v9=peek(sample8,pos_v9,0,interp=\"linear\",boundmode=\"wrap\");b_v9=peek(sample8,pos_v9,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v9=gate9>0&&(sampleloop>0||(timemode>0?outAge9<targetDuration_v9:age9<window_v9))?1:0;\nenv9+=(target_v9-env9)*(1-exp(-1/(samplerate*(target_v9>env9?max(.003,attack):max(.025,release)))));\ncut_v9=clamp(tone*pow(2,(slide9-.5)*3),100,min(16000,samplerate*.4));coeff_v9=1-exp(-2*pi*cut_v9/samplerate);\nlpL9+=(a_v9-lpL9)*coeff_v9;lpR9+=(b_v9-lpR9)*coeff_v9;\namp_v9=env9*velocity9*(1+pressure9*pressureDepth*.6)*samplegain;\namp_v9*=sampleloop>0?1:clamp((timemode>0?targetDuration_v9-outAge9:window_v9-age9)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger9!=handoverSeen9){handoverL9=previousL9;handoverR9=previousR9;handoverPhase9=0;handoverSeen9=trigger9;}\nhandoverMix9=handoverPhase9*handoverPhase9*(3-2*handoverPhase9);\nnextL9=mix(handoverL9,lpL9*amp_v9,handoverMix9);nextR9=mix(handoverR9,lpR9*amp_v9,handoverMix9);\nhandoverPhase9=min(1,handoverPhase9+1/(samplerate*.005));\npreviousL9=nextL9;previousR9=nextR9;l+=nextL9;r+=nextR9;age9+=timemode>0?window_v9/max(1,targetDuration_v9):ratio_v9*clamp(playbackrate,.25,4);outAge9+=1;\n\n\n\nif(trigger10!=lastTrigger10){age10=0;outAge10=0;grainPhaseOne10=1;grainPhaseTwo10=1;lastTrigger10=trigger10;}\nsmoothBend10+=(bend10+masterbend-smoothBend10)*(1-exp(-1/(samplerate*.007)));\nratio_v10=pow(2,(note10+smoothBend10-root10)/12);\nwindow_v10=min(max(1,length10*samplerate/1000),max(1,bufferLength));\ntargetDuration_v10=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v10/clamp(playbackrate,.25,4);\ngrainLength_v10=clamp(grainms,20,120)*samplerate/1000;\ngp1_v10=wrap(outAge10/grainLength_v10,0,1);gp2_v10=wrap(gp1_v10+.5,0,1);\nif(gp1_v10<grainPhaseOne10){grainAnchorOne10=age10-gp1_v10*grainLength_v10*ratio_v10;}\nif(gp2_v10<grainPhaseTwo10){grainAnchorTwo10=age10-gp2_v10*grainLength_v10*ratio_v10;}\ngrainPhaseOne10=gp1_v10;grainPhaseTwo10=gp2_v10;\nraw1_v10=wrap(grainAnchorOne10+gp1_v10*grainLength_v10*ratio_v10,0,window_v10);raw2_v10=wrap(grainAnchorTwo10+gp2_v10*grainLength_v10*ratio_v10,0,window_v10);\npos1_v10=wrap(start10*samplerate/1000-window_v10+(reverse>0?window_v10-1-raw1_v10:raw1_v10),0,max(1,bufferLength));\npos2_v10=wrap(start10*samplerate/1000-window_v10+(reverse>0?window_v10-1-raw2_v10:raw2_v10),0,max(1,bufferLength));\nweight1_v10=.5-.5*cos(gp1_v10*twopi);weight2_v10=1-weight1_v10;\npos_v10=wrap(start10*samplerate/1000-window_v10+(reverse>0?window_v10-1-wrap(age10,0,window_v10):wrap(age10,0,window_v10)),0,max(1,bufferLength));\na_v10=0;b_v10=0;\nif(slot==0){\n    if(timemode>0){a_v10=peek(sample1,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample1,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample1,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample1,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample1,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample1,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v10=peek(sample2,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample2,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample2,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample2,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample2,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample2,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v10=peek(sample3,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample3,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample3,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample3,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample3,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample3,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v10=peek(sample4,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample4,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample4,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample4,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample4,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample4,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v10=peek(sample5,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample5,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample5,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample5,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample5,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample5,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v10=peek(sample6,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample6,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample6,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample6,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample6,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample6,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v10=peek(sample7,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample7,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample7,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample7,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample7,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample7,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v10=peek(sample8,pos1_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample8,pos2_v10,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;\n        b_v10=peek(sample8,pos1_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v10+peek(sample8,pos2_v10,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v10;}\n    else{a_v10=peek(sample8,pos_v10,0,interp=\"linear\",boundmode=\"wrap\");b_v10=peek(sample8,pos_v10,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v10=gate10>0&&(sampleloop>0||(timemode>0?outAge10<targetDuration_v10:age10<window_v10))?1:0;\nenv10+=(target_v10-env10)*(1-exp(-1/(samplerate*(target_v10>env10?max(.003,attack):max(.025,release)))));\ncut_v10=clamp(tone*pow(2,(slide10-.5)*3),100,min(16000,samplerate*.4));coeff_v10=1-exp(-2*pi*cut_v10/samplerate);\nlpL10+=(a_v10-lpL10)*coeff_v10;lpR10+=(b_v10-lpR10)*coeff_v10;\namp_v10=env10*velocity10*(1+pressure10*pressureDepth*.6)*samplegain;\namp_v10*=sampleloop>0?1:clamp((timemode>0?targetDuration_v10-outAge10:window_v10-age10)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger10!=handoverSeen10){handoverL10=previousL10;handoverR10=previousR10;handoverPhase10=0;handoverSeen10=trigger10;}\nhandoverMix10=handoverPhase10*handoverPhase10*(3-2*handoverPhase10);\nnextL10=mix(handoverL10,lpL10*amp_v10,handoverMix10);nextR10=mix(handoverR10,lpR10*amp_v10,handoverMix10);\nhandoverPhase10=min(1,handoverPhase10+1/(samplerate*.005));\npreviousL10=nextL10;previousR10=nextR10;l+=nextL10;r+=nextR10;age10+=timemode>0?window_v10/max(1,targetDuration_v10):ratio_v10*clamp(playbackrate,.25,4);outAge10+=1;\n\n\n\nif(trigger11!=lastTrigger11){age11=0;outAge11=0;grainPhaseOne11=1;grainPhaseTwo11=1;lastTrigger11=trigger11;}\nsmoothBend11+=(bend11+masterbend-smoothBend11)*(1-exp(-1/(samplerate*.007)));\nratio_v11=pow(2,(note11+smoothBend11-root11)/12);\nwindow_v11=min(max(1,length11*samplerate/1000),max(1,bufferLength));\ntargetDuration_v11=stretchbeats!=0 ? (stretchbeats<0?abs(stretchbeats)*barbeats:stretchbeats)*samplerate*60/clamp(tempo,30,300) : window_v11/clamp(playbackrate,.25,4);\ngrainLength_v11=clamp(grainms,20,120)*samplerate/1000;\ngp1_v11=wrap(outAge11/grainLength_v11,0,1);gp2_v11=wrap(gp1_v11+.5,0,1);\nif(gp1_v11<grainPhaseOne11){grainAnchorOne11=age11-gp1_v11*grainLength_v11*ratio_v11;}\nif(gp2_v11<grainPhaseTwo11){grainAnchorTwo11=age11-gp2_v11*grainLength_v11*ratio_v11;}\ngrainPhaseOne11=gp1_v11;grainPhaseTwo11=gp2_v11;\nraw1_v11=wrap(grainAnchorOne11+gp1_v11*grainLength_v11*ratio_v11,0,window_v11);raw2_v11=wrap(grainAnchorTwo11+gp2_v11*grainLength_v11*ratio_v11,0,window_v11);\npos1_v11=wrap(start11*samplerate/1000-window_v11+(reverse>0?window_v11-1-raw1_v11:raw1_v11),0,max(1,bufferLength));\npos2_v11=wrap(start11*samplerate/1000-window_v11+(reverse>0?window_v11-1-raw2_v11:raw2_v11),0,max(1,bufferLength));\nweight1_v11=.5-.5*cos(gp1_v11*twopi);weight2_v11=1-weight1_v11;\npos_v11=wrap(start11*samplerate/1000-window_v11+(reverse>0?window_v11-1-wrap(age11,0,window_v11):wrap(age11,0,window_v11)),0,max(1,bufferLength));\na_v11=0;b_v11=0;\nif(slot==0){\n    if(timemode>0){a_v11=peek(sample1,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample1,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample1,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample1,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample1,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample1,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==1){\n    if(timemode>0){a_v11=peek(sample2,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample2,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample2,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample2,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample2,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample2,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==2){\n    if(timemode>0){a_v11=peek(sample3,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample3,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample3,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample3,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample3,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample3,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==3){\n    if(timemode>0){a_v11=peek(sample4,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample4,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample4,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample4,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample4,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample4,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==4){\n    if(timemode>0){a_v11=peek(sample5,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample5,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample5,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample5,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample5,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample5,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==5){\n    if(timemode>0){a_v11=peek(sample6,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample6,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample6,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample6,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample6,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample6,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==6){\n    if(timemode>0){a_v11=peek(sample7,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample7,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample7,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample7,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample7,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample7,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\nif(slot==7){\n    if(timemode>0){a_v11=peek(sample8,pos1_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample8,pos2_v11,0,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;\n        b_v11=peek(sample8,pos1_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight1_v11+peek(sample8,pos2_v11,1,interp=\"linear\",boundmode=\"wrap\")*weight2_v11;}\n    else{a_v11=peek(sample8,pos_v11,0,interp=\"linear\",boundmode=\"wrap\");b_v11=peek(sample8,pos_v11,1,interp=\"linear\",boundmode=\"wrap\");}}\n\ntarget_v11=gate11>0&&(sampleloop>0||(timemode>0?outAge11<targetDuration_v11:age11<window_v11))?1:0;\nenv11+=(target_v11-env11)*(1-exp(-1/(samplerate*(target_v11>env11?max(.003,attack):max(.025,release)))));\ncut_v11=clamp(tone*pow(2,(slide11-.5)*3),100,min(16000,samplerate*.4));coeff_v11=1-exp(-2*pi*cut_v11/samplerate);\nlpL11+=(a_v11-lpL11)*coeff_v11;lpR11+=(b_v11-lpR11)*coeff_v11;\namp_v11=env11*velocity11*(1+pressure11*pressureDepth*.6)*samplegain;\namp_v11*=sampleloop>0?1:clamp((timemode>0?targetDuration_v11-outAge11:window_v11-age11)/(samplerate*.01),0,1);\n// Note handover: preserve stereo continuity on retrigger/voice steal.\nif(trigger11!=handoverSeen11){handoverL11=previousL11;handoverR11=previousR11;handoverPhase11=0;handoverSeen11=trigger11;}\nhandoverMix11=handoverPhase11*handoverPhase11*(3-2*handoverPhase11);\nnextL11=mix(handoverL11,lpL11*amp_v11,handoverMix11);nextR11=mix(handoverR11,lpR11*amp_v11,handoverMix11);\nhandoverPhase11=min(1,handoverPhase11+1/(samplerate*.005));\npreviousL11=nextL11;previousR11=nextR11;l+=nextL11;r+=nextR11;age11+=timemode>0?window_v11/max(1,targetDuration_v11):ratio_v11*clamp(playbackrate,.25,4);outAge11+=1;\n\n\nout1=clamp(tanh(l)*outputGain*mutegain,-.891251,.891251);out2=clamp(tanh(r)*outputGain*mutegain,-.891251,.891251);out3=0;",
                  "numinlets": 0,
                  "numoutlets": 3
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    100,
                    650,
                    60,
                    22
                  ],
                  "text": "out 1"
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    190,
                    650,
                    60,
                    22
                  ],
                  "text": "out 2"
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    280,
                    650,
                    60,
                    22
                  ],
                  "text": "out 3"
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    0
                  ],
                  "destination": [
                    "obj-2",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    1
                  ],
                  "destination": [
                    "obj-3",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    2
                  ],
                  "destination": [
                    "obj-4",
                    0
                  ]
                }
              }
            ]
          },
          "varname": "dsp",
          "numinlets": 1,
          "numoutlets": 3,
          "text": "gen~"
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "plugout~"
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "live.menu",
          "patching_rect": [
            40,
            350,
            110,
            55
          ],
          "varname": "slot",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Capture slot",
              "parameter_shortname": "Capture slot",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 7,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "1",
                "2",
                "3",
                "4",
                "5",
                "6",
                "7",
                "8"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "1",
            "2",
            "3",
            "4",
            "5",
            "6",
            "7",
            "8"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_slot",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Slot",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "live.menu",
          "patching_rect": [
            185,
            350,
            110,
            55
          ],
          "varname": "capturelength",
          "presentation": 1,
          "presentation_rect": [
            116,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Length",
              "parameter_shortname": "Length",
              "parameter_initial": [
                2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 6,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "1/4",
                "1/2",
                "1 bar",
                "2 bars",
                "4 bars",
                "8 bars",
                "1 beat"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "1/4",
            "1/2",
            "1 bar",
            "2 bars",
            "4 bars",
            "8 bars",
            "1 beat"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_capturelength",
          "presentation": 1,
          "presentation_rect": [
            116,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Length",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "live.menu",
          "patching_rect": [
            330,
            350,
            110,
            55
          ],
          "varname": "capture_mode",
          "presentation": 1,
          "presentation_rect": [
            218,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Capture mode",
              "parameter_shortname": "Capture mode",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Phrase",
                "Rolling / grab"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Phrase",
            "Rolling / grab"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_capture_mode",
          "presentation": 1,
          "presentation_rect": [
            218,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Capture mode",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "live.text",
          "patching_rect": [
            475,
            350,
            110,
            55
          ],
          "varname": "sample_capture",
          "presentation": 1,
          "presentation_rect": [
            319,
            65,
            84,
            30
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Sample",
              "parameter_shortname": "Sample",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Ready",
                "Capture"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "SAMPLE",
            "SAMPLE"
          ],
          "texton": "Capture",
          "mode": 1,
          "text": "Capture",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Ready",
          "automationon": "Capture"
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "live.menu",
          "patching_rect": [
            620,
            350,
            110,
            55
          ],
          "varname": "harmony",
          "presentation": 1,
          "presentation_rect": [
            420,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Harmony",
              "parameter_shortname": "Harmony",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 3,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Single",
                "Scale triad",
                "Scale seventh",
                "Held chord"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Single",
            "Scale triad",
            "Scale seventh",
            "Held chord"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_harmony",
          "presentation": 1,
          "presentation_rect": [
            420,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Harmony",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "live.menu",
          "patching_rect": [
            765,
            350,
            110,
            55
          ],
          "varname": "sampleloop",
          "presentation": 1,
          "presentation_rect": [
            521,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Playback",
              "parameter_shortname": "Playback",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "One shot",
                "Loop held"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "One shot",
            "Loop held"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_sampleloop",
          "presentation": 1,
          "presentation_rect": [
            521,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Playback",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "live.dial",
          "patching_rect": [
            910,
            350,
            110,
            55
          ],
          "varname": "output",
          "presentation": 1,
          "presentation_rect": [
            622,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Output dB",
              "parameter_shortname": "Output dB",
              "parameter_initial": [
                -3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": -36,
              "parameter_mmax": 6,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "live.menu",
          "patching_rect": [
            1055,
            350,
            110,
            55
          ],
          "varname": "autopitch",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Source pitch",
              "parameter_shortname": "Source pitch",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Manual",
                "Detected"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Manual",
            "Detected"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_autopitch",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Source pitch",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "live.dial",
          "patching_rect": [
            40,
            435,
            110,
            55
          ],
          "varname": "manualroot",
          "presentation": 1,
          "presentation_rect": [
            116,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Manual MIDI root",
              "parameter_shortname": "Manual MIDI root",
              "parameter_initial": [
                60
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 24,
              "parameter_mmax": 96,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "live.menu",
          "patching_rect": [
            185,
            435,
            110,
            55
          ],
          "varname": "reverse",
          "presentation": 1,
          "presentation_rect": [
            218,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Direction",
              "parameter_shortname": "Direction",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Forward",
                "Reverse"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Forward",
            "Reverse"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_reverse",
          "presentation": 1,
          "presentation_rect": [
            218,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Direction",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "live.dial",
          "patching_rect": [
            330,
            435,
            110,
            55
          ],
          "varname": "attack",
          "presentation": 1,
          "presentation_rect": [
            319,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Attack sec",
              "parameter_shortname": "Attack",
              "parameter_initial": [
                0.008
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.003,
              "parameter_mmax": 3,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            435,
            110,
            55
          ],
          "varname": "release",
          "presentation": 1,
          "presentation_rect": [
            420,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Release sec",
              "parameter_shortname": "Release",
              "parameter_initial": [
                0.3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.025,
              "parameter_mmax": 8,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "live.dial",
          "patching_rect": [
            620,
            435,
            110,
            55
          ],
          "varname": "tone",
          "presentation": 1,
          "presentation_rect": [
            521,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Tone Hz",
              "parameter_shortname": "Tone Hz",
              "parameter_initial": [
                12000
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 100,
              "parameter_mmax": 16000,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "live.dial",
          "patching_rect": [
            765,
            435,
            110,
            55
          ],
          "varname": "pressureDepth",
          "presentation": 1,
          "presentation_rect": [
            622,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Pressure",
              "parameter_shortname": "Pressure",
              "parameter_initial": [
                0.3
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "live.menu",
          "patching_rect": [
            910,
            435,
            110,
            55
          ],
          "varname": "timemode",
          "presentation": 1,
          "presentation_rect": [
            15,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Time mode",
              "parameter_shortname": "Time mode",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Resample",
                "Stretch"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Resample",
            "Stretch"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_timemode",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Time mode",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "live.menu",
          "patching_rect": [
            1055,
            435,
            110,
            55
          ],
          "varname": "stretchbeats",
          "presentation": 1,
          "presentation_rect": [
            116,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Stretch length",
              "parameter_shortname": "Stretch length",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 6,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Original",
                "1/4",
                "1/2",
                "1 bar",
                "2 bars",
                "4 bars",
                "8 bars"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Original",
            "1/4",
            "1/2",
            "1 bar",
            "2 bars",
            "4 bars",
            "8 bars"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_stretchbeats",
          "presentation": 1,
          "presentation_rect": [
            116,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Stretch length",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-28",
          "maxclass": "live.dial",
          "patching_rect": [
            40,
            520,
            110,
            55
          ],
          "varname": "playbackrate",
          "presentation": 1,
          "presentation_rect": [
            319,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Free speed",
              "parameter_shortname": "Free speed",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0.25,
              "parameter_mmax": 4,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-29",
          "maxclass": "live.dial",
          "patching_rect": [
            185,
            520,
            110,
            55
          ],
          "varname": "grainms",
          "presentation": 1,
          "presentation_rect": [
            420,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Grain ms",
              "parameter_shortname": "Grain ms",
              "parameter_initial": [
                60
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 20,
              "parameter_mmax": 120,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-30",
          "maxclass": "live.menu",
          "patching_rect": [
            330,
            520,
            110,
            55
          ],
          "varname": "autotrim",
          "presentation": 1,
          "presentation_rect": [
            521,
            78,
            84,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Auto trim start",
              "parameter_shortname": "Auto trim start",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Keep silence",
                "Trim start"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Keep silence",
            "Trim start"
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-31",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "label_autotrim",
          "presentation": 1,
          "presentation_rect": [
            521,
            58,
            84,
            15
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Auto trim start",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-32",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "timing_help",
          "presentation": 0,
          "presentation_rect": [
            15,
            148,
            525,
            16
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Trim skips leading silence; Keep silence preserves timing. Grain size applies to Stretch.",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-33",
          "maxclass": "live.dial",
          "patching_rect": [
            475,
            520,
            110,
            55
          ],
          "varname": "bendrange",
          "presentation": 1,
          "presentation_rect": [
            15,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "MPE bend",
              "parameter_shortname": "MPE bend",
              "parameter_initial": [
                48
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 1,
              "parameter_mmax": 96,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-34",
          "maxclass": "live.dial",
          "patching_rect": [
            620,
            520,
            110,
            55
          ],
          "varname": "masterrange",
          "presentation": 1,
          "presentation_rect": [
            116,
            58,
            84,
            65
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Main bend",
              "parameter_shortname": "Main bend",
              "parameter_initial": [
                2
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 1,
              "parameter_mmax": 24,
              "parameter_type": 0,
              "parameter_unitstyle": 1
            }
          },
          "numinlets": 1,
          "numoutlets": 2,
          "showname": 1,
          "shownumber": 1,
          "fontname": "Arial",
          "fontsize": 10,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activedialcolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "activefgdialcolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activeneedlecolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "needlecolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fgdialcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "focusbordercolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-35",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "expression_help",
          "presentation": 1,
          "presentation_rect": [
            220,
            65,
            480,
            40
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "MPE bend, pressure, slide and sustain. Use Live scale snaps note-on and supplies harmony degrees.",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-36",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "sample_status",
          "presentation": 1,
          "presentation_rect": [
            12,
            126,
            420,
            18
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Select a slot matching the audio capture device",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-37",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "input_level",
          "presentation": 1,
          "presentation_rect": [
            442,
            126,
            265,
            18
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "INPUT / waiting",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-38",
          "maxclass": "live.text",
          "patching_rect": [
            765,
            520,
            110,
            55
          ],
          "varname": "transport",
          "presentation": 1,
          "presentation_rect": [
            8,
            5,
            38,
            22
          ],
          "parameter_enable": 0,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Transport",
              "parameter_shortname": "Transport",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Play",
                "Stop"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Play",
            "Stop"
          ],
          "texton": "Stop",
          "mode": 1,
          "text": "Clip",
          "fontname": "Arial",
          "fontsize": 9,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "annotation": "This track’s Session clip only. Stop/resume its current or selected clip. Live must already be running. Return/Main: no clip."
        }
      },
      {
        "box": {
          "id": "obj-39",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "brand",
          "presentation": 1,
          "presentation_rect": [
            54,
            17,
            178,
            17
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 12,
          "text": "Kuwa Mashine",
          "fontname": "Arial",
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "umenu",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "presets",
          "items": [
            "Choose preset...",
            ",",
            "01  Old school keys",
            ",",
            "02  Stretch phrase",
            ",",
            "03  Voice triad",
            ",",
            "04  Seventh cloud",
            ",",
            "05  Rolling grab",
            ",",
            "06  Reverse choir"
          ],
          "presentation": 1,
          "presentation_rect": [
            238,
            5,
            160,
            22
          ],
          "fontname": "Arial",
          "fontsize": 10,
          "bgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend preset"
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "tab",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "tabs",
          "tabs": [
            "SAMPLE / PLAY",
            "TONE",
            "TIMING",
            "EXPRESSION"
          ],
          "presentation": 1,
          "presentation_rect": [
            412,
            5,
            228,
            22
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "fontname": "Arial",
          "fontsize": 10,
          "bgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "htabcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "htextcolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "tabcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ]
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend page"
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "live.text",
          "patching_rect": [
            910,
            520,
            110,
            55
          ],
          "varname": "follow",
          "presentation": 1,
          "presentation_rect": [
            602,
            144,
            110,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Global scale",
              "parameter_shortname": "Global scale",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Manual scale",
                "Live scale"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Use Live scale",
            "Following Live"
          ],
          "texton": "Following Live",
          "mode": 1,
          "text": "Live scale",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Manual scale",
          "automationon": "Live scale"
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "live.text",
          "patching_rect": [
            1055,
            520,
            110,
            55
          ],
          "varname": "panic",
          "presentation": 1,
          "presentation_rect": [
            648,
            5,
            64,
            22
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Panic",
              "parameter_shortname": "Panic",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Ready",
                "Muted"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Mute",
            "MUTED"
          ],
          "texton": "MUTED",
          "mode": 1,
          "text": "Mute",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Ready",
          "automationon": "Muted"
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "comment",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "scale_status",
          "presentation": 0,
          "presentation_rect": [
            553,
            145,
            161,
            16
          ],
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "fontsize": 10,
          "text": "Live scale: waiting",
          "fontname": "Arial"
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "newobj",
          "patching_rect": [
            800,
            230,
            140,
            22
          ],
          "varname": "control",
          "numinlets": 1,
          "numoutlets": 3,
          "text": "js kuwa-sampler-control-20261031v.js"
        }
      },
      {
        "box": {
          "id": "obj-48",
          "maxclass": "newobj",
          "patching_rect": [
            800,
            170,
            100,
            22
          ],
          "text": "live.thisdevice"
        }
      },
      {
        "box": {
          "id": "obj-49",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "obj-50",
          "maxclass": "message",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "ready"
        }
      },
      {
        "box": {
          "id": "obj-51",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            250,
            90,
            22
          ],
          "numinlets": 1,
          "numoutlets": 9,
          "text": "plugsync~"
        }
      },
      {
        "box": {
          "id": "obj-52",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "change"
        }
      },
      {
        "box": {
          "id": "obj-53",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend running"
        }
      },
      {
        "box": {
          "id": "obj-54",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "adstatus sr"
        }
      },
      {
        "box": {
          "id": "obj-55",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "loadbang"
        }
      },
      {
        "box": {
          "id": "obj-56",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "expr 60. * $f2 / max($f1, 1.)"
        }
      },
      {
        "box": {
          "id": "obj-57",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "change 0."
        }
      },
      {
        "box": {
          "id": "obj-58",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend tempo"
        }
      },
      {
        "box": {
          "id": "obj-59",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param slot"
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param capturelength"
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param capture_mode"
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param sample_capture"
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param harmony"
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param sampleloop"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param output"
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param autopitch"
        }
      },
      {
        "box": {
          "id": "obj-67",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param manualroot"
        }
      },
      {
        "box": {
          "id": "obj-68",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param reverse"
        }
      },
      {
        "box": {
          "id": "obj-69",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param attack"
        }
      },
      {
        "box": {
          "id": "obj-70",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param release"
        }
      },
      {
        "box": {
          "id": "obj-71",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param tone"
        }
      },
      {
        "box": {
          "id": "obj-72",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param pressureDepth"
        }
      },
      {
        "box": {
          "id": "obj-73",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param timemode"
        }
      },
      {
        "box": {
          "id": "obj-74",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param stretchbeats"
        }
      },
      {
        "box": {
          "id": "obj-75",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param playbackrate"
        }
      },
      {
        "box": {
          "id": "obj-76",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param grainms"
        }
      },
      {
        "box": {
          "id": "obj-77",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param autotrim"
        }
      },
      {
        "box": {
          "id": "obj-78",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param bendrange"
        }
      },
      {
        "box": {
          "id": "obj-79",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param masterrange"
        }
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param transport"
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param follow"
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "prepend param panic"
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "text": "midiin"
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "engine",
          "text": "js kuwa-sampler-midi-20261031v.js"
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "sample_receive",
          "text": "receive emuk_sample_state_1"
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            300,
            150,
            22
          ],
          "varname": "sample_commands",
          "text": "forward emuk_sample_cmd_1"
        }
      },
      {
        "box": {
          "id": "obj-901",
          "maxclass": "newobj",
          "text": "live.banks",
          "varname": "nsDefaultBanks",
          "patching_rect": [
            1740,
            1740,
            70,
            22
          ],
          "numinlets": 1,
          "numoutlets": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-2000",
          "varname": "device_identity",
          "maxclass": "comment",
          "patching_rect": [
            20,
            3000,
            130,
            22
          ],
          "presentation": 1,
          "presentation_rect": [
            54,
            0,
            178,
            18
          ],
          "fontname": "Arial",
          "fontface": 1,
          "fontsize": 12,
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "text": "Live Sampler"
        }
      },
      {
        "box": {
          "id": "obj-1999",
          "maxclass": "live.text",
          "patching_rect": [
            475,
            350,
            110,
            55
          ],
          "varname": "audition",
          "presentation": 1,
          "presentation_rect": [
            12,
            145,
            100,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Audition",
              "parameter_shortname": "Audition",
              "parameter_initial": [
                0
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Audition",
                "Stop preview"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "SAMPLE",
            "SAMPLE"
          ],
          "texton": "Stop preview",
          "mode": 1,
          "text": "Audition",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "automation": "Audition",
          "automationon": "Stop preview"
        }
      },
      {
        "box": {
          "id": "obj-2001",
          "varname": "audition_pre",
          "maxclass": "newobj",
          "patching_rect": [
            20,
            3001,
            130,
            22
          ],
          "text": "prepend param audition"
        }
      },
      {
        "box": {
          "id": "obj-2002",
          "varname": "sampler_hint",
          "maxclass": "comment",
          "patching_rect": [
            20,
            3002,
            130,
            22
          ],
          "presentation": 1,
          "presentation_rect": [
            120,
            148,
            300,
            16
          ],
          "fontname": "Arial",
          "fontsize": 9,
          "textcolor": [
            0.3568627450980392,
            0.3764705882352941,
            0.32941176470588235,
            1
          ],
          "text": "One-shot plays the full phrase; Loop follows held notes."
        }
      },
      {
        "box": {
          "id": "autolevel",
          "maxclass": "live.text",
          "patching_rect": [
            910,
            520,
            110,
            55
          ],
          "varname": "autolevel",
          "presentation": 1,
          "presentation_rect": [
            430,
            145,
            92,
            20
          ],
          "parameter_enable": 1,
          "saved_attribute_attributes": {
            "valueof": {
              "parameter_longname": "Auto level",
              "parameter_shortname": "Auto level",
              "parameter_initial": [
                1
              ],
              "parameter_initial_enable": 1,
              "parameter_mmin": 0,
              "parameter_mmax": 1,
              "parameter_type": 2,
              "parameter_unitstyle": 0,
              "parameter_enum": [
                "Auto level OFF",
                "Auto level ON"
              ]
            }
          },
          "numinlets": 1,
          "numoutlets": 3,
          "items": [
            "Use Live scale",
            "Following Live"
          ],
          "texton": "Auto level",
          "mode": 1,
          "text": "Auto level",
          "fontname": "Arial",
          "fontsize": 10,
          "activebgcolor": [
            0.9058823529411765,
            0.8901960784313725,
            0.8392156862745098,
            1
          ],
          "activebgoncolor": [
            0.7294117647058823,
            0.24705882352941178,
            0.1803921568627451,
            1
          ],
          "activetextcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "activetextoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "textcolor": [
            0.1450980392156863,
            0.1568627450980392,
            0.12549019607843137,
            1
          ],
          "textoncolor": [
            0.9450980392156862,
            0.9333333333333333,
            0.8941176470588236,
            1
          ],
          "bordercolor": [
            0.7843137254901961,
            0.788235294117647,
            0.7294117647058823,
            1
          ],
          "hidden": 0,
          "automation": "Auto level OFF",
          "automationon": "Auto level ON"
        }
      },
      {
        "box": {
          "id": "autolevel_pre",
          "varname": "autolevel_pre",
          "maxclass": "newobj",
          "text": "prepend param autolevel",
          "patching_rect": [
            20,
            3108,
            220,
            22
          ]
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-1",
            0
          ],
          "destination": [
            "obj-2",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1",
            1
          ],
          "destination": [
            "obj-2",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-41",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-43",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-48",
            0
          ],
          "destination": [
            "obj-49",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-49",
            0
          ],
          "destination": [
            "obj-50",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-50",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            0
          ],
          "destination": [
            "obj-52",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-52",
            0
          ],
          "destination": [
            "obj-53",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-53",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-55",
            0
          ],
          "destination": [
            "obj-54",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-54",
            1
          ],
          "destination": [
            "obj-56",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-51",
            5
          ],
          "destination": [
            "obj-56",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-56",
            0
          ],
          "destination": [
            "obj-57",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-57",
            0
          ],
          "destination": [
            "obj-58",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-58",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            0
          ],
          "destination": [
            "obj-59",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-59",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            0
          ],
          "destination": [
            "obj-60",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-7",
            0
          ],
          "destination": [
            "obj-61",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            0
          ],
          "destination": [
            "obj-62",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-62",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-63",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-64",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-64",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-14",
            0
          ],
          "destination": [
            "obj-65",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-65",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-66",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-66",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-67",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-67",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-18",
            0
          ],
          "destination": [
            "obj-68",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-68",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-69",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-69",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-21",
            0
          ],
          "destination": [
            "obj-70",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-70",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-22",
            0
          ],
          "destination": [
            "obj-71",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-71",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-72",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-72",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-24",
            0
          ],
          "destination": [
            "obj-73",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-73",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-74",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-74",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-28",
            0
          ],
          "destination": [
            "obj-75",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-75",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-29",
            0
          ],
          "destination": [
            "obj-76",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-76",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-30",
            0
          ],
          "destination": [
            "obj-77",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-77",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-33",
            0
          ],
          "destination": [
            "obj-78",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-78",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-34",
            0
          ],
          "destination": [
            "obj-79",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-79",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-38",
            0
          ],
          "destination": [
            "obj-80",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-80",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-81",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-81",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-82",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-82",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-83",
            0
          ],
          "destination": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            2
          ],
          "destination": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-85",
            0
          ],
          "destination": [
            "obj-84",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            1
          ],
          "destination": [
            "obj-86",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-84",
            0
          ],
          "destination": [
            "obj-1",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-1999",
            0
          ],
          "destination": [
            "obj-2001",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-2001",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "autolevel",
            0
          ],
          "destination": [
            "autolevel_pre",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "autolevel_pre",
            0
          ],
          "destination": [
            "obj-47",
            0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "kuwa-sampler-midi-20261031v.js",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "kuwa-sampler-control-20261031v.js",
        "type": "TEXT",
        "implicit": 1
      }
    ],
    "latency": 0,
    "project": {
      "version": 1,
      "creationdate": 3590052838,
      "modificationdate": 3590052838,
      "viewrect": [
        0.0,
        0.0,
        300.0,
        500.0
      ],
      "autoorganize": 1,
      "hideprojectwindow": 1,
      "showdependencies": 1,
      "autolocalize": 0,
      "contents": {
        "patchers": {}
      },
      "layout": {},
      "searchpath": {},
      "detailsvisible": 0,
      "amxdtype": 1768515945,
      "readonly": 0,
      "devpathtype": 0,
      "devpath": ".",
      "sortmode": 0,
      "viewmode": 0
    },
    "autosave": 0,
    "parameters": {
      "obj-3": [
        "Capture slot",
        "Capture slot",
        0
      ],
      "obj-5": [
        "Length",
        "Length",
        0
      ],
      "obj-7": [
        "Capture mode",
        "Capture mode",
        0
      ],
      "obj-9": [
        "Sample",
        "Sample",
        0
      ],
      "obj-10": [
        "Harmony",
        "Harmony",
        0
      ],
      "obj-12": [
        "Playback",
        "Playback",
        0
      ],
      "obj-14": [
        "Output dB",
        "Output dB",
        0
      ],
      "obj-15": [
        "Source pitch",
        "Source pitch",
        0
      ],
      "obj-17": [
        "Manual MIDI root",
        "Manual MIDI root",
        0
      ],
      "obj-18": [
        "Direction",
        "Direction",
        0
      ],
      "obj-20": [
        "Attack sec",
        "Attack sec",
        0
      ],
      "obj-21": [
        "Release sec",
        "Release sec",
        0
      ],
      "obj-22": [
        "Tone Hz",
        "Tone Hz",
        0
      ],
      "obj-23": [
        "Pressure",
        "Pressure",
        0
      ],
      "obj-24": [
        "Time mode",
        "Time mode",
        0
      ],
      "obj-26": [
        "Stretch length",
        "Stretch length",
        0
      ],
      "obj-28": [
        "Free speed",
        "Free speed",
        0
      ],
      "obj-29": [
        "Grain ms",
        "Grain ms",
        0
      ],
      "obj-30": [
        "Auto trim start",
        "Auto trim start",
        0
      ],
      "obj-33": [
        "MPE bend",
        "MPE bend",
        0
      ],
      "obj-34": [
        "Main bend",
        "Main bend",
        0
      ],
      "obj-44": [
        "Global scale",
        "Global scale",
        0
      ],
      "obj-45": [
        "Panic",
        "Panic",
        0
      ],
      "parameterbanks": {
        "0": {
          "index": 0,
          "name": "Perform",
          "parameters": [
            "Tone Hz",
            "Harmony",
            "Sample",
            "Length",
            "Time mode",
            "Direction",
            "Pressure",
            "Output dB"
          ]
        },
        "1": {
          "index": 1,
          "name": "Capture",
          "parameters": [
            "Capture slot",
            "Length",
            "Capture mode",
            "Sample",
            "Auto trim start",
            "Source pitch",
            "Manual MIDI root",
            "Output dB"
          ]
        },
        "2": {
          "index": 2,
          "name": "Time stretch",
          "parameters": [
            "Time mode",
            "Stretch length",
            "Free speed",
            "Grain ms",
            "Direction",
            "Playback",
            "Release sec",
            "Output dB"
          ]
        },
        "3": {
          "index": 3,
          "name": "MPE harmony",
          "parameters": [
            "Harmony",
            "Global scale",
            "MPE bend",
            "Main bend",
            "Attack sec",
            "Release sec",
            "Pressure",
            "Panic"
          ]
        },
        "4": {
          "index": 4,
          "name": "Audition",
          "parameters": [
            "Sample",
            "Audition",
            "Capture slot",
            "Length",
            "Time mode",
            "Harmony",
            "Tone Hz",
            "Output dB"
          ]
        }
      },
      "obj-1999": [
        "Audition",
        "Audition",
        0
      ],
      "autolevel": [
        "Auto level",
        "Auto level",
        0
      ]
    },
    "bgcolor": [
      0.9450980392156862,
      0.9333333333333333,
      0.8941176470588236,
      1
    ],
    "is_mpe": 1,
    "external_mpe_tuning_enabled": 0,
    "editing_bgcolor": [
      0.9450980392156862,
      0.9333333333333333,
      0.8941176470588236,
      1
    ]
  }
}
