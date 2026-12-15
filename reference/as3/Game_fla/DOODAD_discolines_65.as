package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1685")]
   public dynamic class DOODAD_discolines_65 extends MovieClip
   {

      public function DOODAD_discolines_65()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         if(Math.random() > 0.5)
         {
            gotoAndPlay(10);
         }
         if(Math.random() > 0.5)
         {
            gotoAndPlay(20);
         }
         if(Math.random() > 0.5)
         {
            gotoAndPlay(30);
         }
      }
   }
}
