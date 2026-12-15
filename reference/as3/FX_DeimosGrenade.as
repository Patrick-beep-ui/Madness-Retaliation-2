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

   [Embed(source="/_assets/assets.swf", symbol="symbol1014")]
   public dynamic class FX_DeimosGrenade extends MovieClip
   {

      public function FX_DeimosGrenade()
      {
         super();
         addFrameScript(14,frame15);
      }

      internal function frame15() : *
      {
         stop();
         try
         {
            this["tgt_char"].visible = true;
         }
         catch(e:*)
         {
         }
         GameEngine(parent).useEnemySmokeGrenade();
         MovieClip(parent).removeChild(this);
      }
   }
}
