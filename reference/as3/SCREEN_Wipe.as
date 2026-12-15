package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol349")]
   public dynamic class SCREEN_Wipe extends MovieClip
   {

      public function SCREEN_Wipe()
      {
         super();
         addFrameScript(29,frame30);
      }

      internal function frame30() : *
      {
         stop();
         MovieClip(parent).visible = false;
         parent.parent["nextRoom"]();
         MovieClip(parent).removeChild(this);
      }
   }
}
