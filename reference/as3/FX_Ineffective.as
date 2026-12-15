package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol252")]
   public dynamic class FX_Ineffective extends MovieClip
   {

      public function FX_Ineffective()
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
