package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1216")]
   public dynamic class SCREEN_Opening extends MovieClip
   {

      public function SCREEN_Opening()
      {
         super();
         addFrameScript(0,frame1,687,frame688);
      }

      internal function frame688() : *
      {
         stop();
         parent["startGame2"]();
         MovieClip(parent).removeChild(this);
      }

      internal function frame1() : *
      {
         parent["stopMusic"]();
      }
   }
}
