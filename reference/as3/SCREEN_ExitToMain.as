package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol343")]
   public dynamic class SCREEN_ExitToMain extends MovieClip
   {

      public function SCREEN_ExitToMain()
      {
         super();
         addFrameScript(0,frame1,29,frame30);
      }

      internal function frame1() : *
      {
         parent["enableMainMenu"]();
      }

      internal function frame30() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
