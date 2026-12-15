package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1491")]
   public dynamic class MAIN_crackedwall_23 extends MovieClip
   {

      public function MAIN_crackedwall_23()
      {
         super();
         addFrameScript(0,frame1,1,frame2,2,frame3,3,frame4,4,frame5,5,frame6,6,frame7,7,frame8);
      }

      internal function frame3() : *
      {
         stop();
         parent.x = 0;
         parent.y = 0;
      }

      internal function frame6() : *
      {
         parent.x = -2;
         parent.y = -2;
      }

      internal function frame7() : *
      {
         stop();
         parent.x = 0;
         parent.y = 0;
      }

      internal function frame1() : *
      {
         stop();
      }

      internal function frame4() : *
      {
         parent.x = -2;
         parent.y = -2;
      }

      internal function frame5() : *
      {
         stop();
         parent.x = 0;
         parent.y = 0;
      }

      internal function frame8() : *
      {
         stop();
      }

      internal function frame2() : *
      {
         parent.x = -2;
         parent.y = -2;
      }
   }
}
