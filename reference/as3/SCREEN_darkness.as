package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol656")]
   public dynamic class SCREEN_darkness extends MovieClip
   {

      public function SCREEN_darkness()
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
