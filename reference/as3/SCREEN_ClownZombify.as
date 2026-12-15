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

   [Embed(source="/_assets/assets.swf", symbol="symbol509")]
   public dynamic class SCREEN_ClownZombify extends MovieClip
   {

      public function SCREEN_ClownZombify()
      {
         super();
         addFrameScript(9,frame10,18,frame19,20,frame21,22,frame23,49,frame50);
      }

      internal function frame10() : *
      {
         try
         {
            GameEngine(parent).clownZombify(this["tgt_char"].clown_hits);
         }
         catch(e:*)
         {
         }
      }

      internal function frame19() : *
      {
         MovieClip(parent.parent).x = 5;
      }

      internal function frame23() : *
      {
         MovieClip(parent.parent).x = 0;
      }

      internal function frame21() : *
      {
         MovieClip(parent.parent).x = -5;
      }

      internal function frame50() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
