package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1123")]
   public dynamic class DOODAD_WhaleGFX_91 extends MovieClip
   {

      public function DOODAD_WhaleGFX_91()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         rotation = Math.round(Math.random() * 180);
      }
   }
}
