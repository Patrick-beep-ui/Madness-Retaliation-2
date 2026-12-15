package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol62")]
   public dynamic class SCREEN_JesusExit extends MovieClip
   {

      public function SCREEN_JesusExit()
      {
         super();
         addFrameScript(0,frame1,19,frame20,199,frame200,209,frame210);
      }

      internal function frame200() : *
      {
         GameEngine(parent).updateItemUI();
      }

      internal function frame210() : *
      {
         stop();
         GameEngine(parent).paused = false;
         GameEngine(parent).checkForWin();
         try
         {
            GameEngine(parent).unlockMedal("Redemption");
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }

      internal function frame1() : *
      {
         try
         {
            parent.parent["stopMusic"]();
         }
         catch(e:*)
         {
            trace("SCREEN_jesusExit > stopMusic",e);
         }
      }

      internal function frame20() : *
      {
         GameEngine(parent).paused = true;
      }
   }
}
