package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol238")]
   public dynamic class FX_HPup extends MovieClip
   {

      public function FX_HPup()
      {
         super();
         addFrameScript(38,frame39);
      }

      internal function frame39() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
