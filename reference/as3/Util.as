package
{
   import flash.display.DisplayObject;
   import flash.filters.BitmapFilter;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;

   public class Util
   {

      public static var matrix_normal:Array = new Array();

      public static var matrix_redglow:Array = new Array();

      public static var matrix_red:Array = new Array();

      public static var matrix_dark:Array = new Array();

      matrix_normal = matrix_normal.concat([1,0,0,0,0]);
      matrix_normal = matrix_normal.concat([0,1,0,0,0]);
      matrix_normal = matrix_normal.concat([0,0,1,0,0]);
      matrix_normal = matrix_normal.concat([0,0,0,1,0]);
      matrix_redglow = matrix_redglow.concat([1.1,0,0,0,100]);
      matrix_redglow = matrix_redglow.concat([0,0.9,0,0,0]);
      matrix_redglow = matrix_redglow.concat([0,0,0.9,0,0]);
      matrix_redglow = matrix_redglow.concat([0,0,0,1,0]);
      matrix_red = matrix_red.concat([1,0,0,0,155]);
      matrix_red = matrix_red.concat([0,0,0,0,0]);
      matrix_red = matrix_red.concat([0,0,0,0,0]);
      matrix_red = matrix_red.concat([0,0,0,1,0]);
      matrix_dark = matrix_dark.concat([0.5,0,0,0,0]);
      matrix_dark = matrix_dark.concat([0,0.5,0,0,0]);
      matrix_dark = matrix_dark.concat([0,0,0.5,0,0]);
      matrix_dark = matrix_dark.concat([0,0,0,1,0]);

      public function Util()
      {
         super();
      }

      public static function getBitmapFilter() : BitmapFilter
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Number = NaN;
         _loc1_ = 16711680;
         _loc2_ = 1;
         _loc3_ = 2;
         _loc4_ = 2;
         _loc5_ = 5;
         _loc6_ = false;
         _loc7_ = false;
         _loc8_ = BitmapFilterQuality.HIGH;
         return new GlowFilter(_loc1_,_loc2_,_loc3_,_loc4_,_loc5_,_loc8_,_loc6_,_loc7_);
      }

      public static function getDistanceObjs(param1:*, param2:*) : *
      {
         return getDistance(param1.x,param1.y,param2.x,param2.y);
      }

      public static function getDistance(param1:*, param2:*, param3:*, param4:*) : *
      {
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         _loc5_ = new Point(param1,param2);
         _loc6_ = new Point(param3,param4);
         return Point.distance(_loc5_,_loc6_);
      }

      public static function getObjWithLowerProp(param1:*, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         _loc4_ = param1;
         if(param1[param3] != null)
         {
            if(param2[param3] != null)
            {
               if(param1[param3] > param2[param3])
               {
                  _loc4_ = param2;
               }
            }
         }
         else
         {
            _loc4_ = param2;
         }
         return _loc4_;
      }

      public static function numDirToCompass(param1:uint) : String
      {
         switch(param1)
         {
            case 1:
               return "SW";
            case 2:
               return "S";
            case 3:
               return "SE";
            case 4:
               return "W";
            case 5:
               return "X";
            case 6:
               return "E";
            case 7:
               return "NW";
            case 8:
               return "N";
            case 9:
               return "NE";
            default:
               return "X";
         }
      }

      public static function addFilterToMC(param1:DisplayObject, param2:Array) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:ColorMatrixFilter = null;
         var _loc5_:Array = null;
         if(param2 == null)
         {
            _loc3_ = matrix_normal;
         }
         else
         {
            _loc3_ = param2;
         }
         _loc4_ = new ColorMatrixFilter(_loc3_);
         _loc5_ = new Array();
         _loc5_.push(_loc4_);
         param1.filters = _loc5_;
      }

      public static function getObjWithHigherProp(param1:*, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         _loc4_ = param1;
         if(param1[param3] != null)
         {
            if(param2[param3] != null)
            {
               if(param1[param3] < param2[param3])
               {
                  _loc4_ = param2;
               }
            }
         }
         else
         {
            _loc4_ = param2;
         }
         return _loc4_;
      }

      public static function getSign(param1:Number) : int
      {
         if(param1 == 0)
         {
            return 0;
         }
         return param1 / Math.abs(param1);
      }

      public static function getRotation(param1:*, param2:*) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc3_ = Math.atan2(param2,param1);
         return 360 * (_loc3_ / (2 * Math.PI));
      }

      public static function radToDeg(param1:*) : *
      {
         return param1 * 180 / Math.PI;
      }

      public static function addGlowFilterToMC(param1:DisplayObject) : void
      {
         var _loc2_:BitmapFilter = null;
         var _loc3_:Array = null;
         _loc2_ = getBitmapFilter();
         _loc3_ = new Array();
         _loc3_.push(_loc2_);
         param1.filters = _loc3_;
      }

      public static function getAngleObjs(param1:*, param2:*) : Number
      {
         return getAngle(param1.x - param2.x,param1.y - param2.y);
      }

      public static function degToRad(param1:*) : *
      {
         return param1 * Math.PI / 180;
      }

      public static function removeFilterFromMC(param1:DisplayObject) : void
      {
         var _loc2_:Array = null;
         _loc2_ = new Array();
         param1.filters = _loc2_;
      }

      public static function getAngle(param1:*, param2:*) : Number
      {
         var _loc3_:Number = NaN;
         return Math.atan2(param2,param1);
      }
   }
}
