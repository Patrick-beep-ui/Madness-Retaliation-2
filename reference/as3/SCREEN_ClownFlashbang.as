package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol511")]
   public dynamic class SCREEN_ClownFlashbang extends MovieClip
   {

      public function SCREEN_ClownFlashbang()
      {
         super();
         addFrameScript(14,frame15,15,frame16,17,frame18,19,frame20,34,frame35);
      }

      internal function frame18() : *
      {
         MovieClip(parent.parent).x = -5;
      }

      internal function frame15() : *
      {
         try
         {
            GameEngine(parent).clownStun();
         }
         catch(e:*)
         {
         }
      }

      internal function frame16() : *
      {
         MovieClip(parent.parent).x = 5;
      }

      internal function frame20() : *
      {
         MovieClip(parent.parent).x = 0;
      }

      internal function frame35() : *
      {
         stop();
         GameEngine(parent).paused = false;
         MovieClip(parent).removeChild(this);
      }
   }
}
