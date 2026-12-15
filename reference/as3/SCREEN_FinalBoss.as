package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol422")]
   public dynamic class SCREEN_FinalBoss extends MovieClip
   {

      public function SCREEN_FinalBoss()
      {
         super();
         addFrameScript(29,frame30,59,frame60);
      }

      internal function frame30() : *
      {
      }

      internal function frame60() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
