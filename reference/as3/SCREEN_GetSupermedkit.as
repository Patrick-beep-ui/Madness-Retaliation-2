package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol504")]
   public dynamic class SCREEN_GetSupermedkit extends MovieClip
   {

      public var stimpack:MovieClip;

      public function SCREEN_GetSupermedkit()
      {
         super();
         addFrameScript(120,frame121);
      }

      internal function frame121() : *
      {
         stop();
         try
         {
            parent["unlockMedal"]("Medication");
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
