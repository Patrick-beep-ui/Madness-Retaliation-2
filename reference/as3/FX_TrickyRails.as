package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol995")]
   public dynamic class FX_TrickyRails extends MovieClip
   {

      public function FX_TrickyRails()
      {
         super();
         addFrameScript(100,frame101);
      }

      internal function frame101() : *
      {
         stop();
         GameEngine(parent).paused = false;
         MovieClip(parent).removeChild(this);
      }
   }
}
