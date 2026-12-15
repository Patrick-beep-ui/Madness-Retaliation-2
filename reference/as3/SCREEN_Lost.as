package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;

   [Embed(source="/_assets/assets.swf", symbol="symbol368")]
   public dynamic class SCREEN_Lost extends MovieClip
   {

      public var btn:SimpleButton;

      public function SCREEN_Lost()
      {
         super();
         addFrameScript(259,frame260,264,frame265);
      }

      internal function frame265() : *
      {
         stop();
         MovieClip(parent.parent)["loadLastRoom"]();
         MovieClip(parent).removeChild(this);
      }

      public function endIt(param1:*) : *
      {
         btn.removeEventListener(MouseEvent.CLICK,endIt);
         gotoAndStop(265);
      }

      internal function frame260() : *
      {
         stop();
         btn.addEventListener(MouseEvent.CLICK,endIt);
      }
   }
}
