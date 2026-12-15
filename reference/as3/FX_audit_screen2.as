package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol875")]
   public dynamic class FX_audit_screen2 extends MovieClip
   {

      public function FX_audit_screen2()
      {
         super();
         addFrameScript(38,frame39,472,frame473,829,frame830);
      }

      internal function frame830() : *
      {
         stop();
      }

      internal function frame473() : *
      {
         GameEngine(parent).finalBossPhase2_respawn();
      }

      internal function frame39() : *
      {
         GameEngine(parent).selectNone();
         GameEngine(parent).paused = true;
      }
   }
}
