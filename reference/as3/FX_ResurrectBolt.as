package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol297")]
   public dynamic class FX_ResurrectBolt extends MovieClip
   {

      public function FX_ResurrectBolt()
      {
         super();
         addFrameScript(4,frame5);
      }

      internal function frame5() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
