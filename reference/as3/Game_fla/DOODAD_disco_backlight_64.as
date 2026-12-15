package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1674")]
   public dynamic class DOODAD_disco_backlight_64 extends MovieClip
   {

      public function DOODAD_disco_backlight_64()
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
         if(Math.random() > 0.5)
         {
            gotoAndPlay(40);
         }
         if(Math.random() > 0.5)
         {
            gotoAndPlay(50);
         }
      }
   }
}
