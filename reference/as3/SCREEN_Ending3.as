package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1113")]
   public dynamic class SCREEN_Ending3 extends MovieClip
   {

      public function SCREEN_Ending3()
      {
         super();
         addFrameScript(0,frame1,1191,frame1192);
      }

      internal function frame1192() : *
      {
         stop();
         parent["exitToMain"]();
         MovieClip(parent).removeChild(this);
      }

      internal function frame1() : *
      {
         parent["stopMusic"]();
      }
   }
}
