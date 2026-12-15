package
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol219")]
   public dynamic class TargetReticle extends MovieClip
   {

      public var tf:TextField;

      public function TargetReticle()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         stop();
         tf.mouseEnabled = false;
      }
   }
}
