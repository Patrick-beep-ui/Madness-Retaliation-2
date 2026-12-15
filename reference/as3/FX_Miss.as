package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol240")]
   public dynamic class FX_Miss extends MovieClip
   {

      public function FX_Miss()
      {
         super();
         addFrameScript(45,frame46);
      }

      internal function frame46() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
