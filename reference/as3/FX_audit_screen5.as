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

   [Embed(source="/_assets/assets.swf", symbol="symbol937")]
   public dynamic class FX_audit_screen5 extends MovieClip
   {

      public var desk:MovieClip;

      public function FX_audit_screen5()
      {
         super();
         addFrameScript(76,frame77,77,frame78);
      }

      internal function frame77() : *
      {
         MovieClip(parent.parent)["locker"].visible = true;
      }

      internal function frame78() : *
      {
         stop();
         GameEngine(parent).checkForWin();
      }
   }
}
