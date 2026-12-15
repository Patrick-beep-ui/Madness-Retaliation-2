package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol254")]
   public dynamic class FX_ArmorBlocked extends MovieClip
   {

      public function FX_ArmorBlocked()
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
