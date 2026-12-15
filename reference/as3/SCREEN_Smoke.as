package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol337")]
   public dynamic class SCREEN_Smoke extends MovieClip
   {

      public function SCREEN_Smoke()
      {
         super();
         addFrameScript(0,frame1,29,frame30,39,frame40);
      }

      internal function frame1() : *
      {
         MovieClip(parent).visible = true;
      }

      internal function frame30() : *
      {
         stop();
      }

      internal function frame40() : *
      {
         stop();
         try
         {
            GameEngine(parent).grenade_screen = null;
         }
         catch(e:*)
         {
         }
         MovieClip(parent).removeChild(this);
      }
   }
}
