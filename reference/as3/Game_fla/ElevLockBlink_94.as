package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1776")]
   public dynamic class ElevLockBlink_94 extends MovieClip
   {

      public function ElevLockBlink_94()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         stop();
         mouseEnabled = false;
      }
   }
}
