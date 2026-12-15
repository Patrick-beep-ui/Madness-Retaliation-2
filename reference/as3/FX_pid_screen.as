package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol974")]
   public dynamic class FX_pid_screen extends MovieClip
   {

      public var bar:MovieClip;

      public var warning:MovieClip;

      public function FX_pid_screen()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         warning.gotoAndStop(31);
      }
   }
}
