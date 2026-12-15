package com.newgrounds
{
   public class SaveGroup
   {

      public static const TYPE_SYSTEM:uint = 0;

      public static const TYPE_PRIVATE:uint = 1;

      public static const TYPE_PUBLIC:uint = 2;

      public static const TYPE_MODERATED:uint = 3;

      private var _name:String;

      private var _id:uint;

      private var _type:uint;

      private var _keys:Array;

      private var _ratings:Array;

      private var _files:Array;

      public function SaveGroup(param1:uint, param2:String, param3:uint)
      {
         super();
         this._name = param2;
         this._id = param1;
         this._type = param3;
         this._ratings = [];
         this._keys = [];
         this._files = [];
      }

      public static function createFromObject(param1:Object) : SaveGroup
      {
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc2_:SaveGroup = new SaveGroup(param1.group_id,param1.group_name,param1.group_type);
         var _loc3_:uint = 0;
         while(_loc3_ < param1.keys.length)
         {
            _loc4_ = param1.keys[_loc3_];
            _loc2_.addKey(new SaveKey(_loc4_.id,_loc4_.name,_loc4_.type));
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.ratings.length)
         {
            _loc5_ = param1.ratings[_loc3_];
            _loc2_.addRating(new SaveRating(_loc5_.id,_loc5_.name,_loc5_.float,_loc5_.min,_loc5_.max));
            _loc3_++;
         }
         return _loc2_;
      }

      public function get name() : String
      {
         return this._name;
      }

      public function get id() : uint
      {
         return this._id;
      }

      public function get type() : uint
      {
         return this._type;
      }

      public function get keys() : Array
      {
         return this._keys.concat();
      }

      public function get ratings() : Array
      {
         return this._ratings.concat();
      }

      public function addRating(param1:SaveRating) : void
      {
         this._ratings.push(param1);
      }

      public function getRatingById(param1:uint) : SaveRating
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this._ratings.length)
         {
            if(this._ratings[_loc2_].id == param1)
            {
               return this._ratings[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }

      public function getRatingByName(param1:String) : SaveRating
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this._ratings.length)
         {
            if(this._ratings[_loc2_].name == param1)
            {
               return this._ratings[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }

      public function addKey(param1:SaveKey) : void
      {
         this._keys.push(param1);
      }

      public function getKeyById(param1:uint) : SaveKey
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this._keys.length)
         {
            if(this._keys[_loc2_].id == param1)
            {
               return this._keys[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }

      public function getKeyByName(param1:String) : SaveKey
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this._keys.length)
         {
            if(this._keys[_loc2_].name == param1)
            {
               return this._keys[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }

      public function createQuery() : SaveGroupQuery
      {
         return new SaveGroupQuery(this);
      }

      public function toString() : String
      {
         return "SaveGroup { name: " + this._name + ", id: " + this._id + ", keys: " + this._keys + "}";
      }
   }
}
