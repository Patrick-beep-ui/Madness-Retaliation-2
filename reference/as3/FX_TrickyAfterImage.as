package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1011")]
   public dynamic class FX_TrickyAfterImage extends MovieClip
   {

      public function FX_TrickyAfterImage()
      {
         super();
         addFrameScript(4,frame5);
      }

      internal function frame5() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
