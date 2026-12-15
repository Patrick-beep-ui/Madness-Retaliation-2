package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1003")]
   public dynamic class FX_PID_Power extends MovieClip
   {

      public function FX_PID_Power()
      {
         super();
         addFrameScript(25,frame26);
      }

      internal function frame26() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
