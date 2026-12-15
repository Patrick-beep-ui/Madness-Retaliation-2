package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol377")]
   public dynamic class SCREEN_AccessGranted extends MovieClip
   {

      public function SCREEN_AccessGranted()
      {
         super();
         addFrameScript(22,frame23);
      }

      internal function frame23() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
