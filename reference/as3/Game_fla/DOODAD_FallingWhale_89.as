package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1125")]
   public dynamic class DOODAD_FallingWhale_89 extends MovieClip
   {

      public var gfx:MovieClip;

      public function DOODAD_FallingWhale_89()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         gotoAndPlay(Math.ceil(Math.random() * 60));
      }
   }
}
