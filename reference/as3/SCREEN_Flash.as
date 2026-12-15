package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol328")]
   public dynamic class SCREEN_Flash extends MovieClip
   {

      public function SCREEN_Flash()
      {
         super();
         addFrameScript(0,frame1,29,frame30);
      }

      internal function frame1() : *
      {
         MovieClip(parent).visible = true;
      }

      internal function frame30() : *
      {
         stop();
         try
         {
            GameEngine(parent).flash_screen = null;
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
