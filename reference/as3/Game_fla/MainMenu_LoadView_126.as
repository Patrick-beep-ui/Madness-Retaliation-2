package Game_fla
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

   [Embed(source="/_assets/assets.swf", symbol="symbol1288")]
   public dynamic class MainMenu_LoadView_126 extends MovieClip
   {

      public var cancelbutton:SimpleButton;

      public var c0:Char;

      public var c1:Char;

      public var c3:Char;

      public var c2:Char;

      public var tf_explored:TextField;

      public var loadbutton:SimpleButton;

      public function MainMenu_LoadView_126()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function copyCharDataObject(param1:*) : *
      {
         return parent.parent["copyCharDataObject"](param1);
      }

      internal function frame1() : *
      {
         c0.body.stop();
         c1.body.stop();
         c2.body.stop();
         c3.body.stop();
         c0.feet.stop();
         c1.feet.stop();
         c2.feet.stop();
         c3.feet.stop();
      }

      public function loadOk(param1:* = null) : *
      {
         disableButtons();
         this.visible = false;
         parent["loadOk"]();
      }

      public function cancelLoad(param1:*) : *
      {
         disableButtons();
         parent["enableButtons"]();
         this.visible = false;
         parent.parent["playSound"]("_SFX_Close");
      }

      public function disableButtons() : *
      {
         loadbutton.removeEventListener(MouseEvent.CLICK,loadOk);
         cancelbutton.removeEventListener(MouseEvent.CLICK,cancelLoad);
      }

      public function updateChars() : *
      {
         var temp_so:* = undefined;
         var chardata:Array = null;
         var i:* = undefined;
         var n:* = undefined;
         try
         {
            temp_so = SharedObject.getLocal("madness_test_inv002");
            chardata = [];
            for(i in temp_so.data.player_chardata)
            {
               chardata[i] = copyCharDataObject(temp_so.data.player_chardata[i]);
            }
            tf_explored.text = Math.floor(int(temp_so.data.exp_count) / parent.parent["totalRooms"] * 100) + "%";
            n = 0;
            while(n < 4)
            {
               this["c" + n].body.armor.gotoAndStop(chardata[n].armor);
               this["c" + n].body.head.gotoAndStop(chardata[n].head);
               this["c" + n].body.hand1.gotoAndStop(chardata[n].weapon1);
               n++;
            }
            c0.visible = true;
            c1.visible = true;
            c2.visible = true;
            c3.visible = true;
            loadbutton.visible = true;
         }
         catch(e:*)
         {
            trace("SAVE MENU updateChars() ERROR:",e);
            c0.visible = false;
            c1.visible = false;
            c2.visible = false;
            c3.visible = false;
            loadbutton.visible = false;
         }
      }

      public function enableButtons() : *
      {
         loadbutton.addEventListener(MouseEvent.CLICK,loadOk);
         cancelbutton.addEventListener(MouseEvent.CLICK,cancelLoad);
      }
   }
}
