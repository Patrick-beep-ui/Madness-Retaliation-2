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

   [Embed(source="/_assets/assets.swf", symbol="symbol418")]
   public dynamic class SCREEN_JesusTeleport extends MovieClip
   {

      public function SCREEN_JesusTeleport()
      {
         super();
         addFrameScript(36,frame37);
      }

      internal function frame37() : *
      {
         stop();
         GameEngine(parent).paused = false;
         try
         {
            this["char"].visible = true;
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
