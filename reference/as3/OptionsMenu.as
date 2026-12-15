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

   [Embed(source="/_assets/assets.swf", symbol="symbol551")]
   public dynamic class OptionsMenu extends MovieClip
   {

      public var blood:TextField;

      public var exit:SimpleButton;

      public var tips:TextField;

      public var donebutton:SimpleButton;

      public var toggle_tips:SimpleButton;

      public var toggle_blood:SimpleButton;

      public var sfxslider:MovieClip;

      public var bgmslider:MovieClip;

      public var idle:TextField;

      public var toggle_idle:SimpleButton;

      public function OptionsMenu()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function toggleBlood(param1:*) : *
      {
         var sfx:* = undefined;
         var e:* = param1;
         parent["bloodsplatteroff"] = !parent["bloodsplatteroff"];
         if(parent["bloodsplatteroff"])
         {
            blood.text = "BLOOD SPLATTER : OFF";
            try
            {
               parent["ge"].removeBlood();
            }
            catch(e:*)
            {
            }
         }
         else
         {
            blood.text = "BLOOD SPLATTER : ON";
         }
         sfx = new _SFX_click();
         sfx.play();
      }

      public function hideOptions(param1:* = null) : *
      {
         var _loc2_:* = undefined;
         visible = false;
         parent["ge"].paused = false;
         _loc2_ = new _SFX_Close();
         _loc2_.play();
         disableButtons();
      }

      public function brighten(param1:*) : *
      {
         this[param1.currentTarget.name.substring(7)].alpha = 1;
      }

      public function toggleIdle(param1:*) : *
      {
         var _loc2_:* = undefined;
         parent["idleanimsoff"] = !parent["idleanimsoff"];
         if(parent["idleanimsoff"])
         {
            idle.text = "IDLE ANIMATIONS : OFF";
         }
         else
         {
            idle.text = "IDLE ANIMATIONS : ON";
         }
         _loc2_ = new _SFX_click();
         _loc2_.play();
      }

      internal function frame1() : *
      {
      }

      public function disableButtons() : *
      {
         sfxslider.removeEventListener(MouseEvent.MOUSE_DOWN,clickedSlider);
         bgmslider.removeEventListener(MouseEvent.MOUSE_DOWN,clickedSlider);
         sfxslider.removeEventListener(MouseEvent.MOUSE_MOVE,clickedSlider);
         bgmslider.removeEventListener(MouseEvent.MOUSE_MOVE,clickedSlider);
         exit.removeEventListener(MouseEvent.CLICK,clickedExit);
         donebutton.removeEventListener(MouseEvent.CLICK,hideOptions);
         toggle_idle.removeEventListener(MouseEvent.CLICK,toggleIdle);
         toggle_tips.removeEventListener(MouseEvent.CLICK,toggleTips);
         toggle_blood.removeEventListener(MouseEvent.CLICK,toggleBlood);
         toggle_idle.removeEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_idle.removeEventListener(MouseEvent.MOUSE_OUT,darken);
         toggle_tips.removeEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_tips.removeEventListener(MouseEvent.MOUSE_OUT,darken);
         toggle_blood.removeEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_blood.removeEventListener(MouseEvent.MOUSE_OUT,darken);
      }

      public function darken(param1:*) : *
      {
         this[param1.currentTarget.name.substring(7)].alpha = 0.7;
      }

      public function toggleTips(param1:*) : *
      {
         var _loc2_:* = undefined;
         parent["tipsenabled"] = !parent["tipsenabled"];
         if(parent["tipsenabled"])
         {
            tips.text = "GAME TIPS : ON";
         }
         else
         {
            tips.text = "GAME TIPS : OFF";
         }
         parent["ge"].ui.tf_equiptip.visible = parent["tipsenabled"] && parent["ge"].victory;
         _loc2_ = new _SFX_click();
         _loc2_.play();
      }

      public function enableButtons() : *
      {
         sfxslider.bar.width = 204 * parent["sfx_volume"];
         bgmslider.bar.width = 204 * parent["bgm_volume"];
         sfxslider.addEventListener(MouseEvent.MOUSE_DOWN,clickedSlider);
         bgmslider.addEventListener(MouseEvent.MOUSE_DOWN,clickedSlider);
         sfxslider.addEventListener(MouseEvent.MOUSE_MOVE,clickedSlider);
         bgmslider.addEventListener(MouseEvent.MOUSE_MOVE,clickedSlider);
         exit.addEventListener(MouseEvent.CLICK,clickedExit);
         donebutton.addEventListener(MouseEvent.CLICK,hideOptions);
         toggle_idle.addEventListener(MouseEvent.CLICK,toggleIdle);
         toggle_tips.addEventListener(MouseEvent.CLICK,toggleTips);
         toggle_blood.addEventListener(MouseEvent.CLICK,toggleBlood);
         toggle_idle.addEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_idle.addEventListener(MouseEvent.MOUSE_OUT,darken);
         toggle_tips.addEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_tips.addEventListener(MouseEvent.MOUSE_OUT,darken);
         toggle_blood.addEventListener(MouseEvent.MOUSE_OVER,brighten);
         toggle_blood.addEventListener(MouseEvent.MOUSE_OUT,darken);
         idle.alpha = 0.7;
         tips.alpha = 0.7;
         blood.alpha = 0.7;
      }

      public function showOptions(param1:* = null) : *
      {
         var _loc2_:* = undefined;
         visible = true;
         parent["ge"].paused = true;
         _loc2_ = new _SFX_Open();
         _loc2_.play();
         enableButtons();
      }

      public function clickedExit(param1:*) : *
      {
         disableButtons();
         hideOptions();
         parent["exitToMain"]();
      }

      public function clickedSlider(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(param1.buttonDown == false)
         {
            return false;
         }
         _loc2_ = param1.currentTarget;
         _loc2_.bar.width = Math.max(1,Math.min(204,_loc2_.mouseX));
         _loc3_ = Math.round(_loc2_.bar.width - 1) / 204;
         if(_loc2_ == sfxslider)
         {
            parent["setSFXVolume"](_loc3_);
            parent["playSound"]("_SFX_Flick");
         }
         else
         {
            parent["setBGMVolume"](_loc3_);
         }
      }
   }
}
