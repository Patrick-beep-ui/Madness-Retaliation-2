package Game_fla
{
   import adobe.utils.*;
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

   [Embed(source="/_assets/assets.swf", symbol="symbol618")]
   public dynamic class Char_Body_129 extends MovieClip
   {

      public var tf_ow:MovieClip;

      public var armor:MovieClip;

      public var hand1:MovieClip;

      public var hand2:MovieClip;

      public var head:MovieClip;

      public var tf_lol:MovieClip;

      public function Char_Body_129()
      {
         super();
         addFrameScript(59,frame60,60,frame61,94,frame95,95,frame96,109,frame110,111,frame112,113,frame114,115,frame116,117,frame118,119,frame120,124,frame125,125,frame126,131,frame132,135,frame136,139,frame140,144,frame145,145,frame146,156,frame157,161,frame162,174,frame175,175,frame176,185,frame186,193,frame194,203,frame204,204,frame205,219,frame220,230,frame231,234,frame235,238,frame239,269,frame270,270,frame271,281,frame282,285,frame286,289,frame290,314,frame315,315,frame316,329,frame330,331,frame332,335,frame336,339,frame340,364,frame365,365,frame366,383,frame384,386,frame387,390,frame391,394,frame395,419,frame420,420,frame421,445,frame446,449,frame450,463,frame464,464,frame465,504,frame505,505,frame506,564,frame565,565,frame566,574,frame575,602,frame603,603,frame604,636,frame637,637,frame638,684,frame685,685,frame686,694,frame695,724,frame725,754,frame755,819,frame820,820,frame821,874,frame875,875,frame876,948,frame949,949,frame950,964,frame965,988,frame989,994,frame995,1018,frame1019,1041
         ,frame1042,1042,frame1043,1058,frame1059,1059,frame1060,1079,frame1080,1080,frame1081);
      }

      internal function frame949() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame391() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame157() : *
      {
         hand1.flash.gotoAndPlay(4);
      }

      internal function frame950() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame395() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame1060() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame162() : *
      {
         try
         {
            hand1.pump.gotoAndPlay(2);
         }
         catch(e:*)
         {
         }
      }

      internal function frame286() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame282() : *
      {
         if(Char(parent).weapon1 != 1)
         {
            hand2.gotoAndStop(3);
         }
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame965() : *
      {
         tf_lol.scaleX = parent.scaleX;
      }

      internal function frame603() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame604() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame725() : *
      {
         if(Char(parent).head != ITEM.ZOMBIE)
         {
            gotoAndPlay(1);
            Char(parent).animating = false;
            Char(parent).feet.visible = true;
         }
      }

      internal function frame290() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame176() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame1080() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame1081() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame175() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame186() : *
      {
         if(Char(parent).weapon1 == 9)
         {
            hand1.visible = false;
         }
      }

      internal function frame505() : *
      {
         gotoAndPlay("dancing");
      }

      internal function frame506() : *
      {
         gotoAndPlay("dancing");
      }

      internal function frame989() : *
      {
         gotoAndPlay("drop");
      }

      internal function frame194() : *
      {
         if(Char(parent).weapon1 == 9)
         {
            hand1.visible = true;
         }
      }

      internal function frame755() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame995() : *
      {
         tf_ow.scaleX = parent.scaleX;
      }

      internal function frame875() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame876() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame637() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame638() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame420() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame421() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame60() : *
      {
         if(hand2.currentFrame == 3)
         {
            hand2.gotoAndStop(1);
         }
         gotoAndPlay(1);
      }

      internal function frame61() : *
      {
         gotoAndPlay(59);
      }

      internal function frame316() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame315() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame685() : *
      {
         try
         {
            parent["feet"].visible = true;
         }
         catch(e:*)
         {
         }
         gotoAndPlay("dizzy");
      }

      internal function frame204() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame205() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame565() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame566() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame446() : *
      {
         hand1.visible = true;
      }

      internal function frame686() : *
      {
         gotoAndPlay("dizzy");
      }

      internal function frame450() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame330() : *
      {
         if(Char(parent).weapon1 != 1)
         {
            hand2.gotoAndStop(3);
         }
      }

      internal function frame332() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame95() : *
      {
         gotoAndPlay(65);
      }

      internal function frame695() : *
      {
         Char(parent).feet.visible = false;
      }

      internal function frame336() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame575() : *
      {
         Char(parent).animating = true;
         Char(parent).feet.visible = false;
      }

      internal function frame340() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame220() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame464() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
      }

      internal function frame465() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
      }

      internal function frame96() : *
      {
         gotoAndStop(65);
      }

      internal function frame1019() : *
      {
         gotoAndPlay("drop");
      }

      internal function frame110() : *
      {
         hand1.flash.play();
      }

      internal function frame112() : *
      {
         hand1.flash.play();
      }

      internal function frame114() : *
      {
         hand1.flash.play();
      }

      internal function frame116() : *
      {
         hand1.flash.play();
      }

      internal function frame231() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame118() : *
      {
         hand1.flash.play();
      }

      internal function frame235() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame239() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame366() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame125() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame126() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame120() : *
      {
         hand1.flash.play();
      }

      internal function frame365() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame132() : *
      {
         hand1.flash.play();
      }

      internal function frame1042() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame136() : *
      {
         hand1.flash.play();
      }

      internal function frame1043() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame384() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame145() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame146() : *
      {
         gotoAndPlay("aiming");
         Char(parent).animating = false;
      }

      internal function frame140() : *
      {
         hand1.flash.play();
      }

      internal function frame820() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame1059() : *
      {
         gotoAndPlay(1);
         Char(parent).animating = false;
         Char(parent).feet.visible = true;
      }

      internal function frame821() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame387() : *
      {
         try
         {
            GameEngine(parent.parent.parent).createFloorBlood(parent);
         }
         catch(e:*)
         {
         }
      }

      internal function frame270() : *
      {
         stop();
         parent.visible = false;
      }

      internal function frame271() : *
      {
         stop();
         parent.visible = false;
      }
   }
}
