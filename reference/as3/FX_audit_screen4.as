package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol828")]
   public dynamic class FX_audit_screen4 extends MovieClip
   {

      public function FX_audit_screen4()
      {
         super();
         addFrameScript(49,frame50,704,frame705);
      }

      internal function frame50() : *
      {
         GameEngine(parent).selectNone();
         GameEngine(parent).paused = true;
      }

      internal function frame705() : *
      {
         stop();
         GameEngine(parent).finalBossPhase4_respawn();
      }
   }
}
