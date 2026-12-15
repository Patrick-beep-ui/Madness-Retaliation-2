package Game_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.Capabilities;

   [Embed(source="/_assets/assets.swf", symbol="symbol1475")]
   public dynamic class Timeline_1 extends MovieClip
   {

      public const FRAME_RATE_ADJUST:Boolean = true;

      public var bar:MovieClip;

      public const LOADER_FRAME_RATE:Number = 30;

      public var ngButton:SimpleButton;

      public var playButton:SimpleButton;

      public var movieFrameRate:Number;

      public var loadingComplete:Boolean;

      public var tankLogo:MovieClip;

      public const AUTO_PLAY:Boolean = false;

      public var initialized:Boolean;

      public function Timeline_1()
      {
         super();
         addFrameScript(0,frame1,50,frame51);
      }

      public function init() : void
      {
         if(initialized)
         {
            return;
         }
         movieFrameRate = 0;
         if(FRAME_RATE_ADJUST && Boolean(stage))
         {
            movieFrameRate = stage.frameRate;
            stage.frameRate = LOADER_FRAME_RATE;
         }
         initialized = true;
         stop();
         if(Boolean(root) && root is MovieClip)
         {
            MovieClip(root).stop();
         }
         loadingComplete = false;
         ngButton.addEventListener(MouseEvent.CLICK,ngButtonClickHandler,false,0,true);
         addEventListener(Event.ENTER_FRAME,enterFrameHandler,false,0,true);
         if(meetsVersion([9,0,28,0]))
         {
            addEventListener(Event.REMOVED_FROM_STAGE,cleanup,false,0,true);
         }
         enterFrameHandler();
      }

      public function enterFrameHandler(param1:Event = null) : void
      {
         var _loc2_:Number = NaN;
         if(!movieFrameRate && FRAME_RATE_ADJUST && Boolean(stage))
         {
            movieFrameRate = stage.frameRate;
            stage.frameRate = LOADER_FRAME_RATE;
         }
         if(!loadingComplete)
         {
            _loc2_ = 0;
            if(loaderInfo)
            {
               _loc2_ = loaderInfo.bytesLoaded / loaderInfo.bytesTotal;
            }
            if(bar)
            {
               bar.scaleX = _loc2_;
            }
            if(_loc2_ == 1)
            {
               loadingComplete = true;
               if(AUTO_PLAY)
               {
                  startMovie();
               }
               else
               {
                  gotoAndPlay("loaded");
               }
            }
         }
      }

      public function meetsVersion(param1:Array) : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         _loc2_ = String(Capabilities.version.split(" ")[1]).split(",");
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(uint(_loc2_[_loc3_]) > param1[_loc3_])
            {
               return true;
            }
            if(uint(_loc2_[_loc3_]) < param1[_loc3_])
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }

      public function playButtonClickHandler(param1:Event = null) : void
      {
         startMovie();
      }

      internal function frame1() : *
      {
         initialized = false;
         init();
      }

      public function ngButtonClickHandler(param1:Event) : void
      {
         navigateToURL(new URLRequest("http://www.newgrounds.com"),"_blank");
      }

      public function cleanup(param1:Event = null) : *
      {
         if(initialized)
         {
            ngButton.removeEventListener(MouseEvent.CLICK,ngButtonClickHandler);
            removeEventListener(Event.ENTER_FRAME,enterFrameHandler);
            if(meetsVersion([9,0,28,0]))
            {
               removeEventListener(Event.REMOVED_FROM_STAGE,cleanup);
            }
            if(movieFrameRate)
            {
               stage.frameRate = movieFrameRate;
               movieFrameRate = 0;
            }
         }
         initialized = false;
      }

      internal function frame51() : *
      {
         stop();
         if(Boolean(playButton) && !playButton.hasEventListener(MouseEvent.CLICK))
         {
            playButton.addEventListener(MouseEvent.CLICK,playButtonClickHandler,false,0,true);
         }
      }

      public function startMovie() : void
      {
         cleanup();
         if(Boolean(root) && root is MovieClip)
         {
            MovieClip(root).play();
         }
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}
