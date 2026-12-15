package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol133")]
   public dynamic class Char_head_zomjaw_50 extends MovieClip
   {

      public function Char_head_zomjaw_50()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         gotoAndStop(Math.ceil(Math.random() * 4));
      }
   }
}
