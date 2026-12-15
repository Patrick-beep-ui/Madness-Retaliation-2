package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol529")]
   public dynamic class SCREEN_RoomClear extends MovieClip
   {

      public function SCREEN_RoomClear()
      {
         super();
         addFrameScript(44,frame45);
      }

      internal function frame45() : *
      {
         stop();
         MovieClip(parent).removeChild(this);
      }
   }
}
