package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol324")]
   public dynamic class SCREEN_FlashSimple extends MovieClip
   {

      public function SCREEN_FlashSimple()
      {
         super();
         addFrameScript(19,frame20);
      }

      internal function frame20() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
