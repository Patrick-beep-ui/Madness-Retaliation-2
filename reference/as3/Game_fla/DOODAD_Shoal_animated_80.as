package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1733")]
   public dynamic class DOODAD_Shoal_animated_80 extends MovieClip
   {

      public function DOODAD_Shoal_animated_80()
      {
         super();
         addFrameScript(0,frame1,519,frame520);
      }

      internal function frame1() : *
      {
         gotoAndPlay(Math.ceil(400 + Math.random() * 3 * 30));
      }

      internal function frame520() : *
      {
         gotoAndPlay(2);
      }
   }
}
