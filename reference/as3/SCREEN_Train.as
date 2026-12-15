package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol988")]
   public dynamic class SCREEN_Train extends MovieClip
   {

      public function SCREEN_Train()
      {
         super();
         addFrameScript(27,frame28,69,frame70,129,frame130);
      }

      internal function frame70() : *
      {
         GameEngine(parent).trainEffect(this);
      }

      internal function frame28() : *
      {
         GameEngine(parent).paused = true;
      }

      internal function frame130() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
