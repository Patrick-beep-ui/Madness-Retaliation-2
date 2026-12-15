package
{
   import flash.display.MovieClip;

   [Embed(source="/_assets/assets.swf", symbol="symbol619")]
   public dynamic class Char extends MovieClip
   {

      public static var engine:GameEngine;

      public var scanblock:Boolean = false;

      public var ap:uint = 0;

      public var tgtx:int;

      public var tgty:int;

      public var bloodlusted:Boolean = false;

      public var moveydone:Boolean = true;

      public var _weapon2:uint = 1;

      public var _weapon1:uint = 1;

      public var clown:Boolean = false;

      public var targetenemy:*;

      public var attacking:Boolean = false;

      public var stunned:Boolean = false;

      public var owner:uint = 0;

      public var movexdone:Boolean = true;

      public var haslisteners:Boolean = true;

      public var weapon_damage:uint = 1;

      public var weapon_range_bonus:uint = 0;

      public var hp:int = 2;

      public var id:uint = 0;

      public var moveclear:Boolean = true;

      public var weapon_ap:uint = 2;

      public var shottype:String = "triple";

      public var forcewalk:Boolean = false;

      public var walkedx:Boolean = false;

      public var ap_max:uint = 5;

      public var walkedy:Boolean = false;

      public var button:MovieClip;

      public var animating:Boolean = false;

      public var weapon_range:uint = 1;

      public var melee:Boolean = true;

      public var col:uint;

      public var ap_gain:uint = 3;

      public var armorclass:int = 0;

      public var body:MovieClip;

      public var hp_max:int = 6;

      public var feet:MovieClip;

      public var clown_hits:Array;

      public var row:uint;

      public var charclass:String = "CQB";

      public function Char()
      {
         super();
      }

      public function set armor(param1:uint) : *
      {
         var n:uint = param1;
         try
         {
            removeArmorEffects(armor);
            engine.changeArmor(this,n);
            armorEffects(n);
            if(hp <= 0)
            {
               hp = 1;
            }
         }
         catch(e:*)
         {
         }
      }

      public function armorEffects(param1:*, param2:Boolean = false) : *
      {
         switch(param1)
         {
            case 2:
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               break;
            case 3:
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               break;
            case 4:
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               break;
            case 5:
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               break;
            case 6:
               ap_gain += 1;
               break;
            case 7:
               armorclass += 3;
               hp_max += 3 * halo_mult;
               hp += 3 * halo_mult;
               break;
            case 8:
               ap_max += 2;
               break;
            case 9:
               if(!param2)
               {
                  armorclass += 2;
                  ap_max += 1;
               }
               break;
            case 10:
               armorclass += 1;
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               break;
            case 11:
               armorclass += 1;
               hp_max += 2 * halo_mult;
               hp += 2 * halo_mult;
               ap_gain += 2;
               break;
            case 12:
               armorclass += 2;
               hp_max += 4 * halo_mult;
               hp += 4 * halo_mult;
               if(param2)
               {
                  ap_max += 1;
               }
               else
               {
                  ap_gain += 1;
               }
               break;
            case 13:
               armorclass += 2;
               hp_max += 6 * halo_mult;
               hp += 6 * halo_mult;
               ap_gain += 1;
               ap_max += 3;
               break;
            case 14:
               armorclass += 2;
               hp_max += 1 * halo_mult;
               hp += 1 * halo_mult;
               ap_max += 2;
               ap_gain += 1;
               break;
            case 15:
               hp_max -= 1 * halo_mult;
               hp -= 1 * halo_mult;
               weapon_range_bonus += 1;
               if(param2)
               {
                  ap_max += 3;
               }
               else
               {
                  ap_max += 1;
               }
               break;
            case 16:
               if(param2)
               {
                  clown = true;
               }
               else
               {
                  hp_max += 12 * halo_mult;
                  hp += 12 * halo_mult;
               }
               break;
            case 17:
               if(param2)
               {
                  clown = false;
                  hp_max += 6 * halo_mult;
                  hp += 6 * halo_mult;
               }
               else
               {
                  clown = false;
                  hp_max += 12 * halo_mult;
                  hp += 12 * halo_mult;
               }
               break;
            case 18:
               if(!param2)
               {
                  hp_max += 6 * halo_mult;
                  hp += 6 * halo_mult;
                  armorclass += 2;
               }
               break;
            case 19:
               armorclass += 4;
               hp_max += 4 * halo_mult;
               hp += 4 * halo_mult;
               if(param2)
               {
                  weapon_range_bonus += 1;
               }
               break;
            case 20:
               ap_max += 4;
               ap_gain += 3;
         }
      }

      public function set weapon1(param1:uint) : *
      {
         _weapon1 = param1;
         engine.changeWeapon1(this,param1);
      }

      public function set weapon2(param1:uint) : *
      {
         _weapon2 = param1;
      }

      public function get armor() : uint
      {
         return this["body"]["armor"].currentFrame;
      }

      public function get halo_mult() : int
      {
         try
         {
            if(engine.parent["halo"] == true && owner == 0)
            {
               return 2;
            }
         }
         catch(e:*)
         {
         }
         return 1;
      }

      public function removeArmorEffects(param1:*, param2:Boolean = false) : *
      {
         switch(param1)
         {
            case 2:
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               break;
            case 3:
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               break;
            case 4:
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               break;
            case 5:
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               break;
            case 6:
               ap_gain = ap_gain - 1;
               break;
            case 7:
               armorclass -= 3;
               hp_max -= 3 * halo_mult;
               hp -= 3 * halo_mult;
               break;
            case 8:
               ap_max -= 2;
               break;
            case 9:
               if(!param2)
               {
                  armorclass -= 2;
                  ap_max = ap_max - 1;
               }
               break;
            case 10:
               armorclass = armorclass - 1;
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               break;
            case 11:
               armorclass = armorclass - 1;
               hp_max -= 2 * halo_mult;
               hp -= 2 * halo_mult;
               ap_gain -= 2;
               break;
            case 12:
               armorclass -= 2;
               hp_max -= 4 * halo_mult;
               hp -= 4 * halo_mult;
               if(param2)
               {
                  ap_max = ap_max - 1;
               }
               else
               {
                  ap_gain = ap_gain - 1;
               }
               break;
            case 13:
               armorclass -= 2;
               hp_max -= 6 * halo_mult;
               hp -= 6 * halo_mult;
               ap_gain = ap_gain - 1;
               ap_max -= 3;
               break;
            case 14:
               armorclass -= 2;
               hp_max -= 1 * halo_mult;
               hp -= 1 * halo_mult;
               ap_max -= 2;
               ap_gain = ap_gain - 1;
               break;
            case 15:
               hp_max += 1 * halo_mult;
               hp += 1 * halo_mult;
               weapon_range_bonus = weapon_range_bonus - 1;
               if(param2)
               {
                  ap_max -= 3;
               }
               else
               {
                  ap_max = ap_max - 1;
               }
               break;
            case 16:
               if(param2)
               {
                  clown = false;
               }
               else
               {
                  hp_max -= 12 * halo_mult;
                  hp -= 12 * halo_mult;
               }
               break;
            case 17:
               if(param2)
               {
                  clown = false;
                  hp_max -= 6 * halo_mult;
                  hp -= 6 * halo_mult;
               }
               else
               {
                  clown = false;
                  hp_max -= 12 * halo_mult;
                  hp -= 12 * halo_mult;
               }
               break;
            case 18:
               if(!param2)
               {
                  hp_max -= 6 * halo_mult;
                  hp -= 6 * halo_mult;
                  armorclass -= 2;
               }
               break;
            case 19:
               armorclass -= 4;
               hp_max -= 4 * halo_mult;
               hp -= 4 * halo_mult;
               if(param2)
               {
                  weapon_range_bonus = weapon_range_bonus - 1;
               }
               break;
            case 20:
               ap_max -= 4;
               ap_gain -= 3;
         }
      }

      public function get weapon1() : uint
      {
         return _weapon1;
      }

      public function get weapon2() : uint
      {
         return _weapon2;
      }

      public function set head(param1:uint) : *
      {
         var n:uint = param1;
         try
         {
            if(n != head)
            {
               removeArmorEffects(head,true);
               engine.changeHead(this,n);
               armorEffects(n,true);
               if(hp <= 0)
               {
                  hp = 1;
               }
            }
         }
         catch(e:*)
         {
         }
      }

      public function get head() : uint
      {
         return this["body"]["head"].currentFrame;
      }
   }
}
