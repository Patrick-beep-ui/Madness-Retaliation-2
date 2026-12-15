package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1724")]
   public dynamic class DOODAD_superman_fly_77 extends MovieClip
   {

      public function DOODAD_superman_fly_77()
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
