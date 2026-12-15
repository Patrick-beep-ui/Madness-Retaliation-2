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

   [Embed(source="/_assets/assets.swf", symbol="symbol521")]
   public dynamic class SCREEN_TrickyExit extends MovieClip
   {

      public function SCREEN_TrickyExit()
      {
         super();
         addFrameScript(0,frame1,229,frame230,245,frame246);
      }

      internal function frame1() : *
      {
         parent.parent["nav"].visible = false;
         GameEngine(parent).paused = true;
         try
         {
            parent.parent["stopMusic"]();
         }
         catch(e:*)
         {
            trace("SCREEN_jesusExit > stopMusic",e);
         }
      }

      internal function frame230() : *
      {
         try
         {
            parent.parent["pid"] = true;
            GameEngine(parent).paused = false;
            parent.parent["nav"].visible = false;
            GameEngine(parent).updateItemUI();
         }
         catch(e:*)
         {
         }
      }

      internal function frame246() : *
      {
         stop();
         try
         {
            GameEngine(parent).unlockMedal("Consternation");
            GameEngine(parent).checkForWin();
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
