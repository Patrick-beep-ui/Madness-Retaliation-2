package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol586")]
   public dynamic class FX_Flash_51 extends MovieClip
   {

      public function FX_Flash_51()
      {
         super();
         addFrameScript(0,frame1,2,frame3,4,frame5);
      }

      internal function frame3() : *
      {
         gotoAndStop(1);
      }

      internal function frame1() : *
      {
         stop();
      }

      internal function frame5() : *
      {
         gotoAndStop(1);
      }
   }
}
