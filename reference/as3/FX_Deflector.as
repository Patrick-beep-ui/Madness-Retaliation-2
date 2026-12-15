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

   [Embed(source="/_assets/assets.swf", symbol="symbol524")]
   public dynamic class FX_Deflector extends MovieClip
   {

      public var obj:*;

      public function FX_Deflector()
      {
         super();
         addFrameScript(4,frame5,8,frame9);
      }

      internal function frame5() : *
      {
         GameEngine(parent).paused = true;
      }

      internal function frame9() : *
      {
         stop();
         try
         {
            obj = this["def_obj"];
            GameEngine(parent).hurtChar(obj.attacker,obj.blocker,obj.damage,obj.shottype,obj.ignoresarmor,obj.stuns);
            GameEngine(parent).paused = false;
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
