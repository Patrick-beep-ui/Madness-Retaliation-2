package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol332")]
   public dynamic class SCREEN_Smoke_gfx_253 extends MovieClip
   {

      public var s1:MovieClip;

      public var s2:MovieClip;

      public function SCREEN_Smoke_gfx_253()
      {
         super();
         addFrameScript(14,frame15);
      }

      internal function frame15() : *
      {
         s1.x += 1;
         s2.x += 1;
         if(s1.x >= 630)
         {
            s1.x = 0;
            s2.x = -630;
         }
      }
   }
}
