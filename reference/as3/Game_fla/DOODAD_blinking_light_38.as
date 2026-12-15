package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1567")]
   public dynamic class DOODAD_blinking_light_38 extends MovieClip
   {

      public function DOODAD_blinking_light_38()
      {
         super();
         addFrameScript(0,frame1,38,frame39);
      }

      internal function frame1() : *
      {
         mouseEnabled = false;
      }

      internal function frame39() : *
      {
         this.gotoAndPlay(40 + Math.ceil(Math.random() * 50));
      }
   }
}
