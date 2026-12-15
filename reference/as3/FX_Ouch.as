package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol243")]
   public dynamic class FX_Ouch extends MovieClip
   {

      public function FX_Ouch()
      {
         super();
         addFrameScript(15,frame16);
      }

      internal function frame16() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
