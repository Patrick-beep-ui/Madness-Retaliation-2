package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol525")]
   public dynamic class SCREEN_20FrameDelay extends MovieClip
   {

      public function SCREEN_20FrameDelay()
      {
         super();
         addFrameScript(19,frame20,39,frame40);
      }

      internal function frame20() : *
      {
         GameEngine(parent).paused = true;
      }

      internal function frame40() : *
      {
         stop();
         GameEngine(parent).paused = false;
         MovieClip(parent).removeChild(this);
      }
   }
}
