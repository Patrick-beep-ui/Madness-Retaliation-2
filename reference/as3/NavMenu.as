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

   [Embed(source="/_assets/assets.swf", symbol="symbol317")]
   public dynamic class NavMenu extends MovieClip
   {

      public var engine:GameEngine;

      public var down:SimpleButton;

      public var west:SimpleButton;

      public var up:SimpleButton;

      public var cover:MovieClip;

      public var east:SimpleButton;

      public function NavMenu()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function buttonFunc(param1:*) : *
      {
         var e:* = param1;
         try
         {
            switch(e.currentTarget)
            {
               case east:
                  root["goEast"]();
                  break;
               case west:
                  root["goWest"]();
                  break;
               case down:
                  root["goDown"]();
                  break;
               case up:
                  root["goUp"]();
            }
            visible = false;
         }
         catch(e:*)
         {
            trace("NAV ERROR. Likely engine UNDEFINED",e);
         }
      }

      internal function frame1() : *
      {
         east.addEventListener(MouseEvent.CLICK,buttonFunc);
         west.addEventListener(MouseEvent.CLICK,buttonFunc);
         down.addEventListener(MouseEvent.CLICK,buttonFunc);
         up.addEventListener(MouseEvent.CLICK,buttonFunc);
      }
   }
}
