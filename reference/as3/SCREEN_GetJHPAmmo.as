package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol488")]
   public dynamic class SCREEN_GetJHPAmmo extends MovieClip
   {

      public function SCREEN_GetJHPAmmo()
      {
         super();
         addFrameScript(0,frame1,120,frame121);
      }

      internal function frame1() : *
      {
      }

      internal function frame121() : *
      {
         stop();
         try
         {
            parent["unlockMedal"]("Ammunition");
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
