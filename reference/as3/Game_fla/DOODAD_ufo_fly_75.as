package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1719")]
   public dynamic class DOODAD_ufo_fly_75 extends MovieClip
   {

      public function DOODAD_ufo_fly_75()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         if(Math.random() > 0.5)
         {
            scaleX = -scaleX;
         }
      }
   }
}
