package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol224")]
   public dynamic class FX_BloodSpurt extends MovieClip
   {

      public function FX_BloodSpurt()
      {
         super();
         addFrameScript(9,frame10);
      }

      internal function frame10() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
