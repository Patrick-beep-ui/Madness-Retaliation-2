package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol441")]
   public dynamic class FX_GetSmoke extends MovieClip
   {

      public function FX_GetSmoke()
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
