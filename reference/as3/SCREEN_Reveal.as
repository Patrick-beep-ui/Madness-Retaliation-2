package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol340")]
   public dynamic class SCREEN_Reveal extends MovieClip
   {

      public function SCREEN_Reveal()
      {
         super();
         addFrameScript(0,frame1,15,frame16);
      }

      internal function frame16() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }

      internal function frame1() : *
      {
         MovieClip(parent).visible = true;
      }
   }
}
