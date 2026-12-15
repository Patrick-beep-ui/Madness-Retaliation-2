package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1171")]
   public dynamic class SCREEN_Opening2 extends MovieClip
   {

      public function SCREEN_Opening2()
      {
         super();
         addFrameScript(130,frame131);
      }

      internal function frame131() : *
      {
         stop();
         parent["loadFirstRoom"]();
         MovieClip(parent).removeChild(this);
      }
   }
}
