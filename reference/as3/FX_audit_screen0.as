package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol966")]
   public dynamic class FX_audit_screen0 extends MovieClip
   {

      public var desk:MovieClip;

      public function FX_audit_screen0()
      {
         super();
         addFrameScript(459,frame460);
      }

      internal function frame460() : *
      {
         stop();
         try
         {
            GameEngine(parent).startFinalBattle();
            parent.parent["playMusic"]();
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
