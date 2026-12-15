package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol439")]
   public dynamic class SCREEN_ZombieDrop extends MovieClip
   {

      public function SCREEN_ZombieDrop()
      {
         super();
         addFrameScript(89,frame90,154,frame155);
      }

      internal function frame155() : *
      {
         stop();
         GameEngine(parent).paused = false;
         GameEngine(parent).startPlayerTurn();
         MovieClip(parent).removeChild(this);
      }

      internal function frame90() : *
      {
         GameEngine(parent).key3RoomBattleStart();
      }
   }
}
