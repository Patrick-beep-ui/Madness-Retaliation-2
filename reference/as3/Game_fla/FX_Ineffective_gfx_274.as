package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol250")]
   public dynamic class FX_Ineffective_gfx_274 extends MovieClip
   {

      public function FX_Ineffective_gfx_274()
      {
         super();
         addFrameScript(1,frame2);
      }

      internal function frame2() : *
      {
         stop();
         gotoAndStop(2 + Math.ceil(Math.random() * 6));
      }
   }
}
