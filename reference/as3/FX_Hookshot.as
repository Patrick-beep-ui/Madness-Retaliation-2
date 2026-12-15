package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol235")]
   public dynamic class FX_Hookshot extends MovieClip
   {

      public function FX_Hookshot()
      {
         super();
         addFrameScript(8,frame9);
      }

      internal function frame9() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
