package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol442")]
   public dynamic class FX_GetMedkit extends MovieClip
   {

      public function FX_GetMedkit()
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
