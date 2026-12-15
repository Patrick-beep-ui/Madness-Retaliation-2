package Game_fla
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol1118")]
   public dynamic class DOODAD_chaos_fill_rotate_noredbg_40 extends MovieClip
   {

      public function DOODAD_chaos_fill_rotate_noredbg_40()
      {
         super();
         addFrameScript(0,frame1);
      }

      internal function frame1() : *
      {
         try
         {
            if(parent.parent.parent["effectsoff"] == true)
            {
               stop();
            }
         }
         catch(e:*)
         {
         }
      }
   }
}
