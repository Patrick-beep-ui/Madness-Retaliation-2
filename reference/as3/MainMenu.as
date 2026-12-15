package
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;

   [Embed(source="/_assets/assets.swf", symbol="symbol1289")]
   public dynamic class MainMenu extends MovieClip
   {

      public var btn_new:SimpleButton;

      public var loadview:MovieClip;

      public var btn_load:SimpleButton;

      public var flash:MovieClip;

      public function MainMenu()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function loadGame(param1:*) : *
      {
         disableButtons();
         loadview.visible = true;
         loadview.updateChars();
         loadview.enableButtons();
         parent["playSound"]("_SFX_Open");
      }

      public function loadOk(param1:* = null) : *
      {
         disableButtons();
         visible = false;
         parent["loadGame"]();
         parent["playSound"]("_SFX_hitwall2");
         parent["removeMainMenu"]();
      }

      internal function frame1() : *
      {
         loadview.visible = false;
      }

      public function disableButtons() : *
      {
         btn_new.removeEventListener(MouseEvent.CLICK,startNew);
         btn_load.removeEventListener(MouseEvent.CLICK,loadGame);
      }

      public function enableButtons() : *
      {
         btn_new.addEventListener(MouseEvent.CLICK,startNew);
         btn_load.addEventListener(MouseEvent.CLICK,loadGame);
      }

      public function startNew(param1:*) : *
      {
         disableButtons();
         visible = false;
         parent["startGame"]();
         parent["playSound"]("_SFX_hitwall2");
         parent["removeMainMenu"]();
      }
   }
}
