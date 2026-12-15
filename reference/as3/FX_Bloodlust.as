package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol976")]
   public dynamic class FX_Bloodlust extends MovieClip
   {

      public function FX_Bloodlust()
      {
         super();
         addFrameScript(39,frame40);
      }

      internal function frame40() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
