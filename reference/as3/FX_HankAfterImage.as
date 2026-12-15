package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1008")]
   public dynamic class FX_HankAfterImage extends MovieClip
   {

      public function FX_HankAfterImage()
      {
         super();
         addFrameScript(9,frame10,19,frame20);
      }

      internal function frame10() : *
      {
         GameEngine(parent).paused = true;
      }

      internal function frame20() : *
      {
         stop();
         GameEngine(parent).paused = false;
         MovieClip(parent).removeChild(this);
      }
   }
}
