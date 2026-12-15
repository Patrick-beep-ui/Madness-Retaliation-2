package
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

   [Embed(source="/_assets/assets.swf", symbol="symbol932")]
   public dynamic class SCREEN_Ending1 extends MovieClip
   {

      public var c0:Char;

      public var c1:Char;

      public var c3:Char;

      public var c2:Char;

      public var e1:Char;

      public var fx:*;

      public var flash:MovieClip;

      public function SCREEN_Ending1()
      {
         super();
         addFrameScript(0,frame1,51,frame52,59,frame60,60,frame61,71,frame72,79,frame80,89,frame90,91,frame92,99,frame100,111,frame112,119,frame120,124,frame125,129,frame130,131,frame132,139,frame140,144,frame145,151,frame152,159,frame160,171,frame172,179,frame180,201,frame202);
      }

      internal function frame152() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame72() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame160() : *
      {
         e1.body.gotoAndPlay("death_burst");
         c2.body.gotoAndPlay("shooting_burst");
      }

      internal function frame80() : *
      {
         c2.body.gotoAndPlay("shooting_burst");
      }

      internal function frame172() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame90() : *
      {
         c1.body.gotoAndPlay("aiming");
         c1.feet.play();
      }

      internal function frame1() : *
      {
         try
         {
            parent["checkCollection"]();
         }
         catch(e:*)
         {
         }
         c2.head = parent["player_chardata"][2].head;
         c2.armor = parent["player_chardata"][2].armor;
         c2.weapon1 = Math.max(parent["player_chardata"][2].weapon1,ITEM.oINGRAM);
         trace(parent["player_chardata"]);
         c0.head = parent["player_chardata"][0].head;
         c0.armor = parent["player_chardata"][0].armor;
         c0.weapon1 = Math.max(parent["player_chardata"][0].weapon1,ITEM.oDEAGLE);
         c1.head = parent["player_chardata"][1].head;
         c1.armor = parent["player_chardata"][1].armor;
         c1.weapon1 = Math.max(parent["player_chardata"][1].weapon1,ITEM.oDEAGLE);
         c3.head = parent["player_chardata"][3].head;
         c3.armor = parent["player_chardata"][3].armor;
         c3.weapon1 = Math.max(parent["player_chardata"][3].weapon1,ITEM.oINGRAM);
      }

      internal function frame100() : *
      {
         e1.head = ITEM.ATP;
         e1.armor = ITEM.ATP;
         e1.weapon1 = ITEM.oAUG;
         c2.body.gotoAndPlay("shooting_burst");
         c0.body.gotoAndPlay("shooting_triple");
      }

      internal function frame92() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame202() : *
      {
         stop();
         fx = new SCREEN_Ending2();
         fx.x = 320;
         fx.y = 240;
         parent.addChild(fx);
         MovieClip(parent).removeChild(this);
      }

      internal function frame180() : *
      {
         c2.body.gotoAndPlay("shooting_burst");
      }

      internal function frame112() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame125() : *
      {
         e1.body.gotoAndPlay("shooting_burst");
         e1.feet.stop();
      }

      internal function frame120() : *
      {
         c2.body.gotoAndPlay("shooting_burst");
      }

      internal function frame130() : *
      {
         c1.body.gotoAndPlay("shooting_triple");
      }

      internal function frame132() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame52() : *
      {
         c3.body.gotoAndPlay("shooting_burst");
      }

      internal function frame145() : *
      {
         e1.body.gotoAndPlay("shooting_burst");
         c1.body.gotoAndPlay("standing");
      }

      internal function frame61() : *
      {
         c1.body.gotoAndPlay("shooting_triple");
         c1.feet.stop();
      }

      internal function frame60() : *
      {
         c2.body.gotoAndPlay("shooting_burst");
      }

      internal function frame140() : *
      {
         c2.body.gotoAndPlay("shooting_burst");
      }
   }
}
