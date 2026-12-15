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

   [Embed(source="/_assets/assets.swf", symbol="symbol512")]
   public dynamic class SCREEN_ClownBomb extends MovieClip
   {

      public function SCREEN_ClownBomb()
      {
         super();
         addFrameScript(14,frame15,15,frame16,17,frame18,19,frame20,34,frame35);
      }

      internal function frame18() : *
      {
         MovieClip(parent.parent).x = -5;
      }

      internal function frame15() : *
      {
         try
         {
            GameEngine(parent).clownBomb(this["tgt_char"].clown_hits);
            GameEngine(parent).paused = true;
         }
         catch(e:*)
         {
         }
      }

      internal function frame16() : *
      {
         MovieClip(parent.parent).x = 5;
      }

      internal function frame20() : *
      {
         MovieClip(parent.parent).x = 0;
      }

      internal function frame35() : *
      {
         stop();
         GameEngine(parent).paused = false;
         MovieClip(parent).removeChild(this);
      }
   }
}
