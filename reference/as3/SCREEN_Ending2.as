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

   [Embed(source="/_assets/assets.swf", symbol="symbol1136")]
   public dynamic class SCREEN_Ending2 extends MovieClip
   {

      public var testfx:*;

      public var c0:MovieClip;

      public var c1:MovieClip;

      public var c3:MovieClip;

      public var c2:MovieClip;

      public function SCREEN_Ending2()
      {
         super();
         addFrameScript(73,frame74,148,frame149);
      }

      internal function frame74() : *
      {
         c0.body.head.gotoAndStop(parent["player_chardata"][0].head);
         c0.body.armor.gotoAndStop(parent["player_chardata"][0].armor);
         c0.body.hand1.gotoAndStop(parent["player_chardata"][0].weapon1);
         c1.body.head.gotoAndStop(parent["player_chardata"][1].head);
         c1.body.armor.gotoAndStop(parent["player_chardata"][1].armor);
         c1.body.hand1.gotoAndStop(parent["player_chardata"][1].weapon1);
         c2.body.head.gotoAndStop(parent["player_chardata"][2].head);
         c2.body.armor.gotoAndStop(parent["player_chardata"][2].armor);
         c2.body.hand1.gotoAndStop(parent["player_chardata"][2].weapon1);
         c3.body.head.gotoAndStop(parent["player_chardata"][3].head);
         c3.body.armor.gotoAndStop(parent["player_chardata"][3].armor);
         c3.body.hand1.gotoAndStop(parent["player_chardata"][3].weapon1);
      }

      internal function frame149() : *
      {
         stop();
         testfx = new SCREEN_Ending3();
         parent.addChild(testfx);
         testfx.x = 320;
         testfx.y = 240;
         MovieClip(parent).removeChild(this);
      }
   }
}
