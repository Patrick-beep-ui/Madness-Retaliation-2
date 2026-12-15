package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1335")]
   public dynamic class FX_FloorBlood extends MovieClip
   {

      public var gfx:MovieClip;

      public function FX_FloorBlood()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         rotation = Math.floor(Math.random() * 4) * 90;
         gfx.rotation = rotation = Math.floor(Math.random() * 8) * 45;
         stop();
      }
   }
}
