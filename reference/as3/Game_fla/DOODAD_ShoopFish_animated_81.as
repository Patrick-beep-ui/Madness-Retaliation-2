package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1736")]
   public dynamic class DOODAD_ShoopFish_animated_81 extends MovieClip
   {

      public function DOODAD_ShoopFish_animated_81()
      {
         super();
         addFrameScript(0,frame1,364,frame365);
      }

      internal function frame1() : *
      {
         gotoAndPlay(Math.ceil(240 + Math.random() * 3 * 30));
      }

      internal function frame365() : *
      {
         if(Math.random() > 0.5)
         {
            gotoAndPlay(2);
         }
      }
   }
}
