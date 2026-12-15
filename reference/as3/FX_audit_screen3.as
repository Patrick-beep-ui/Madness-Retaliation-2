package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol785")]
   public dynamic class FX_audit_screen3 extends MovieClip
   {

      public function FX_audit_screen3()
      {
         super();
         addFrameScript(34,frame35,719,frame720,738,frame739,772,frame773,783,frame784,792,frame793,867,frame868,937,frame938,1174,frame1175);
      }

      internal function frame793() : *
      {
         GameEngine(parent).finalBossPhase3_respawn4();
      }

      internal function frame1175() : *
      {
         stop();
      }

      internal function frame739() : *
      {
         GameEngine(parent).finalBossPhase3_respawn1();
      }

      internal function frame868() : *
      {
         GameEngine(parent).useEnemySmokeGrenade();
         GameEngine(parent).finalBossPhase3_rearrange();
      }

      internal function frame720() : *
      {
         GameEngine(parent).paused = false;
      }

      internal function frame35() : *
      {
         GameEngine(parent).selectNone();
         GameEngine(parent).paused = true;
      }

      internal function frame773() : *
      {
         GameEngine(parent).finalBossPhase3_respawn2();
      }

      internal function frame938() : *
      {
      }

      internal function frame784() : *
      {
         GameEngine(parent).finalBossPhase3_respawn3();
      }
   }
}
