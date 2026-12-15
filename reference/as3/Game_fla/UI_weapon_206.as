package Game_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;

   [Embed(source="/_assets/assets.swf", symbol="symbol111")]
   public dynamic class UI_weapon_206 extends MovieClip
   {

      public var bg:MovieClip;

      public var jhp:TextField;

      public function UI_weapon_206()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         stop();
      }
   }
}
