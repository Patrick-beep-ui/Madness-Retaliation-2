package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol440")]
   public dynamic class FX_GetFlashbang extends MovieClip
   {

      public function FX_GetFlashbang()
      {
         super();
         addFrameScript(27,frame28);
      }

      internal function frame28() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
