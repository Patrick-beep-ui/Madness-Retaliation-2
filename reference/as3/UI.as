package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol216")]
   public dynamic class UI extends MovieClip
   {

      public var endturn:SimpleButton;

      public var tf_medkit:TextField;

      public var b2:MovieClip;

      public var saveload:SimpleButton;

      public var b1:MovieClip;

      public var b3:MovieClip;

      public var tf_quality:TextField;

      public var ap:TextField;

      public var tfbg:MovieClip;

      public var b4:MovieClip;

      public var halo:SimpleButton;

      public var tf_movetip:TextField;

      public var tf_smoke:TextField;

      public var smoke:SimpleButton;

      public var tf_pid:TextField;

      public var flashbang:SimpleButton;

      public var tf_weapon:TextField;

      public var medkit:SimpleButton;

      public var btn_togglequality:SimpleButton;

      public var tf_equiptip:TextField;

      public var w1:MovieClip;

      public var tf:TextField;

      public var redhalo:MovieClip;

      public var options:SimpleButton;

      public var w2:MovieClip;

      public var tf_flashbang:TextField;

      public var supermedkit:SimpleButton;

      public var pid:SimpleButton;

      public var keycard:MovieClip;

      public function UI()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         tf_medkit.mouseEnabled = false;
         tf_smoke.mouseEnabled = false;
         tf_flashbang.mouseEnabled = false;
         tf_pid.mouseEnabled = false;
      }
   }
}
