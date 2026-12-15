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

   [Embed(source="/_assets/assets.swf", symbol="symbol1235")]
   public dynamic class SCREEN_Ending extends MovieClip
   {

      public var testfx:*;

      public var b0:MovieClip;

      public var b2:MovieClip;

      public var b1:MovieClip;

      public var b3:MovieClip;

      public var w1:MovieClip;

      public var w2:MovieClip;

      public var h1:MovieClip;

      public var h2:MovieClip;

      public var h0:MovieClip;

      public var h3:MovieClip;

      public function SCREEN_Ending()
      {
         super();
         addFrameScript(59,frame60,153,frame154,196,frame197);
      }

      internal function frame154() : *
      {
         h0.gotoAndStop(parent["player_chardata"][0].head);
         h1.gotoAndStop(parent["player_chardata"][1].head);
         h2.gotoAndStop(parent["player_chardata"][2].head);
         h3.gotoAndStop(parent["player_chardata"][3].head);
         b0.gotoAndStop(parent["player_chardata"][0].armor);
         b1.gotoAndStop(parent["player_chardata"][1].armor);
         b2.gotoAndStop(parent["player_chardata"][2].armor);
         b3.gotoAndStop(parent["player_chardata"][3].armor);
         w1.gotoAndStop(parent["player_chardata"][1].weapon1);
         w2.gotoAndStop(parent["player_chardata"][2].weapon2);
      }

      internal function frame197() : *
      {
         stop();
         try
         {
            parent["unlockMedal"]("Completion");
         }
         catch(e:*)
         {
         }
         testfx = new SCREEN_Ending1();
         parent.addChild(testfx);
         testfx.x = 320;
         testfx.y = 240;
         MovieClip(parent).removeChild(this);
      }

      internal function frame60() : *
      {
         parent["stopMusic"]();
      }
   }
}
