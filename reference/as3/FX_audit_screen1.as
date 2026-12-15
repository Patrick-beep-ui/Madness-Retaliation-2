package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol894")]
   public dynamic class FX_audit_screen1 extends MovieClip
   {

      public function FX_audit_screen1()
      {
         super();
         addFrameScript(30,frame31,245,frame246,326,frame327,489,frame490);
      }

      internal function frame327() : *
      {
         GameEngine(parent).finalBossPhase1_magnify();
      }

      internal function frame31() : *
      {
         GameEngine(parent).selectNone();
         GameEngine(parent).paused = true;
      }

      internal function frame246() : *
      {
         GameEngine(parent).finalBossPhase1_respawn();
      }

      internal function frame490() : *
      {
         stop();
      }
   }
}
