package Game_fla
{
   import adobe.utils.*;
   import com.newgrounds.*;
   import com.newgrounds.components.APIConnector;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;

   [SWF(width="640",height="480",backgroundColor="#333333",frameRate="30")]
   public dynamic class MainTimeline extends MovieClip
   {

      public var lootmenu:LootMenu;

      public var equip_menu:EquipMenu;

      public var default_gear_head:Array;

      public var bloodsplatteroff:Boolean;

      public var sfx_volume:Number;

      public var lockedrooms:Array;

      public var explored:Array;

      public var totalRooms:*;

      public var trickydata:Array;

      public var halo:Boolean;

      public var gear_armo:Array;

      public var door_right:MovieClip;

      public var leftwall:MovieClip;

      public var lootdata:Array;

      public var __setPropDict:Dictionary = new Dictionary(true);

      public var backdrop:MovieClip;

      public var lrd_gear_item:Array;

      public var savemenu:SaveMenu;

      public var __id0_:APIConnector;

      public var bgm_volume:Number;

      public var exp_count:int;

      public var bgm_channel:SoundChannel;

      public var gear_head:Array;

      public var cm:*;

      public var mainmenu:*;

      public var default_gear_hand:Array;

      public var easymode:Boolean;

      public var options:*;

      public var elevlock:MovieClip;

      public var bgm:*;

      public var enemy_chardata:Array;

      public var lrd_gear_armo:Array;

      public var ge:GameEngine;

      public var elevator:MovieClip;

      public var lrd_current_room:int;

      public var lrd_pid_energy:int;

      public var lrd_player_chardata:Array;

      public var roomdata:Array;

      public var tipsenabled:Boolean;

      public var minimap_button:SimpleButton;

      public var nav:NavMenu;

      public var gear_hand:Array;

      public var lock:Object;

      public var lrd_gear_head:Array;

      public var locker:MovieClip;

      public var default_gear_item:Array;

      public var noenemies:Boolean;

      public var nextentry:String;

      public var map:MapMenu;

      public var prev_room:uint;

      public var crackedleft:MovieClip;

      public var doorlockleft:MovieClip;

      public var idleanimsoff:*;

      public var pid:Boolean;

      public var isdark:Array;

      public var minimap:MapMenu;

      public var player_chardata:Array;

      public var lrd_explored:Array;

      public var pid_energy:int;

      public var lrd_gear_hand:Array;

      public var gear_item:Array;

      public var default_gear_armo:Array;

      public var jesusdata:Array;

      public var current_room:uint;

      public var crackedright:MovieClip;

      public var rightwall:MovieClip;

      public var doorlockright:MovieClip;

      public var keycard:int;

      public var door_left:MovieClip;

      public function MainTimeline()
      {
         super();
         addFrameScript(1,frame2,0,frame1);
      }

      public function outLocker(param1:*) : *
      {
         Util.removeFilterFromMC(locker);
      }

      public function saveLastRoomData() : *
      {
         var _loc1_:* = undefined;
         lrd_current_room = prev_room;
         lrd_gear_item = [];
         for(_loc1_ in gear_item)
         {
            lrd_gear_item[_loc1_] = gear_item[_loc1_];
         }
         lrd_explored = explored;
         lrd_pid_energy = pid_energy;
      }

      public function unlockMedal(param1:*) : *
      {
         API.unlockMedal(param1);
      }

      public function setDefaultLockData() : *
      {
         lockedrooms = [];
         lockedrooms[6] = {
            "door":"up",
            "type":"elev",
            "level":2
         };
         lockedrooms[7] = {
            "door":"left",
            "type":"door",
            "level":3
         };
         lockedrooms[13] = {
            "door":"left",
            "type":"door",
            "level":1
         };
         lockedrooms[19] = {
            "door":"down",
            "type":"elev",
            "level":1
         };
         lockedrooms[22] = {
            "door":"right",
            "type":"door",
            "level":2
         };
         lockedrooms[39] = {
            "door":"left",
            "type":"door",
            "level":2
         };
         lockedrooms[74] = {
            "door":"right",
            "type":"door",
            "level":2
         };
         lockedrooms[49] = {
            "door":"right",
            "type":"door",
            "level":3
         };
         lockedrooms[47] = {
            "door":"right",
            "type":"door",
            "level":2
         };
         lockedrooms[61] = {
            "door":"up",
            "type":"elev",
            "level":4
         };
         lockedrooms[78] = {
            "door":"up",
            "type":"elev",
            "level":4
         };
         lockedrooms[83] = {
            "door":"right",
            "type":"door",
            "level":4
         };
         lockedrooms[99] = {
            "door":"left",
            "type":"door",
            "level":3
         };
         lockedrooms[118] = {
            "door":"right",
            "type":"door",
            "level":3
         };
         lockedrooms[121] = {
            "door":"right",
            "type":"door",
            "level":4
         };
         lockedrooms[132] = {
            "door":"down",
            "type":"elev",
            "level":4
         };
         lockedrooms[158] = {
            "door":"up",
            "type":"elev",
            "level":4
         };
         lockedrooms[56] = {
            "door":"left",
            "type":"crack",
            "level":1
         };
         lockedrooms[66] = {
            "door":"right",
            "type":"crack",
            "level":1
         };
         lockedrooms[79] = {
            "door":"right",
            "type":"crack",
            "level":1
         };
         lockedrooms[88] = {
            "door":"left",
            "type":"crack",
            "level":1
         };
         lockedrooms[109] = {
            "door":"right",
            "type":"crack",
            "level":1
         };
         lockedrooms[111] = {
            "door":"left",
            "type":"crack",
            "level":1
         };
         lockedrooms[128] = {
            "door":"right",
            "type":"crack",
            "level":1
         };
         lockedrooms[152] = {
            "door":"right",
            "type":"crack",
            "level":1
         };
         lockedrooms[159] = {
            "door":"left",
            "type":"crack",
            "level":1
         };
      }

      public function clickedLocker(param1:*) : *
      {
         if(!ge.paused)
         {
            locker.gotoAndStop(2);
            lootmenu.visible = true;
            lootmenu.updateButtons(lootdata[current_room]);
            ge.paused = true;
            nav.visible = false;
            playSound("_SFX_locker");
         }
      }

      public function countEquips(param1:*) : *
      {
         var _loc2_:uint = 0;
         var _loc3_:* = undefined;
         _loc2_ = 0;
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            if(ge["pchar" + _loc3_].weapon1 == param1)
            {
               _loc2_++;
            }
            if(ge["pchar" + _loc3_].weapon2 == param1)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }

      public function playSound(param1:*) : *
      {
         var sfx:* = undefined;
         var sound_channel:* = undefined;
         var trans:SoundTransform = null;
         var sfx_name:* = param1;
         try
         {
            sfx = new (getDefinitionByName(sfx_name))();
            sound_channel = new SoundChannel();
            trans = sound_channel.soundTransform;
            trans.volume = sfx_volume;
            sound_channel = sfx.play(0,1,trans);
         }
         catch(e:*)
         {
            trace("playSound() ",e);
         }
      }

      public function closeLootMenu() : *
      {
         lootmenu.visible = false;
         ge.paused = false;
         nav.visible = true;
      }

      public function get flashbang() : int
      {
         return gear_item[3];
      }

      public function set flashbang(param1:int) : void
      {
         gear_item[3] = param1;
      }

      public function switchRoomNumber(param1:*) : *
      {
         if(roomdata[current_room][param1] == prev_room)
         {
            noenemies = true;
         }
         else
         {
            noenemies = false;
         }
         prev_room = current_room;
         current_room = roomdata[current_room][param1];
      }

      public function countExplored() : *
      {
         var _loc1_:* = undefined;
         exp_count = 0;
         _loc1_ = 1;
         while(_loc1_ <= 176)
         {
            if(explored[_loc1_] == true)
            {
               var _loc3_:int = int(exp_count + 1);
               exp_count = _loc3_;
            }
            _loc1_++;
         }
         return exp_count;
      }

      internal function frame1() : *
      {
         if(__setPropDict[__id0_] == undefined || int(__setPropDict[__id0_]) != 1)
         {
            __setPropDict[__id0_] = currentFrame;
            __setProp___id0__preloader_ngloader_1();
         }
      }

      public function nextRoom(param1:* = true) : *
      {
         var rd:* = undefined;
         var edata:* = undefined;
         var saveextradata:* = param1;
         itemBugFix();
         try
         {
            saveLastRoomData();
         }
         catch(e:*)
         {
         }
         locker.alpha = 1;
         nav.visible = false;
         nav.cover.visible = false;
         if(ge != null)
         {
            if(saveextradata)
            {
               player_chardata[0].abshp = ge.pchar1.hp;
               player_chardata[1].abshp = ge.pchar2.hp;
               player_chardata[2].abshp = ge.pchar3.hp;
               player_chardata[3].abshp = ge.pchar4.hp;
               player_chardata[0].weapon1 = ge.pchar1.weapon1;
               player_chardata[1].weapon1 = ge.pchar2.weapon1;
               player_chardata[2].weapon1 = ge.pchar3.weapon1;
               player_chardata[3].weapon1 = ge.pchar4.weapon1;
               player_chardata[0].weapon2 = ge.pchar1.weapon2;
               player_chardata[1].weapon2 = ge.pchar2.weapon2;
               player_chardata[2].weapon2 = ge.pchar3.weapon2;
               player_chardata[3].weapon2 = ge.pchar4.weapon2;
            }
            try
            {
               ge.dispose();
               removeChild(ge);
            }
            catch(e:*)
            {
            }
         }
         ge = new GameEngine();
         addChild(ge);
         if(current_room <= 0)
         {
            current_room = 1;
         }
         rd = roomdata[current_room];
         edata = enemy_chardata[current_room];
         if(!(edata is Array))
         {
            edata = [];
         }
         else if(current_room != 166)
         {
            if(current_room == 107)
            {
               if(keycard >= 3)
               {
                  edata = [];
               }
            }
            else if(current_room == 71)
            {
               if(halo)
               {
                  edata = [];
               }
            }
            else if(current_room == 150)
            {
               if(pid)
               {
                  edata = [];
               }
            }
            else if((easymode || Math.random() >= 0.5) && Boolean(explored[current_room]))
            {
               edata = [];
            }
            else if(noenemies)
            {
               edata = [];
            }
         }
         if(lootdata[current_room] != null && lootdata[current_room] is Array)
         {
            if(lootdata[current_room].length > 0)
            {
               locker.gotoAndStop(1);
            }
            else
            {
               locker.gotoAndStop(2);
            }
            locker.visible = true;
            locker.mouseEnabled = false;
         }
         else
         {
            locker.visible = false;
         }
         ge.init(player_chardata,edata,nextentry,isdark[current_room] == true,nvg);
         if(edata.length <= 0)
         {
            explored[current_room] = true;
         }
         equip_menu.engine = ge;
         nav.engine = ge;
         nav.up.alpha = 1;
         nav.down.alpha = 1;
         ge.equip_menu = equip_menu;
         if(getChildIndex(ge) > getChildIndex(nav))
         {
            setChildIndex(ge,getChildIndex(nav));
         }
         updateMaps();
         updateNav(rd[0] > 0,rd[1] > 0,rd[2] > 0,rd[3] > 0);
         backdrop.gotoAndStop(current_room);
         playMusic();
      }

      public function copyCharDataObject(param1:*) : *
      {
         var _loc2_:* = undefined;
         return {
            "col":param1.col,
            "row":param1.row,
            "weapon1":param1.weapon1,
            "weapon2":param1.weapon2,
            "head":param1.head,
            "armor":param1.armor,
            "charclass":param1.charclass,
            "abshp":param1.abshp
         };
      }

      public function enableLocker() : *
      {
         if(locker.visible)
         {
            if(lootdata[current_room].length > 0)
            {
               locker.mouseEnabled = true;
            }
         }
      }

      public function setDefaultGearData() : *
      {
         gear_item = default_gear_item;
         gear_head = default_gear_head;
         gear_armo = default_gear_armo;
         gear_hand = default_gear_hand;
      }

      public function showSaveMenu() : *
      {
         savemenu.updateChars();
         nav.visible = false;
         savemenu.visible = true;
         playSound("_SFX_Open");
      }

      internal function frame2() : *
      {
         roomdata = [];
         roomdata[1] = [0,2,0,0];
         roomdata[2] = [1,3,0,0];
         roomdata[3] = [2,9,4,0];
         roomdata[4] = [5,6,0,3];
         roomdata[5] = [0,4,0,0];
         roomdata[6] = [4,0,7,0];
         roomdata[7] = [8,0,0,6];
         roomdata[8] = [0,7,0,0];
         roomdata[9] = [3,10,0,0];
         roomdata[10] = [9,11,0,0];
         roomdata[11] = [10,12,0,0];
         roomdata[12] = [11,16,0,13];
         roomdata[13] = [15,14,12,0];
         roomdata[14] = [13,0,0,0];
         roomdata[15] = [0,13,0,0];
         roomdata[16] = [12,17,0,0];
         roomdata[17] = [16,18,0,0];
         roomdata[18] = [17,19,0,0];
         roomdata[19] = [18,20,0,24];
         roomdata[20] = [19,21,0,0];
         roomdata[21] = [20,22,0,0];
         roomdata[22] = [21,23,0,0];
         roomdata[23] = [22,0,0,0];
         roomdata[24] = [0,25,19,29];
         roomdata[25] = [24,26,0,0];
         roomdata[26] = [25,27,0,0];
         roomdata[27] = [26,28,0,32];
         roomdata[28] = [27,0,0,0];
         roomdata[29] = [0,0,24,34];
         roomdata[30] = [0,31,0,35];
         roomdata[31] = [30,32,0,0];
         roomdata[32] = [31,33,27,0];
         roomdata[33] = [32,0,0,0];
         roomdata[34] = [0,0,29,39];
         roomdata[35] = [0,36,30,0];
         roomdata[36] = [35,37,0,0];
         roomdata[37] = [36,38,0,0];
         roomdata[38] = [37,0,0,44];
         roomdata[39] = [74,40,34,0];
         roomdata[40] = [39,41,0,0];
         roomdata[41] = [40,42,0,0];
         roomdata[42] = [41,43,0,0];
         roomdata[43] = [42,44,0,48];
         roomdata[44] = [43,45,38,0];
         roomdata[45] = [44,46,0,0];
         roomdata[46] = [45,47,0,0];
         roomdata[47] = [46,75,0,0];
         roomdata[48] = [51,49,43,0];
         roomdata[49] = [48,50,0,0];
         roomdata[50] = [49,0,0,120];
         roomdata[51] = [52,48,0,0];
         roomdata[52] = [53,51,0,0];
         roomdata[53] = [54,52,0,0];
         roomdata[54] = [55,53,0,0];
         roomdata[55] = [56,54,0,0];
         roomdata[56] = [57,55,0,0];
         roomdata[57] = [58,56,0,0];
         roomdata[58] = [59,57,0,0];
         roomdata[59] = [60,58,0,0];
         roomdata[60] = [61,59,65,0];
         roomdata[61] = [0,60,62,0];
         roomdata[62] = [0,0,63,61];
         roomdata[63] = [64,0,0,62];
         roomdata[64] = [0,63,0,0];
         roomdata[65] = [0,66,0,60];
         roomdata[66] = [65,67,0,0];
         roomdata[67] = [66,68,0,0];
         roomdata[68] = [67,69,73,0];
         roomdata[69] = [68,0,0,0];
         roomdata[70] = [0,71,0,0];
         roomdata[71] = [70,72,0,0];
         roomdata[72] = [71,73,0,0];
         roomdata[73] = [72,74,0,68];
         roomdata[74] = [73,39,0,0];
         roomdata[75] = [47,76,0,0];
         roomdata[76] = [75,77,0,0];
         roomdata[77] = [76,78,0,79];
         roomdata[78] = [77,0,161,0];
         roomdata[79] = [0,80,77,82];
         roomdata[80] = [79,81,0,0];
         roomdata[81] = [80,0,0,0];
         roomdata[82] = [88,0,79,83];
         roomdata[83] = [0,84,82,0];
         roomdata[84] = [83,0,85,0];
         roomdata[85] = [0,86,0,84];
         roomdata[86] = [85,0,0,87];
         roomdata[87] = [0,0,86,0];
         roomdata[88] = [90,82,0,89];
         roomdata[89] = [93,0,88,0];
         roomdata[90] = [0,88,91,0];
         roomdata[91] = [0,92,0,90];
         roomdata[92] = [91,0,0,0];
         roomdata[93] = [0,89,94,0];
         roomdata[94] = [95,0,0,93];
         roomdata[95] = [96,94,0,0];
         roomdata[96] = [97,95,0,0];
         roomdata[97] = [98,96,0,0];
         roomdata[98] = [99,97,0,101];
         roomdata[99] = [130,98,0,0];
         roomdata[100] = [0,101,0,0];
         roomdata[101] = [100,102,98,0];
         roomdata[102] = [101,103,0,0];
         roomdata[103] = [102,104,0,0];
         roomdata[104] = [103,105,0,0];
         roomdata[105] = [104,106,0,0];
         roomdata[106] = [105,0,0,111];
         roomdata[107] = [0,108,0,0];
         roomdata[108] = [107,109,0,0];
         roomdata[109] = [108,110,0,117];
         roomdata[110] = [109,0,0,0];
         roomdata[111] = [112,115,106,121];
         roomdata[112] = [113,111,0,0];
         roomdata[113] = [0,112,0,114];
         roomdata[114] = [0,0,113,0];
         roomdata[115] = [111,116,0,0];
         roomdata[116] = [115,117,0,0];
         roomdata[117] = [116,118,109,0];
         roomdata[118] = [117,119,0,0];
         roomdata[119] = [118,120,0,0];
         roomdata[120] = [119,0,50,0];
         roomdata[121] = [122,123,111,0];
         roomdata[122] = [0,121,0,0];
         roomdata[123] = [121,124,0,0];
         roomdata[124] = [123,125,0,0];
         roomdata[125] = [124,126,0,0];
         roomdata[126] = [125,127,0,0];
         roomdata[127] = [126,128,0,0];
         roomdata[128] = [127,129,0,0];
         roomdata[129] = [128,0,0,0];
         roomdata[130] = [131,99,0,0];
         roomdata[131] = [132,130,0,0];
         roomdata[132] = [133,131,0,159];
         roomdata[133] = [135,132,0,0];
         roomdata[134] = [0,159,0,0];
         roomdata[135] = [136,133,0,0];
         roomdata[136] = [0,135,0,137];
         roomdata[137] = [138,155,136,0];
         roomdata[138] = [139,137,0,0];
         roomdata[139] = [140,138,0,0];
         roomdata[140] = [144,139,0,141];
         roomdata[141] = [0,142,140,0];
         roomdata[142] = [141,143,0,0];
         roomdata[143] = [142,0,0,152];
         roomdata[144] = [0,140,0,0];
         roomdata[145] = [0,0,146,148];
         roomdata[146] = [0,0,0,145];
         roomdata[147] = [0,148,0,0];
         roomdata[148] = [147,149,145,0];
         roomdata[149] = [148,150,0,0];
         roomdata[150] = [149,151,0,0];
         roomdata[151] = [150,152,0,0];
         roomdata[152] = [151,153,143,0];
         roomdata[153] = [152,154,0,0];
         roomdata[154] = [153,0,0,0];
         roomdata[155] = [137,156,0,0];
         roomdata[156] = [155,157,0,0];
         roomdata[157] = [156,158,0,0];
         roomdata[158] = [157,0,159,0];
         roomdata[159] = [134,0,132,158];
         roomdata[160] = [161,170,0,171];
         roomdata[161] = [169,163,0,78];
         roomdata[162] = [161,0,0,163];
         roomdata[163] = [161,171,162,0];
         roomdata[164] = [165,161,176,0];
         roomdata[165] = [0,164,0,0];
         roomdata[166] = [0,167,0,0];
         roomdata[167] = [166,167,176,164];
         roomdata[168] = [0,0,161,169];
         roomdata[169] = [0,160,168,161];
         roomdata[170] = [160,172,0,0];
         roomdata[171] = [163,0,164,160];
         roomdata[172] = [0,0,161,168];
         roomdata[173] = [174,176,176,164];
         roomdata[174] = [175,167,176,164];
         roomdata[175] = [176,176,0,173];
         roomdata[176] = [175,175,0,164];
         setDefaultLootData();
         lockedrooms = [];
         setDefaultLockData();
         jesusdata = [{
            "col":7,
            "row":3,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"Heavy",
            "abshp":5
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":5
         },{
            "col":10,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":5
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":5
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":5
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.o316,
            "head":ITEM.JESUS,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":18
         }];
         trickydata = [{
            "col":10,
            "row":4,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":10,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":10,
            "row":0,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.TAC,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.TAC,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oBREN,
            "head":ITEM.TAC,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oBREN,
            "head":ITEM.TAC,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oWARNING,
            "head":ITEM.TRICKY,
            "armor":ITEM.TRICKY,
            "charclass":"Heavy",
            "abshp":12
         }];
         enemy_chardata = [];
         enemy_chardata[3] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":11,
            "armor":10,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[6] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[9] = [{
            "col":10,
            "row":0,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[10] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":10,
            "row":4,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[11] = [{
            "col":6,
            "row":1,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[13] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         }];
         enemy_chardata[17] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":0,
            "weapon1":ITEM.oCKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[18] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oAXE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oGLOCK,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[21] = [{
            "col":5,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[25] = [{
            "col":5,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":7,
            "row":0,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[26] = [{
            "col":9,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[28] = [{
            "col":5,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oGLOCK,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oGLOCK,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oGLOCK,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[30] = [{
            "col":8,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oTKNIFE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[31] = [{
            "col":6,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":1,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":5,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":4,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":5,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":4,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":5,
            "row":4,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":1,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[32] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":1,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":4,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":2,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oMACHETE,
            "head":1,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":4,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":2,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         }];
         enemy_chardata[34] = [{
            "col":8,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oTKNIFE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[37] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oBERETTA,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[39] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":5,
            "row":4,
            "weapon1":ITEM.oTKNIFE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":0,
            "weapon1":ITEM.oTKNIFE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oAUG,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":15
         },{
            "col":10,
            "row":0,
            "weapon1":ITEM.oAUG,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":15
         }];
         enemy_chardata[40] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":5,
            "row":3,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":3
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[42] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":5,
            "row":5,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         }];
         enemy_chardata[44] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":1,
            "armor":2,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oSAWNOFF,
            "head":4,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[47] = [{
            "col":5,
            "row":2,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":5,
            "row":4,
            "weapon1":ITEM.oSAWNOFF,
            "head":2,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oSAWNOFF,
            "head":1,
            "armor":3,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oGLOCK,
            "head":1,
            "armor":2,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.LEET,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":5
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[50] = [{
            "col":5,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.CLOWN,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":6,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":7,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":7,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[51] = [{
            "col":5,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":7,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":9,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         }];
         enemy_chardata[52] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":7,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":8,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":9,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         }];
         enemy_chardata[53] = [{
            "col":5,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":15
         }];
         enemy_chardata[55] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":7,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":8,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         }];
         enemy_chardata[56] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":8,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":8,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":15
         }];
         enemy_chardata[58] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":6,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":7,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.CLOWN,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":7,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":8,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":10,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":10,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":9,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.CLOWN,
            "charclass":"NONE",
            "abshp":12
         }];
         enemy_chardata[60] = [{
            "col":7,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[62] = [{
            "col":6,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":24
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":24
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":24
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":24
         }];
         enemy_chardata[65] = [{
            "col":6,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":18
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":10
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"Assault",
            "abshp":10
         }];
         enemy_chardata[66] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":6,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":7,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ZOMBIE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":9,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":8,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         }];
         enemy_chardata[68] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oAXE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         }];
         enemy_chardata[71] = jesusdata;
         enemy_chardata[73] = [{
            "col":6,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":5,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.CLOWN,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":5,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":8,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.TRICKY,
            "charclass":"NONE",
            "abshp":12
         },{
            "col":10,
            "row":4,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":18
         }];
         enemy_chardata[76] = [{
            "col":9,
            "row":2,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":5,
            "row":4,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[80] = [{
            "col":5,
            "row":4,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[89] = [{
            "col":5,
            "row":4,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         }];
         enemy_chardata[91] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":5,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":6,
            "row":0,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":8,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":32
         }];
         enemy_chardata[93] = [{
            "col":9,
            "row":5,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":5,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         }];
         enemy_chardata[95] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         }];
         enemy_chardata[97] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         }];
         enemy_chardata[100] = [{
            "col":10,
            "row":2,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Assault",
            "abshp":16
         },{
            "col":5,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":5,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"NONE",
            "abshp":10
         }];
         enemy_chardata[102] = [{
            "col":9,
            "row":1,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oTKNIFE,
            "head":4,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":5,
            "row":3,
            "weapon1":ITEM.oTKNIFE,
            "head":2,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":5,
            "row":5,
            "weapon1":ITEM.oTKNIFE,
            "head":1,
            "armor":5,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":0,
            "weapon1":ITEM.oAXE,
            "head":1,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":4,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oAXE,
            "head":5,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":2,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":3,
            "armor":1,
            "charclass":"NONE",
            "abshp":4
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":1,
            "armor":2,
            "charclass":"NONE",
            "abshp":4
         }];
         enemy_chardata[103] = [{
            "col":9,
            "row":0,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":5,
            "row":2,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oMACHETE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[104] = [{
            "col":9,
            "row":0,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         }];
         enemy_chardata[115] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[116] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[112] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oSW500,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oSW500,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[109] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         }];
         enemy_chardata[107] = [{
            "col":10,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":64,
            "scale":1.5
         },{
            "col":10,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":64,
            "scale":1.5
         },{
            "col":10,
            "row":3,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":64,
            "scale":1.5
         },{
            "col":10,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":64,
            "scale":1.5
         }];
         enemy_chardata[121] = [{
            "col":5,
            "row":2,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.o316,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":10,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         }];
         enemy_chardata[130] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":5,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         }];
         enemy_chardata[131] = [{
            "col":0,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":8,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         }];
         enemy_chardata[133] = [{
            "col":6,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"CQB",
            "abshp":12
         },{
            "col":7,
            "row":1,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oMP5,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Assault",
            "abshp":32
         }];
         enemy_chardata[135] = [{
            "col":7,
            "row":2,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         }];
         enemy_chardata[136] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         }];
         enemy_chardata[138] = [{
            "col":6,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         }];
         enemy_chardata[139] = [{
            "col":5,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         }];
         enemy_chardata[141] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":5,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         }];
         enemy_chardata[142] = [{
            "col":5,
            "row":2,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":8,
            "row":3,
            "weapon1":1,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         }];
         enemy_chardata[153] = [{
            "col":5,
            "row":2,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":32,
            "scale":1.25
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":32,
            "scale":1.25
         }];
         enemy_chardata[152] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oBERETTA,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Assault",
            "abshp":12
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.ATP,
            "armor":ITEM.CQB,
            "charclass":"Heavy",
            "abshp":12
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":12
         }];
         enemy_chardata[150] = trickydata;
         enemy_chardata[147] = [{
            "col":7,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         },{
            "col":7,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         },{
            "col":8,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         },{
            "col":8,
            "row":4,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":12,
            "scale":0.5
         }];
         enemy_chardata[124] = [{
            "col":5,
            "row":1,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":62,
            "scale":1.5
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oAUTOSHOTGUN,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oBREN,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[125] = [{
            "col":5,
            "row":2,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":62,
            "scale":1.5
         },{
            "col":6,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":62,
            "scale":1.5
         },{
            "col":6,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"Heavy",
            "abshp":32,
            "scale":1.25
         },{
            "col":7,
            "row":0,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":32,
            "scale":1.25
         },{
            "col":7,
            "row":5,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"CQB",
            "abshp":32,
            "scale":1.25
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oM60,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oBREN,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[127] = [{
            "col":7,
            "row":0,
            "weapon1":1,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ATP,
            "charclass":"CQB",
            "abshp":62,
            "scale":1.5
         },{
            "col":6,
            "row":1,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.WHITE,
            "armor":ITEM.LEET,
            "charclass":"Heavy",
            "abshp":32,
            "scale":1.25
         },{
            "col":5,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.CLOWN,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":8,
            "row":2,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oM60,
            "head":ITEM.ATP,
            "armor":ITEM.HEAVY,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[128] = [{
            "col":5,
            "row":1,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":62,
            "scale":1.5
         },{
            "col":6,
            "row":3,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":62,
            "scale":1.5
         },{
            "col":5,
            "row":5,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ZOMBIE,
            "armor":ITEM.ASSAULT,
            "charclass":"Heavy",
            "abshp":62,
            "scale":1.5
         },{
            "col":7,
            "row":2,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":7,
            "row":4,
            "weapon1":ITEM.oINGRAM,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":0,
            "weapon1":ITEM.oAUG,
            "head":ITEM.WHITE,
            "armor":ITEM.DEIMOS,
            "charclass":"Heavy",
            "abshp":48
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oAUG,
            "head":ITEM.WHITE,
            "armor":ITEM.DEIMOS,
            "charclass":"Heavy",
            "abshp":48
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oAUG,
            "head":ITEM.WHITE,
            "armor":ITEM.DEIMOS,
            "charclass":"Heavy",
            "abshp":48
         }];
         enemy_chardata[155] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":7,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":8,
            "row":4,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         }];
         enemy_chardata[156] = [{
            "col":0,
            "row":1,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":0,
            "row":5,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oMOSSBERG,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"Heavy",
            "abshp":20
         }];
         enemy_chardata[157] = [{
            "col":5,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":5,
            "row":1,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.ATP,
            "armor":ITEM.JESUS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":6,
            "row":2,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"CQB",
            "abshp":16
         },{
            "col":10,
            "row":1,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oAXE,
            "head":ITEM.CLOWN,
            "armor":ITEM.SAUCY,
            "charclass":"CQB",
            "abshp":32
         },{
            "col":8,
            "row":1,
            "weapon1":ITEM.oCLAW,
            "head":ITEM.CLOWN,
            "armor":ITEM.TRICKY,
            "charclass":"Heavy",
            "abshp":16
         },{
            "col":8,
            "row":3,
            "weapon1":ITEM.oAUG,
            "head":ITEM.TAC,
            "armor":ITEM.ATP,
            "charclass":"Heavy",
            "abshp":32
         }];
         enemy_chardata[166] = [{
            "col":9,
            "row":0,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":9,
            "row":1,
            "weapon1":ITEM.oSAWNOFF,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":9,
            "row":2,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":20
         },{
            "col":9,
            "row":3,
            "weapon1":ITEM.oDEAGLE,
            "head":ITEM.WHITE,
            "armor":ITEM.WHITE,
            "charclass":"NONE",
            "abshp":20
         },{
            "col":9,
            "row":4,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":9,
            "row":5,
            "weapon1":ITEM.oAUG,
            "head":ITEM.ATP,
            "armor":ITEM.ASSAULT,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":10,
            "row":0,
            "weapon1":ITEM.oSW500,
            "head":ITEM.SAUCY,
            "armor":ITEM.SAUCY,
            "charclass":"NONE",
            "abshp":20
         },{
            "col":10,
            "row":1,
            "weapon1":ITEM.oSW500,
            "head":ITEM.SAUCY,
            "armor":ITEM.SAUCY,
            "charclass":"NONE",
            "abshp":20
         },{
            "col":10,
            "row":2,
            "weapon1":ITEM.oHOOK,
            "head":ITEM.SANFORD,
            "armor":ITEM.SANFORD,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":10,
            "row":3,
            "weapon1":ITEM.oM60,
            "head":ITEM.DEIMOS,
            "armor":ITEM.DEIMOS,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":10,
            "row":4,
            "weapon1":ITEM.oKATANA,
            "head":ITEM.HANK,
            "armor":ITEM.HANK,
            "charclass":"CQB",
            "abshp":20
         },{
            "col":10,
            "row":5,
            "weapon1":ITEM.oKATANA,
            "head":ITEM.HANK,
            "armor":ITEM.HANK,
            "charclass":"CQB",
            "abshp":20
         }];
         bgm_volume = 0.5;
         sfx_volume = 0.8;
         easymode = false;
         keycard = 0;
         halo = false;
         pid = false;
         pid_energy = 0;
         default_gear_item = [0,-1,-1,-1,0,0,0,0,0,0,0];
         default_gear_head = [0,3,0,0,0,-1,-1,1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
         default_gear_armo = [0,3,0,0,0,-1,-1,1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1];
         default_gear_hand = [0,0,0,-1,-1,-1,-1,-1,-1,0,-1,1,-1,-1,1,-1,-1,-1,-1,-1,-1];
         setDefaultGearData();
         setDefaultCharData();
         isdark = [];
         isdark[48] = true;
         isdark[51] = true;
         isdark[52] = true;
         isdark[53] = true;
         isdark[50] = true;
         isdark[57] = true;
         isdark[58] = true;
         isdark[59] = true;
         isdark[65] = true;
         isdark[66] = true;
         isdark[68] = true;
         isdark[69] = true;
         isdark[70] = true;
         isdark[73] = true;
         isdark[79] = true;
         isdark[82] = true;
         isdark[83] = true;
         isdark[88] = true;
         isdark[89] = true;
         isdark[90] = true;
         isdark[91] = true;
         isdark[93] = true;
         isdark[96] = true;
         isdark[97] = true;
         isdark[109] = true;
         isdark[110] = true;
         isdark[111] = true;
         isdark[117] = true;
         isdark[123] = true;
         isdark[124] = true;
         isdark[125] = true;
         isdark[126] = true;
         isdark[129] = true;
         isdark[152] = true;
         isdark[159] = true;
         tipsenabled = true;
         bloodsplatteroff = true;
         idleanimsoff = false;
         nextentry = "fromtop";
         explored = [];
         exp_count = 0;
         totalRooms = 176;
         makeExploredArray();
         current_room = 1;
         prev_room = 0;
         noenemies = false;
         stop();
         enableMainMenu();
         cm = new ContextMenu();
         cm.hideBuiltInItems();
         this.contextMenu = cm;
      }

      public function goWest() : *
      {
         switchRoomNumber(0);
         nextentry = "fromright";
         ge.exitLeft();
         playSound("_SFX_footsteps");
      }

      public function hideMap(param1:*) : *
      {
         map.visible = false;
         playSound("_SFX_MapClose");
      }

      public function setDefaultCharData() : *
      {
         var n:* = undefined;
         try
         {
            n = 4;
            while(n >= 1)
            {
               player_chardata[n] = null;
               n--;
            }
         }
         catch(e:*)
         {
         }
         player_chardata = new Array();
         player_chardata = [{
            "col":1,
            "row":5,
            "weapon1":3,
            "weapon2":2,
            "head":4,
            "armor":3,
            "charclass":"CQB",
            "abshp":0
         },{
            "col":1,
            "row":2,
            "weapon1":10,
            "weapon2":2,
            "head":2,
            "armor":4,
            "charclass":"CQB",
            "abshp":0
         },{
            "col":0,
            "row":4,
            "weapon1":10,
            "weapon2":2,
            "head":1,
            "armor":2,
            "charclass":"Assault",
            "abshp":0
         },{
            "col":0,
            "row":1,
            "weapon1":10,
            "weapon2":2,
            "head":3,
            "armor":1,
            "charclass":"Heavy",
            "abshp":0
         }];
      }

      public function get supermedkit() : Boolean
      {
         if(gear_item[4] > false)
         {
            return true;
         }
         return false;
      }

      public function saveData(param1:SharedObject, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(getQualifiedClassName(this[param2]) == param3)
         {
            if(param2 == "player_chardata")
            {
               param1.data[param2] = new Array();
               for(_loc4_ in this[param2])
               {
                  param1.data[param2][_loc4_] = copyCharDataObject(this[param2][_loc4_]);
               }
            }
            else if(param2 == "lootdata")
            {
               param1.data[param2] = new Array();
               for(_loc4_ in this[param2])
               {
                  if(this[param2][_loc4_] != null)
                  {
                     param1.data[param2][_loc4_] = new Array();
                     for(_loc5_ in this[param2][_loc4_])
                     {
                        if(this[param2][_loc4_][_loc5_] != null)
                        {
                           param1.data[param2][_loc4_][_loc5_] = copyItemDataObject(this[param2][_loc4_][_loc5_]);
                        }
                     }
                  }
               }
            }
            else if(param3 == "Array")
            {
               param1.data[param2] = new Array();
               for(_loc4_ in this[param2])
               {
                  param1.data[param2][_loc4_] = this[param2][_loc4_];
               }
            }
            else
            {
               param1.data[param2] = this[param2];
            }
         }
         else
         {
            trace("SAVE DATA ERROR: TYPE MISMATCH >",getQualifiedClassName(this[param2]),"!=",param3);
         }
      }

      public function set smoke(param1:int) : void
      {
         gear_item[2] = param1;
      }

      public function showOptions() : *
      {
         options.showOptions();
      }

      public function showNav() : *
      {
         nav.visible = true;
      }

      public function get jhp() : Boolean
      {
         if(gear_item[ITEM.JHPAMMO] > 0)
         {
            return true;
         }
         return false;
      }

      public function updateMaps() : *
      {
         var _loc1_:* = undefined;
         map.marker.x = map["r" + current_room].x;
         map.marker.y = map["r" + current_room].y;
         minimap.marker.x = map["r" + current_room].x;
         minimap.marker.y = map["r" + current_room].y;
         minimap.x = 60 - minimap.marker.x;
         minimap.y = 305 + 110 - minimap.marker.y;
         _loc1_ = 1;
         while(_loc1_ <= 176)
         {
            map["r" + _loc1_].visible = explored[_loc1_];
            minimap["r" + _loc1_].visible = explored[_loc1_];
            _loc1_++;
         }
      }

      public function unlockElev(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(!ge.victory)
         {
            return false;
         }
         if(keycard >= lock.level)
         {
            if(lock.level == 1)
            {
               unlockMedal("Progression");
            }
            elevlock.visible = false;
            switch(lock.door)
            {
               case "up":
                  nav.up.visible = true;
                  break;
               case "down":
                  nav.down.visible = true;
            }
            _loc2_ = new SCREEN_AccessGranted();
            addChild(_loc2_);
            playSound("_SFX_lock_open");
            lockedrooms[current_room] = null;
            if(current_room == 132)
            {
               lockedrooms[158] = null;
            }
            else if(current_room == 158)
            {
               lockedrooms[132] = null;
            }
         }
         else
         {
            elevlock.blink.play();
            playSound("_SFX_lock_deny");
         }
      }

      public function init() : *
      {
         stage.quality = "HIGH";
         map = new MapMenu();
         equip_menu = new EquipMenu();
         options = new OptionsMenu();
         nav = new NavMenu();
         lootmenu = new LootMenu();
         savemenu = new SaveMenu();
         nav.visible = false;
         addChild(nav);
         map.visible = false;
         map.addEventListener(MouseEvent.CLICK,hideMap);
         minimap.marker.stop();
         minimap_button.addEventListener(MouseEvent.CLICK,showMap);
         addChild(map);
         equip_menu.visible = false;
         addChild(equip_menu);
         options.x = 320;
         options.y = 240;
         options.visible = false;
         addChild(options);
         backdrop.mouseEnabled = false;
         locker.buttonMode = true;
         locker.mouseEnabled = false;
         locker.addEventListener(MouseEvent.MOUSE_OUT,outLocker);
         locker.addEventListener(MouseEvent.MOUSE_OVER,overLocker);
         locker.addEventListener(MouseEvent.CLICK,clickedLocker);
         lootmenu.x = 320;
         lootmenu.y = 240;
         lootmenu.visible = false;
         addChild(lootmenu);
         elevlock.addEventListener(MouseEvent.CLICK,unlockElev);
         elevlock.buttonMode = true;
         elevlock.tf.mouseEnabled = false;
         doorlockleft.panel.addEventListener(MouseEvent.CLICK,unlockDoor);
         doorlockleft.panel.buttonMode = true;
         doorlockleft.panel.tf.mouseEnabled = false;
         doorlockright.panel.addEventListener(MouseEvent.CLICK,unlockDoor);
         doorlockright.panel.buttonMode = true;
         doorlockright.panel.tf.mouseEnabled = false;
         crackedleft.addEventListener(MouseEvent.CLICK,breakWall);
         crackedright.addEventListener(MouseEvent.CLICK,breakWall);
         savemenu.x = 320;
         savemenu.y = 240;
         savemenu.visible = false;
         savemenu.cancelbutton.addEventListener(MouseEvent.CLICK,hideSaveMenu);
         savemenu.loadbutton.addEventListener(MouseEvent.CLICK,loadGame);
         savemenu.savebutton.addEventListener(MouseEvent.CLICK,saveGame);
         addChild(savemenu);
      }

      public function unlockDoor(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(!ge.victory)
         {
            return false;
         }
         if(keycard >= lock.level)
         {
            if(lock.level == 1)
            {
               unlockMedal("Progression");
            }
            doorlockleft.panel.visible = false;
            doorlockright.panel.visible = false;
            switch(lock.door)
            {
               case "left":
                  nav.west.visible = true;
                  leftwall.visible = false;
                  break;
               case "right":
                  nav.east.visible = true;
                  rightwall.visible = false;
            }
            _loc2_ = new SCREEN_AccessGranted();
            addChild(_loc2_);
            playSound("_SFX_lock_open");
            lockedrooms[current_room].level = 0;
            if(current_room == 74)
            {
               lockedrooms[39].level = 0;
            }
            else if(current_room == 39)
            {
               lockedrooms[74].level = 0;
            }
         }
         else
         {
            doorlockleft.blink.play();
            doorlockright.blink.play();
            playSound("_SFX_lock_deny");
         }
      }

      public function set medkit(param1:int) : void
      {
         gear_item[1] = param1;
      }

      public function overLocker(param1:*) : *
      {
         Util.addGlowFilterToMC(locker);
      }

      public function saveGame(param1:* = null) : *
      {
         var _loc2_:SharedObject = null;
         _loc2_ = SharedObject.getLocal("madness_test_inv002");
         player_chardata[0].abshp = Math.max(1,ge.pchar1.hp);
         player_chardata[1].abshp = Math.max(1,ge.pchar2.hp);
         player_chardata[2].abshp = Math.max(1,ge.pchar3.hp);
         player_chardata[3].abshp = Math.max(1,ge.pchar4.hp);
         countExplored();
         saveData(_loc2_,"current_room","int");
         saveData(_loc2_,"player_chardata","Array");
         saveData(_loc2_,"gear_item","Array");
         saveData(_loc2_,"gear_head","Array");
         saveData(_loc2_,"gear_armo","Array");
         saveData(_loc2_,"gear_hand","Array");
         saveData(_loc2_,"lootdata","Array");
         saveData(_loc2_,"lockedrooms","Array");
         saveData(_loc2_,"explored","Array");
         saveData(_loc2_,"exp_count","int");
         saveData(_loc2_,"keycard","int");
         saveData(_loc2_,"halo","Boolean");
         saveData(_loc2_,"pid","Boolean");
         saveData(_loc2_,"pid_energy","int");
         trace("SAVED GAME",_loc2_.size,"BYTES");
         savemenu.updateChars();
         _loc2_.flush();
      }

      public function setDefaultLootData() : *
      {
         lootdata = [];
         lootdata[2] = [{
            "type":"hand",
            "id":ITEM.GLOCK,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":4
         }];
         lootdata[5] = [{
            "type":"head",
            "id":ITEM.BANDANA,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.ASSAULTHELM,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":2
         }];
         lootdata[7] = [{
            "type":"armor",
            "id":ITEM.DEIMOSJACKET,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.BREN,
            "qty":1
         }];
         lootdata[8] = [{
            "type":"head",
            "id":ITEM.SANFORDHEAD,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.DEIMOSHEAD,
            "qty":1
         }];
         lootdata[14] = [{
            "type":"hand",
            "id":ITEM.BERETTA,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.SLEEVELESS,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.INGRAM,
            "qty":1
         }];
         lootdata[15] = [{
            "type":"head",
            "id":ITEM.LEETSHADES,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.LEETSUIT,
            "qty":1
         }];
         lootdata[20] = [{
            "type":"hand",
            "id":ITEM.BERETTA,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.JACKET,
            "qty":1
         }];
         lootdata[22] = [{
            "type":"head",
            "id":ITEM.BLOODYHEAD,
            "qty":2
         },{
            "type":"armor",
            "id":ITEM.BLOODYBODY,
            "qty":2
         },{
            "type":"item",
            "id":ITEM.KEY1,
            "qty":1
         }];
         lootdata[23] = [{
            "type":"armor",
            "id":ITEM.SANFORDCAMO,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.HOOK,
            "qty":1
         }];
         lootdata[28] = [{
            "type":"hand",
            "id":ITEM.SAWNOFF,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.AXE,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":1
         }];
         lootdata[33] = [{
            "type":"hand",
            "id":ITEM.INGRAM,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.ASSAULTARMOR,
            "qty":1
         }];
         lootdata[38] = [{
            "type":"hand",
            "id":ITEM.DEAGLE,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.KNIFEBELT,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":3
         }];
         lootdata[41] = [{
            "type":"head",
            "id":ITEM.BANDAGE,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.BERETTA,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":1
         }];
         lootdata[47] = [{
            "type":"hand",
            "id":ITEM.MACHETE,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.MP5,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.BANDAGE,
            "qty":1
         }];
         lootdata[50] = [{
            "type":"hand",
            "id":ITEM.AUTOSHOTGUN,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         }];
         lootdata[53] = [{
            "type":"hand",
            "id":ITEM.MOSSBERG,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":2
         }];
         lootdata[61] = [{
            "type":"hand",
            "id":ITEM.SAWNOFF,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.AUG,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":2
         }];
         lootdata[64] = [{
            "type":"hand",
            "id":ITEM.M60,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SCANNER,
            "qty":1
         }];
         lootdata[66] = [{
            "type":"head",
            "id":ITEM.NVG,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.CHESTPLATE,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":2
         }];
         lootdata[69] = [{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.AXE,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.COMMASK,
            "qty":1
         }];
         lootdata[70] = [{
            "type":"hand",
            "id":ITEM.JESUSSWORD,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.SW500,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.KEY2,
            "qty":1
         }];
         lootdata[81] = [{
            "type":"armor",
            "id":ITEM.CAMOAMMO,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":2
         },{
            "type":"item",
            "id":ITEM.JHPAMMO,
            "qty":1
         }];
         lootdata[87] = [{
            "type":"head",
            "id":ITEM.TRICKY,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":2
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":1
         }];
         lootdata[92] = [{
            "type":"head",
            "id":ITEM.GLOWINGSHADES,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.WHITESUIT,
            "qty":1
         }];
         lootdata[94] = [{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":2
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":1
         }];
         lootdata[97] = [{
            "type":"hand",
            "id":ITEM.MP5,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":2
         },{
            "type":"item",
            "id":ITEM.FLASH,
            "qty":1
         }];
         lootdata[100] = [{
            "type":"hand",
            "id":ITEM.MACHETE,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.DEAGLE,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.MOSSBERG,
            "qty":1
         }];
         lootdata[105] = [{
            "type":"hand",
            "id":ITEM.TRENCHKNIFE,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":2
         }];
         lootdata[110] = [{
            "type":"armor",
            "id":ITEM.DARKRAGS,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.AUG,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":4
         }];
         lootdata[107] = [{
            "type":"item",
            "id":ITEM.KEY3,
            "qty":1
         }];
         lootdata[114] = [{
            "type":"item",
            "id":ITEM.SUPERMEDKIT,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":1
         }];
         lootdata[119] = [{
            "type":"armor",
            "id":ITEM.RAGS,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.ZOMBIE,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":2
         }];
         lootdata[122] = [{
            "type":"armor",
            "id":ITEM.ATPHELM,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.ATPSUIT,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":1
         }];
         lootdata[123] = [{
            "type":"head",
            "id":ITEM.CQB,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.ASSAULT,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.HEAVY,
            "qty":1
         }];
         lootdata[126] = [{
            "type":"armor",
            "id":ITEM.TAC,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.TAC,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         }];
         lootdata[129] = [{
            "type":"head",
            "id":ITEM.HANK,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.HANK,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         }];
         lootdata[134] = [{
            "type":"head",
            "id":ITEM.CLOWN,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":5
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":2
         }];
         lootdata[154] = [{
            "type":"hand",
            "id":ITEM.KATANA,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":2
         }];
         lootdata[144] = [{
            "type":"armor",
            "id":ITEM.CQB,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.ASSAULT,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.HEAVY,
            "qty":1
         }];
         lootdata[147] = [{
            "type":"armor",
            "id":ITEM.BLOODYRAGS,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.SMOKE,
            "qty":3
         },{
            "type":"item",
            "id":ITEM.FLASHBANG,
            "qty":2
         }];
         lootdata[149] = [{
            "type":"hand",
            "id":ITEM.WARNINGSIGN,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.KEY4,
            "qty":1
         },{
            "type":"hand",
            "id":ITEM.M60,
            "qty":1
         }];
         lootdata[146] = [{
            "type":"hand",
            "id":ITEM.BREN,
            "qty":1
         },{
            "type":"head",
            "id":ITEM.JESUS,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.JESUS,
            "qty":1
         }];
         lootdata[172] = [{
            "type":"head",
            "id":ITEM.SAUCY,
            "qty":1
         },{
            "type":"armor",
            "id":ITEM.SAUCY,
            "qty":1
         },{
            "type":"item",
            "id":ITEM.MEDKIT,
            "qty":12
         }];
         lootdata[166] = [{
            "type":"item",
            "id":ITEM.DNA,
            "qty":1
         }];
      }

      public function showMap(param1:*) : *
      {
         updateMaps();
         map.visible = true;
         playSound("_SFX_MapOpen");
      }

      public function goEast() : *
      {
         switchRoomNumber(1);
         nextentry = "fromleft";
         ge.exitRight();
         playSound("_SFX_footsteps");
      }

      public function startGame2() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = new SCREEN_Opening2();
         addChild(_loc1_);
         _loc1_.x = 320;
         _loc1_.y = 240;
      }

      public function stopMusic() : *
      {
         try
         {
            bgm_channel.stop();
            bgm = null;
         }
         catch(e:*)
         {
            trace("stopMusic(): CANNOT STOP. NO MUSIC PLAYING");
         }
      }

      public function playMusic() : *
      {
         if(ge == null)
         {
            switchMusic("_BGM_Opium");
         }
         else if(bgm_volume <= 0.1 || current_room == 48 || current_room == 133 || current_room == 166 && ge.victory)
         {
            stopMusic();
         }
         else if(current_room == 166)
         {
            switchMusic("_BGM_Scattered");
         }
         else if(current_room >= 160)
         {
            switchMusic("_BGM_Opium");
         }
         else if(current_room == 71 && !halo)
         {
            switchMusic("_BGM_Scattered");
         }
         else if(current_room == 150 && !pid)
         {
            switchMusic("_BGM_Scattered");
         }
         else if(current_room >= 51 && current_room <= 74)
         {
            switchMusic("_BGM_LookOut");
         }
         else if(current_room >= 107 && current_room <= 129)
         {
            switchMusic("_BGM_Industrial");
         }
         else if(current_room >= 133 && current_room <= 143)
         {
            switchMusic("_BGM_Ouch");
         }
         else if(current_room >= 155 && current_room <= 157)
         {
            switchMusic("_BGM_Ouch");
         }
         else
         {
            switchMusic("_BGM_VeryScary");
         }
      }

      public function makeExploredArray() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= 176)
         {
            explored[_loc1_] = false;
            _loc1_++;
         }
      }

      public function enableMainMenu() : *
      {
         var scr:* = undefined;
         try
         {
            if(ge != null)
            {
               ge.dispose();
               removeChild(ge);
            }
         }
         catch(e:*)
         {
         }
         if(mainmenu == null)
         {
            createMainMenu();
         }
         scr = new SCREEN_Reveal();
         addChild(scr);
         scr.x = 320;
         scr.y = 240;
         setSFXVolume(sfx_volume);
         mainmenu.visible = true;
         mainmenu.enableButtons();
         playMusic();
      }

      public function loadFirstRoom() : *
      {
         if(ge == null)
         {
            init();
         }
         nextRoom(false);
      }

      public function breakWall(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = param1.currentTarget;
         if(_loc2_.currentFrame % 2 == 1)
         {
            _loc2_.play();
         }
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.visible = false;
            lockedrooms[current_room].level = 0;
            if(_loc2_ == crackedright)
            {
               nav.east.visible = true;
            }
            else
            {
               nav.west.visible = true;
            }
            playSound("_SFX_hitwall2");
            unlockMedal("Renovation");
         }
         else
         {
            playSound("_SFX_hitwall");
         }
      }

      public function removeMainMenu() : *
      {
         removeChild(mainmenu);
         mainmenu = null;
      }

      public function switchMusic(param1:*) : *
      {
         if(getQualifiedClassName(bgm) != param1)
         {
            trace("switchMusic():",param1);
            stopMusic();
            bgm = null;
            bgm = new (getDefinitionByName(param1))();
            bgm_channel = bgm.play(0,1000);
            setBGMVolume(bgm_volume);
         }
      }

      public function get smoke() : int
      {
         return gear_item[2];
      }

      public function startGame() : *
      {
         var _loc1_:* = undefined;
         keycard = 0;
         pid = false;
         halo = false;
         easymode = false;
         explored = [];
         exp_count = 0;
         makeExploredArray();
         current_room = 1;
         prev_room = 0;
         setDefaultGearData();
         setDefaultCharData();
         setDefaultLootData();
         setDefaultLockData();
         _loc1_ = new SCREEN_Opening();
         addChild(_loc1_);
         _loc1_.x = 320;
         _loc1_.y = 240;
      }

      public function getItem(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc2_ = lootdata[current_room][param1];
         if(this["gear_" + _loc2_.type.substring(0,4)][_loc2_.id] == -1)
         {
            this["gear_" + _loc2_.type.substring(0,4)][_loc2_.id] = 0;
         }
         this["gear_" + _loc2_.type.substring(0,4)][_loc2_.id] = this["gear_" + _loc2_.type.substring(0,4)][_loc2_.id] + _loc2_.qty;
         lootdata[current_room][param1] = null;
         if(_loc2_.type == "item")
         {
            if(_loc2_.id >= ITEM.KEY1 && _loc2_.id <= ITEM.KEY4)
            {
               trace("KEYCARD!!",_loc2_.id - 5);
               keycard = Math.max(keycard,_loc2_.id - 5);
               if(keycard == 3 && current_room == 107)
               {
                  closeLootMenu();
                  ge.key3RoomBattle();
               }
            }
            else if(_loc2_.id == ITEM.SUPERMEDKIT)
            {
               _loc3_ = new SCREEN_GetSupermedkit();
               addChild(_loc3_);
            }
            else if(_loc2_.id == ITEM.JHPAMMO)
            {
               _loc3_ = new SCREEN_GetJHPAmmo();
               addChild(_loc3_);
            }
            else if(_loc2_.id == ITEM.SCANNER)
            {
               _loc3_ = new SCREEN_GetScanner();
               addChild(_loc3_);
            }
            else if(current_room == 166 && _loc2_.id == ITEM.DNA)
            {
               closeLootMenu();
               ge.setupFinalBattle();
            }
            ge.updateItemUI();
         }
         playSound("_SFX_grab");
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            if(lootdata[current_room][_loc4_] != null && lootdata[current_room][_loc4_] is Object)
            {
               return false;
            }
            _loc4_++;
         }
         lootdata[current_room] = [];
      }

      public function get medkit() : int
      {
         return gear_item[1];
      }

      public function exitToMain() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = new SCREEN_ExitToMain();
         addChild(_loc1_);
         _loc1_.x = 320;
         _loc1_.y = 240;
      }

      public function loadLastRoom() : *
      {
         var _loc1_:* = undefined;
         trace("LOAD LAST ROOM");
         if(lrd_current_room == 166)
         {
            current_room = 165;
         }
         else
         {
            current_room = lrd_current_room;
         }
         gear_item = [];
         for(_loc1_ in lrd_gear_item)
         {
            gear_item[_loc1_] = lrd_gear_item[_loc1_];
         }
         trace("ITEMS",gear_item,"vs",lrd_gear_item);
         explored = lrd_explored;
         pid_energy = lrd_pid_energy;
         noenemies = true;
         nextentry = "fromtop";
         nextRoom(false);
      }

      public function updateNav(param1:*, param2:*, param3:*, param4:*) : *
      {
         var _loc5_:* = undefined;
         nav.west.visible = param1;
         door_left.visible = param1;
         leftwall.visible = !param1;
         nav.east.visible = param2;
         door_right.visible = param2;
         rightwall.visible = !param2;
         nav.up.visible = param3;
         nav.down.visible = param4;
         elevator.visible = Boolean(param3) || Boolean(param4);
         _loc5_ = lockedrooms[current_room];
         if(_loc5_ is Object)
         {
            lock = _loc5_;
            elevlock.visible = lock.type == "elev";
            if(elevlock.visible)
            {
               elevlock.tf.text = lock.level;
               nav.up.visible = false;
               nav.down.visible = false;
            }
            doorlockright.visible = lock.type == "door" && lock.door == "right";
            if(doorlockright.visible)
            {
               if(lock.level > 0)
               {
                  doorlockright.panel.tf.text = lock.level;
                  doorlockright.panel.visible = true;
                  nav.east.visible = false;
                  rightwall.visible = true;
               }
               else
               {
                  doorlockright.panel.visible = false;
               }
            }
            doorlockleft.visible = lock.type == "door" && lock.door == "left";
            if(doorlockleft.visible)
            {
               if(lock.level > 0)
               {
                  doorlockleft.panel.tf.text = lock.level;
                  doorlockleft.panel.visible = true;
                  nav.west.visible = false;
                  leftwall.visible = true;
               }
               else
               {
                  doorlockleft.panel.visible = false;
               }
            }
            crackedleft.visible = lock.type == "crack" && lock.door == "left";
            if(crackedleft.visible)
            {
               if(lock.level > 0)
               {
                  crackedleft.gotoAndStop(1);
                  nav.west.visible = false;
               }
               else
               {
                  crackedleft.visible = false;
               }
            }
            crackedright.visible = lock.type == "crack" && lock.door == "right";
            if(crackedright.visible)
            {
               if(lock.level > 0)
               {
                  crackedright.gotoAndStop(1);
                  nav.east.visible = false;
               }
               else
               {
                  crackedright.visible = false;
               }
            }
         }
         else
         {
            elevlock.visible = false;
            doorlockleft.visible = false;
            doorlockright.visible = false;
            crackedleft.visible = false;
            crackedright.visible = false;
         }
      }

      public function get tac() : Boolean
      {
         var _loc1_:* = undefined;
         for(_loc1_ in player_chardata)
         {
            if(player_chardata[_loc1_].head == ITEM.TAC || player_chardata[_loc1_].head == ITEM.SAUCY)
            {
               return true;
            }
         }
         return false;
      }

      public function get nvg() : Boolean
      {
         var _loc1_:* = undefined;
         for(_loc1_ in player_chardata)
         {
            if(player_chardata[_loc1_].head == ITEM.NVG)
            {
               return true;
            }
         }
         return false;
      }

      internal function __setProp___id0__preloader_ngloader_1() : *
      {
         try
         {
            __id0_["componentInspectorSetting"] = true;
         }
         catch(e:Error)
         {
         }
         __id0_.debugMode = true;
         __id0_.encryptionKey = "yp8IjJKjmVgTx4w81VqECVbZxkYlpmmn";
         __id0_.movieId = "15021:NbXDNKZ7";
         __id0_.movieVersion = "";
         __id0_.showConnectingPopup = true;
         __id0_.useErrorPopup = true;
         __id0_.useMedalPopup = false;
         try
         {
            __id0_["componentInspectorSetting"] = false;
         }
         catch(e:Error)
         {
         }
      }

      public function goUp() : *
      {
         switchRoomNumber(2);
         nextentry = "fromtop";
         ge.exitUp();
         if(current_room >= 160)
         {
            playSound("_SFX_warp");
         }
         else
         {
            playSound("_SFX_elevatordoor");
         }
      }

      public function loadData(param1:SharedObject, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(param1.data[param2] != null)
         {
            if(getQualifiedClassName(param1.data[param2]) == param3)
            {
               if(param2 == "player_chardata")
               {
                  this[param2] = new Array();
                  for(_loc4_ in param1.data[param2])
                  {
                     this[param2][_loc4_] = copyCharDataObject(param1.data[param2][_loc4_]);
                  }
               }
               else if(param2 == "lootdata")
               {
                  this[param2] = new Array();
                  for(_loc4_ in param1.data[param2])
                  {
                     if(param1.data[param2][_loc4_] != null)
                     {
                        this[param2][_loc4_] = new Array();
                        for(_loc5_ in param1.data[param2][_loc4_])
                        {
                           if(param1.data[param2][_loc4_][_loc5_] != null)
                           {
                              this[param2][_loc4_][_loc5_] = copyItemDataObject(param1.data[param2][_loc4_][_loc5_]);
                           }
                        }
                     }
                  }
               }
               else if(param3 == "Array")
               {
                  this[param2] = new Array();
                  for(_loc4_ in param1.data[param2])
                  {
                     this[param2][_loc4_] = param1.data[param2][_loc4_];
                  }
               }
               else
               {
                  this[param2] = param1.data[param2];
               }
            }
            else
            {
               trace("LOAD DATA ERROR: TYPE MISMATCH >",getQualifiedClassName(this[param2]),"!=",param3);
            }
         }
      }

      public function goDown() : *
      {
         switchRoomNumber(3);
         nextentry = "fromtop";
         trace("goDown",current_room);
         if(prev_room == 175)
         {
            nextentry = "fromleft";
         }
         ge.exitUp();
         if(current_room >= 160)
         {
            playSound("_SFX_warp");
         }
         else
         {
            playSound("_SFX_elevatordoor");
         }
      }

      public function setSFXVolume(param1:Number) : void
      {
         sfx_volume = param1;
         SoundMixer.soundTransform = new SoundTransform(sfx_volume,0);
      }

      public function setBGMVolume(param1:Number) : void
      {
         var trans:SoundTransform = null;
         var volume:Number = param1;
         try
         {
            bgm_volume = volume;
            trans = bgm_channel.soundTransform;
            trans.volume = bgm_volume;
            bgm_channel.soundTransform = trans;
            if(bgm_volume <= 0.1)
            {
               stopMusic();
            }
            else if(bgm == null)
            {
               playMusic();
            }
         }
         catch(e:*)
         {
            trace("setBGMVolume(): CANNOT ADJUST. NO MUSIC PLAYING");
         }
      }

      public function copyItemDataObject(param1:*) : *
      {
         var _loc2_:* = undefined;
         return {
            "type":param1.type,
            "id":param1.id,
            "qty":param1.qty
         };
      }

      public function createMainMenu() : *
      {
         backdrop.gotoAndStop(1);
         mainmenu = new MainMenu();
         addChild(mainmenu);
      }

      public function hideSaveMenu(param1:* = null) : *
      {
         nav.visible = true;
         savemenu.visible = false;
         ge.paused = false;
         playSound("_SFX_Close");
      }

      public function checkCollection() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= 20)
         {
            if(gear_hand[_loc1_] < 0)
            {
               return false;
            }
            if(gear_armo[_loc1_] < 0)
            {
               return false;
            }
            if(gear_head[_loc1_] < 0)
            {
               return false;
            }
            _loc1_++;
         }
         unlockMedal("Collection");
      }

      public function itemBugFix() : *
      {
         var _loc1_:* = undefined;
         if(ge == null)
         {
            return false;
         }
         _loc1_ = 1;
         while(_loc1_ <= 20)
         {
            if(gear_hand[_loc1_] == 0 && countEquips(_loc1_ + 1) == 0)
            {
               gear_hand[_loc1_] = 1;
            }
            _loc1_++;
         }
      }

      public function get advanced_tac() : Boolean
      {
         if(gear_item[ITEM.SCANNER] > 0)
         {
            return true;
         }
         return false;
      }

      public function loadGame(param1:* = null) : *
      {
         var _loc2_:SharedObject = null;
         _loc2_ = SharedObject.getLocal("madness_test_inv002");
         loadData(_loc2_,"current_room","int");
         loadData(_loc2_,"player_chardata","Array");
         loadData(_loc2_,"gear_item","Array");
         loadData(_loc2_,"gear_head","Array");
         loadData(_loc2_,"gear_armo","Array");
         loadData(_loc2_,"gear_hand","Array");
         loadData(_loc2_,"lootdata","Array");
         loadData(_loc2_,"lockedrooms","Array");
         loadData(_loc2_,"explored","Array");
         loadData(_loc2_,"exp_count","int");
         loadData(_loc2_,"keycard","int");
         loadData(_loc2_,"halo","Boolean");
         loadData(_loc2_,"pid","Boolean");
         loadData(_loc2_,"pid_energy","int");
         nextentry = "fromtop";
         prev_room = current_room;
         noenemies = true;
         trace("LOADED GAME",_loc2_.size,"BYTES");
         if(ge == null)
         {
            init();
            nextRoom(false);
         }
         else
         {
            nextRoom(false);
            savemenu.updateChars();
            hideSaveMenu();
         }
      }
   }
}
