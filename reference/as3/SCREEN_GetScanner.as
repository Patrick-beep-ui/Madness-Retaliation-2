package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol467")]
   public dynamic class SCREEN_GetScanner extends MovieClip
   {

      public function SCREEN_GetScanner()
      {
         super();
         addFrameScript(139,frame140);
      }

      internal function frame140() : *
      {
         stop();
         try
         {
            parent["unlockMedal"]("Information");
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
