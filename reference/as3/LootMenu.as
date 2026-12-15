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

   [Embed(source="/_assets/assets.swf", symbol="symbol651")]
   public dynamic class LootMenu extends MovieClip
   {

      public var b0:Button_equip;

      public var b2:Button_equip;

      public var b1:Button_equip;

      public var done:SimpleButton;

      public var takeall:SimpleButton;

      public function LootMenu()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function clickedButton(param1:*) : *
      {
         param1.currentTarget.visible = false;
         parent["getItem"](param1.currentTarget.name.substring(1,2));
      }

      internal function frame1() : *
      {
         done.addEventListener(MouseEvent.CLICK,closeMenu);
         takeall.addEventListener(MouseEvent.CLICK,clickedTakeAll);
         b0.addEventListener(MouseEvent.CLICK,clickedButton);
         b1.addEventListener(MouseEvent.CLICK,clickedButton);
         b2.addEventListener(MouseEvent.CLICK,clickedButton);
         b0.buttonMode = true;
         b1.buttonMode = true;
         b2.buttonMode = true;
      }

      public function closeMenu(param1:*) : *
      {
         parent["closeLootMenu"]();
      }

      public function updateButtons(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(param1 == null || !(param1 is Array))
         {
            return false;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            if(param1[_loc2_] != null && param1[_loc2_] is Object)
            {
               setButtonGFX(_loc2_,param1[_loc2_]);
               this["b" + _loc2_].visible = true;
            }
            else
            {
               this["b" + _loc2_].visible = false;
            }
            _loc2_++;
         }
      }

      public function clickedTakeAll(param1:*) : *
      {
         if(b0.visible)
         {
            parent["getItem"](0);
            b0.visible = false;
         }
         if(b1.visible)
         {
            parent["getItem"](1);
            b1.visible = false;
         }
         if(b2.visible)
         {
            parent["getItem"](2);
            b2.visible = false;
         }
      }

      public function setButtonGFX(param1:*, param2:*) : *
      {
         var _loc3_:* = undefined;
         _loc3_ = this["b" + param1];
         _loc3_.item.visible = false;
         _loc3_.head.visible = false;
         _loc3_.armor_head.visible = false;
         _loc3_.armor.visible = false;
         _loc3_.weapon.visible = false;
         _loc3_.weapon.bg.visible = false;
         _loc3_.weapon.jhp.visible = false;
         _loc3_.lock.visible = false;
         _loc3_.label.visible = false;
         if(param2.qty == null || param2.qty <= 1)
         {
            _loc3_.qty.visible = false;
         }
         else
         {
            _loc3_.qty.text = param2.qty;
            _loc3_.qty.visible = true;
         }
         switch(param2.type)
         {
            case "item":
               _loc3_.item.gotoAndStop(param2.id);
               _loc3_.item.visible = true;
               break;
            case "hand":
               _loc3_.weapon.gotoAndStop(param2.id + 1);
               _loc3_.weapon.visible = true;
               break;
            case "armor":
               _loc3_.armor.gotoAndStop(param2.id);
               _loc3_.armor.visible = true;
               _loc3_.armor_head.visible = true;
               break;
            case "head":
               _loc3_.head.gotoAndStop(param2.id);
               _loc3_.head.visible = true;
         }
      }
   }
}
