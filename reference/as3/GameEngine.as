package
{
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.*;
   import flash.utils.*;

   public class GameEngine extends MovieClip
   {

      public var bloodlimit:uint = 50;

      public var equip_menu:EquipMenu;

      public var victory:Boolean = false;

      public var walkspeed:uint = 1;

      public var echar2:MovieClip;

      public var echar4:MovieClip;

      public var echar6:MovieClip;

      public var echar3:MovieClip;

      public var echar7:MovieClip;

      public var echar9:MovieClip;

      public var echar5:MovieClip;

      public var echar1:MovieClip;

      public var selectedchar:MovieClip;

      public var echar8:MovieClip;

      public var grenade_screen:MovieClip;

      public var _paused:Boolean = false;

      public var ui:MovieClip;

      public var targetenemy:MovieClip;

      public var echar10:MovieClip;

      public var echar11:MovieClip;

      public var echar12:MovieClip;

      public var selectarrow:MovieClip;

      public var focused_enemy_index:uint = 1;

      public var clownbombson:* = true;

      public var smoked:Boolean = false;

      public var playerturn:Boolean = true;

      public var victory_timer:int = 60;

      public var attackmovetarget:MovieClip;

      public var cols:uint = 11;

      public var tile_width:uint = 58;

      public var lastmouseloc:Object;

      public var pchar1:MovieClip;

      public var pchar2:MovieClip;

      public var pchar3:MovieClip;

      public var pchar4:MovieClip;

      public var lost:Boolean = false;

      public var charmoved:Boolean = true;

      public var tf_timer:int = 0;

      public var moveline:Shape;

      public var turn_delay:uint = 0;

      public var tilelight:MovieClip;

      public var audit_screen:*;

      public var bloodcount:uint = 0;

      public var dark_screen:MovieClip;

      public var targetreticle:MovieClip;

      public var tiles:Array = [];

      public var flash_screen:MovieClip;

      public var pid_screen:MovieClip;

      public var charlayer:MovieClip;

      public var trickybattle:* = false;

      public var numEnemies:uint = 0;

      public var finalphase:uint = 0;

      public var bloodreduce_mark:uint = 20;

      public var targettile:* = null;

      public var rows:uint = 6;

      public var nchar1:MovieClip;

      public var enemy_smoke:Boolean = false;

      public function GameEngine()
      {
         super();
         this.mouseEnabled = false;
         Char.engine = this;
         visible = false;
      }

      public function useMedkit() : *
      {
         var _loc1_:* = undefined;
         parent["medkit"] = parent["medkit"] - 1;
         ui.tf_medkit.text = "" + parent["medkit"];
         if(parent["supermedkit"])
         {
            selectedchar.hp = Math.min(selectedchar.hp + 16,selectedchar.hp_max);
         }
         else
         {
            selectedchar.hp = Math.min(selectedchar.hp + 8,selectedchar.hp_max);
         }
         _loc1_ = new FX_HPup();
         addChild(_loc1_);
         _loc1_.x = selectedchar.x;
         _loc1_.y = selectedchar.y;
         playSound("_SFX_Medkit");
      }

      public function finalBossPhase4() : *
      {
         removeChild(audit_screen);
         audit_screen = null;
         audit_screen = new FX_audit_screen4();
         addChild(audit_screen);
         audit_screen.x = 320;
         audit_screen.y = 240;
         setChildIndex(audit_screen,getChildIndex(charlayer));
      }

      public function finalBossPhase5() : *
      {
         var _loc1_:* = undefined;
         parent["explored"][166] = true;
         parent["countExplored"]();
         if(parent["exp_count"] >= 176)
         {
            unlockMedal("Exploration");
         }
         removeChild(audit_screen);
         audit_screen = null;
         _loc1_ = new SCREEN_Ending();
         parent.addChild(_loc1_);
         _loc1_.x = 320;
         _loc1_.y = 240;
         paused = true;
         return false;
      }

      public function hurtChar(param1:*, param2:*, param3:*, param4:*, param5:* = false, param6:* = false) : *
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         if(param1.hp <= 0)
         {
            return false;
         }
         _loc7_ = param1.armorclass;
         if(param4 == "melee" || Boolean(param1.stunned))
         {
            _loc7_ = Math.floor(_loc7_ / 2);
         }
         if(param1.armor == ITEM.HANK && param1.shottype == "melee" && Math.random() >= 0.25)
         {
            if(param1 != param2)
            {
               weaponDeflect(param1,param2,param2.weapon_damage,param2.shottype,true);
               return false;
            }
         }
         if(smoked)
         {
            if(Math.random() < 0.85)
            {
               _loc8_ = new FX_Miss();
               addChild(_loc8_);
               _loc8_.x = param1.x;
               _loc8_.y = param1.y - 70;
               return false;
            }
         }
         if(param1.head == ITEM.SAUCY && param1.owner == 1)
         {
            if(param2.weapon1 != param1.weapon1)
            {
               _loc9_ = new FX_Ineffective();
               weaponBlock(param1);
               addChild(_loc9_);
               _loc9_.x = param1.x;
               _loc9_.y = param1.y - 70;
               return false;
            }
            _loc9_ = new FX_Ouch();
            setSaucyGun(param1);
            addChild(_loc9_);
            _loc9_.x = param1.x;
            _loc9_.y = param1.y - 70;
         }
         else if(!param5 && Math.ceil(Math.random() * 12) <= _loc7_)
         {
            _loc10_ = new FX_ArmorBlocked();
            addChild(_loc10_);
            _loc10_.x = param1.x;
            _loc10_.y = param1.y - 70;
            weaponBlock(param1);
            return false;
         }
         if(Boolean(param6) && param1.head != ITEM.SAUCY)
         {
            trace("STUN CHANCE");
            if(Math.random() >= 0.25)
            {
               param1.stunned = true;
               param1.targetenemy = null;
               if(param1.owner == 0 && selectedchar == param1)
               {
                  selectNone();
               }
            }
         }
         param1.hp -= param3;
         createFloorBlood(param1);
         if(param4 != "melee" && param3 > 0)
         {
            _loc11_ = new FX_BloodSpurt();
            _loc11_.scaleX = param1.scaleX;
            addChild(_loc11_);
            _loc11_.x = param1.x;
            _loc11_.y = param1.y - 70;
         }
         if(param1.hp <= 0)
         {
            if(param1 == targetenemy)
            {
               targetenemy = null;
            }
            if(param1.owner == 1)
            {
               if(param1.head == ITEM.TAC && param1.owner == 1)
               {
                  itemGet(param1,-15);
                  itemGet(param1,15);
               }
               else if(param1.armor == ITEM.WHITE && param1.owner == 1 && Math.random() >= 0.25)
               {
                  itemGet(param1);
               }
               else if((param1.armor == ITEM.WHITE || param1.head == ITEM.ATP) && param1.owner == 1 && Math.random() >= 0.5)
               {
                  itemGet(param1);
               }
               if(param1.head == ITEM.CLOWN && Boolean(clownbombson))
               {
                  if(param1.armor == ITEM.SAUCY)
                  {
                     clownBombEffect(param1);
                  }
                  else if(param1.armor == ITEM.TRICKY)
                  {
                     clownZombifyEffect(param1);
                  }
                  else if(param1.armor == ITEM.WHITE)
                  {
                     clownStunEffect(param1);
                  }
               }
               else
               {
                  if(param1.head == ITEM.JESUS)
                  {
                     jesusEffect(param1);
                     return true;
                  }
                  if(param1.head == ITEM.TRICKY)
                  {
                     trickyEffect(param1,param2,param4);
                     return true;
                  }
                  param1.feet.visible = false;
                  param1.body.gotoAndPlay("death_" + param4);
               }
               checkForWin();
            }
            else if(param1.owner == 0)
            {
               param1.feet.visible = false;
               param1.body.gotoAndPlay("death_" + param4);
               if(param1 == selectedchar)
               {
                  selectNone();
               }
               if(param1.head == ITEM.CLOWN)
               {
                  clownBombEffect(param1);
               }
               checkForLose();
            }
            return true;
         }
         if(param1.head == ITEM.HANK)
         {
            hankDodge(param1,param2);
         }
         else if(param2.head == ITEM.SANFORD && param2.weapon1 == ITEM.oHOOK && param2.owner != param1.owner)
         {
            _loc12_ = Math.round(param2.scaleX);
            if(Math.abs(param2.scaleX) <= 1)
            {
               _loc12_ *= 2;
            }
            if(checkTileAvail(param1.col - _loc12_,param2.row))
            {
               placeCharOnTile(param1,param1.col - _loc12_,param2.row);
            }
            param1.animating = true;
            param1.body.gotoAndPlay("hurt");
            param1.stunned = true;
         }
         else
         {
            param1.animating = true;
            param1.body.gotoAndPlay("hurt");
         }
         return false;
      }

      public function createCharLayer() : *
      {
         charlayer = new MovieClip();
         addChild(charlayer);
      }

      public function finalBossPhase0() : *
      {
         trace("PHASE 0: LEET CREW & ATP");
         placeCharOnTile(echar1,1,4);
         placeCharOnTile(echar2,1,2);
         placeCharOnTile(echar3,9,4);
         placeCharOnTile(echar4,9,2);
         placeCharOnTile(echar5,0,5);
         placeCharOnTile(echar6,10,5);
         correctPlacement(echar1,20,"drop");
         correctPlacement(echar2,20,"drop");
         correctPlacement(echar3,20,"drop");
         correctPlacement(echar4,20,"drop");
         correctPlacement(echar5,32,"drop");
         correctPlacement(echar6,32,"drop");
         focused_enemy_index = 1;
         echar1.scaleX = 1;
         echar2.scaleX = 1;
         echar5.scaleX = 1;
         echar3.scaleX = -1;
         echar4.scaleX = -1;
         echar6.scaleX = -1;
         paused = false;
      }

      public function finalBossPhase3() : *
      {
         removeChild(audit_screen);
         audit_screen = null;
         audit_screen = new FX_audit_screen3();
         addChild(audit_screen);
         audit_screen.x = 320;
         audit_screen.y = 240;
         setChildIndex(audit_screen,getChildIndex(charlayer));
      }

      public function zapOneEnemy() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:uint = 0;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _loc1_ = Math.floor(Math.random() * numEnemies);
         _loc2_ = 0;
         while(_loc2_ < numEnemies)
         {
            _loc3_ = this["echar" + (_loc1_ + 1)];
            if(_loc3_ is Char && _loc3_.hp > 0)
            {
               _loc4_ = hurtChar(_loc3_,_loc3_,24,"zap",true,false);
               if(!_loc4_)
               {
                  _loc5_ = new FX_ResurrectBolt();
                  _loc5_.x = _loc3_.x;
                  _loc5_.y = _loc3_.y;
                  addChild(_loc5_);
               }
               return true;
            }
            _loc2_++;
            _loc1_ = (_loc1_ + 1) % numEnemies;
         }
         return false;
      }

      public function startFinalBattle() : *
      {
         paused = false;
         walkspeed = 1;
         finalBossPhase0();
         victory = false;
         victory_timer = 60;
         playerturn = false;
         parent["locker"].mouseEnabled = false;
         parent["nav"].visible = false;
      }

      public function useSmokeGrenade() : *
      {
         parent["smoke"] = parent["smoke"] - 1;
         ui.tf_smoke.text = "" + parent["smoke"];
         smoked = true;
         grenade_screen = new SCREEN_Smoke();
         addChild(grenade_screen);
         setChildIndex(grenade_screen,getChildIndex(ui));
         playSound("_SFX_GrenadeSmoke");
      }

      public function mouseOverChar(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(equip_menu.visible || victory)
         {
            return false;
         }
         if(playerturn)
         {
            _loc2_ = param1.currentTarget;
            if(_loc2_.alpha < 1 || _loc2_.hp <= 0)
            {
               return false;
            }
            if(_loc2_.owner == 1 && selectedchar != null)
            {
               targetenemy = _loc2_;
               if(_loc2_.scanblock)
               {
                  targetreticle.tf.text = "\n\n? ? ?";
               }
               else if(parent["advanced_tac"])
               {
                  targetreticle.tf.text = "Class:" + targetenemy.charclass + "\nHP:" + targetenemy.hp + " / AC:" + targetenemy.armorclass + "\n AP:" + targetenemy.ap + "(+" + targetenemy.ap_gain + ")";
               }
               else
               {
                  targetreticle.tf.text = "\n\nHP:" + targetenemy.hp + " / AC:" + targetenemy.armorclass;
               }
            }
         }
      }

      public function getMouseColRow() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = Math.floor(mouseX / tile_width);
         _loc2_ = Math.floor((mouseY - 240) / 20);
         return {
            "col":_loc1_,
            "row":_loc2_
         };
      }

      public function unlockMedal(param1:*) : *
      {
         parent["unlockMedal"](param1);
      }

      public function allCharsAlpha(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = 0;
         while(_loc2_ < charlayer.numChildren)
         {
            charlayer.getChildAt(_loc2_).alpha = param1;
            if(charlayer.getChildAt(_loc2_) == selectedchar)
            {
               selectedchar.mouseEnabled = false;
            }
            else if(param1 == 1)
            {
               MovieClip(charlayer.getChildAt(_loc2_)).mouseEnabled = true;
            }
            else
            {
               MovieClip(charlayer.getChildAt(_loc2_)).mouseEnabled = false;
            }
            _loc2_++;
         }
      }

      public function clickedChar(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(equip_menu.visible || victory && victory_timer > 0 || paused)
         {
            return false;
         }
         if(playerturn)
         {
            _loc2_ = param1.currentTarget;
            if(_loc2_ is Char && _loc2_.alpha == 1 && !_loc2_.animating)
            {
               if(_loc2_.owner == 0)
               {
                  if(_loc2_ == selectedchar && victory_timer <= 0)
                  {
                     gotoEquipMenu();
                  }
                  else
                  {
                     switchSelected(_loc2_);
                  }
               }
               else if(_loc2_.owner == 1)
               {
                  if(selectedchar != null)
                  {
                     targettile = null;
                     shootEnemy(selectedchar,_loc2_);
                  }
               }
            }
         }
      }

      public function getCharOnTile(param1:*, param2:*) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:Char = null;
         if(param1 < 0 || param1 >= cols || param2 < 0 || param2 >= rows)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < charlayer.numChildren)
         {
            _loc4_ = Char(charlayer.getChildAt(_loc3_));
            if(_loc4_.hp > 0 && _loc4_.col == param1 && _loc4_.row == param2)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return false;
      }

      public function setWeaponStats(param1:*, param2:*) : *
      {
         param1.weapon_ap = 2;
         if(param2 > 9)
         {
            param1.melee = false;
            if(param2 >= 17)
            {
               param1.shottype = "burst";
               param1.weapon_ap = 3;
               if(param2 >= 19)
               {
                  if(param1.charclass == "Heavy" || param1.armor == ITEM.JESUS)
                  {
                     param1.weapon_ap = 2;
                  }
               }
               else if(param1.charclass == "Assault")
               {
                  param1.weapon_ap = 2;
               }
            }
            else if(param2 >= 14)
            {
               param1.shottype = "shotgun";
               param1.weapon_ap = 3;
               if(param2 == 16)
               {
                  param1.weapon_ap = 2;
               }
               if(param1.charclass == "Heavy" || param1.armor == ITEM.JESUS)
               {
                  --param1.weapon_ap;
               }
            }
            else
            {
               param1.shottype = "triple";
               if(param1.charclass == "CQB" || param1.charclass == "Assault")
               {
                  param1.weapon_ap = 1;
               }
            }
         }
         else
         {
            param1.melee = true;
            param1.shottype = "melee";
            if(param1.charclass == "CQB")
            {
               param1.weapon_ap = 1;
            }
         }
         switch(param2)
         {
            case 1:
               param1.weapon_range = 1;
               param1.weapon_damage = 3;
               break;
            case 2:
               param1.weapon_range = 1;
               param1.weapon_damage = 3;
               break;
            case 3:
               param1.weapon_range = 1;
               param1.weapon_damage = 4;
               break;
            case 4:
               param1.weapon_range = 1;
               param1.weapon_damage = 5;
               break;
            case 5:
               param1.weapon_range = 2;
               param1.weapon_damage = 4;
               break;
            case 6:
               param1.weapon_ap = 2;
               param1.weapon_range = 1;
               param1.weapon_damage = 8;
               break;
            case 7:
               param1.weapon_ap = 2;
               param1.weapon_range = 3;
               param1.weapon_damage = 8;
               break;
            case 8:
               param1.weapon_ap = 3;
               param1.weapon_range = 2;
               param1.weapon_damage = 12;
               break;
            case 9:
               param1.weapon_range = 8;
               param1.weapon_damage = 4;
               param1.weapon_ap = 2;
               break;
            case 10:
               param1.weapon_range = 4;
               param1.weapon_damage = 2;
               break;
            case 11:
               param1.weapon_range = 4;
               param1.weapon_damage = 3;
               break;
            case 12:
               param1.weapon_range = 4;
               param1.weapon_damage = 4;
               break;
            case 13:
               param1.weapon_range = 4;
               param1.weapon_damage = 4;
               break;
            case 14:
               param1.weapon_range = 3;
               param1.weapon_damage = 8;
               break;
            case 15:
               param1.weapon_range = 4;
               param1.weapon_damage = 6;
               break;
            case 16:
               param1.weapon_range = 4;
               param1.weapon_damage = 4;
               break;
            case 17:
               param1.weapon_range = 6;
               param1.weapon_damage = 6;
               if(Boolean(parent["jhp"]) && param1.owner == 0)
               {
                  param1.weapon_damage += 2;
               }
               break;
            case 18:
               param1.weapon_range = 7;
               param1.weapon_damage = 5;
               if(Boolean(parent["jhp"]) && param1.owner == 0)
               {
                  param1.weapon_damage += 2;
               }
               break;
            case 19:
               param1.weapon_range = 7;
               param1.weapon_damage = 5;
               break;
            case 20:
               param1.weapon_range = 6;
               param1.weapon_damage = 12;
               break;
            case 21:
               param1.weapon_range = 5;
               param1.weapon_damage = 16;
         }
         if(param1.shottype != "melee")
         {
            param1.weapon_range += param1.weapon_range_bonus;
         }
      }

      public function dispose() : *
      {
         var n:* = undefined;
         var r:* = undefined;
         var char:* = undefined;
         var c:* = undefined;
         stop();
         removeEventListener(Event.ENTER_FRAME,frameFunc);
         stage.removeEventListener(MouseEvent.MOUSE_UP,mouseFunc);
         ui.w2.removeEventListener(MouseEvent.CLICK,clickedSwapButton);
         ui.options.removeEventListener(MouseEvent.CLICK,showOptions);
         ui.btn_togglequality.removeEventListener(MouseEvent.CLICK,toggleQuality);
         ui.endturn.removeEventListener(MouseEvent.CLICK,endPlayerTurn);
         ui.saveload.removeEventListener(MouseEvent.CLICK,showSaveMenu);
         ui.medkit.removeEventListener(MouseEvent.CLICK,clickedMedkit);
         ui.supermedkit.removeEventListener(MouseEvent.CLICK,clickedMedkit);
         ui.smoke.removeEventListener(MouseEvent.CLICK,clickedSmokeGrenade);
         ui.flashbang.removeEventListener(MouseEvent.CLICK,clickedFlashbang);
         ui.pid.removeEventListener(MouseEvent.CLICK,clickedPID);
         ui.halo.removeEventListener(MouseEvent.CLICK,clickedHalo);
         n = charlayer.numChildren - 1;
         while(n >= 0)
         {
            try
            {
               char = charlayer.getChildAt(n);
               char.removeEventListener(MouseEvent.CLICK,clickedChar);
               char.removeEventListener(MouseEvent.MOUSE_OVER,mouseOverChar);
               char.removeEventListener(MouseEvent.MOUSE_OUT,mouseOutChar);
            }
            catch(e:*)
            {
            }
            charlayer.removeChild(charlayer.getChildAt(n));
            n--;
         }
         removeChild(charlayer);
         for(r in tiles)
         {
            for(c in tiles[r])
            {
               removeChild(tiles[r][c]);
            }
            tiles[r] = null;
         }
         tiles = null;
      }

      public function trickyTrain(param1:*, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _loc4_ = new FX_TrickyRails();
         addChild(_loc4_);
         _loc4_.y = param1.y;
         _loc4_.x = 320;
         setChildIndex(_loc4_,getChildIndex(charlayer));
         _loc5_ = new SCREEN_Train();
         addChild(_loc5_);
         _loc5_.y = param1.y;
         _loc5_.x = 320;
         _loc5_.clown = param1;
         _loc5_.playerchar = param2;
         param1.feet.visible = false;
         param1.body.gotoAndPlay(param3);
         param1.animating = true;
         param1.hp = 5;
         if(param1.weapon1 == ITEM.oM60)
         {
            param1.weapon1 = param1.weapon2 = ITEM.oWARNING;
         }
         else if(param1.weapon1 == ITEM.oWARNING)
         {
            param1.weapon1 = param1.weapon2 = ITEM.oSAWNOFF;
         }
         else
         {
            param1.weapon1 = param1.weapon2 = ITEM.oM60;
         }
      }

      public function finalBossPhase4_respawn() : *
      {
         trace("PHASE 3: CLONES");
         useEnemySmokeGrenade();
         placeCharOnTile(echar9,1,2);
         placeCharOnTile(echar10,2,4);
         placeCharOnTile(echar11,4,3);
         correctPlacement(echar9,24,"drop");
         correctPlacement(echar10,12,"drop");
         correctPlacement(echar11,48,"dodge");
         paused = false;
      }

      public function clickedSwapButton(param1:*) : *
      {
         if(equip_menu.visible || victory && victory_timer > 0)
         {
            return false;
         }
         if(playerturn && selectedchar != null)
         {
            swapWeapons(selectedchar);
         }
      }

      public function repositionEnemyToSides() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 0;
         while(_loc1_ < charlayer.numChildren)
         {
            _loc2_ = charlayer.getChildAt(_loc1_);
            if(_loc2_.owner == 1)
            {
               if(_loc2_.col < 8)
               {
                  if(_loc2_.col > 3)
                  {
                     placeCharOnTile(_loc2_,10 - _loc2_.col - 3,_loc2_.row);
                     _loc2_.scaleX = -1 * _loc2_.scaleX;
                  }
               }
            }
            _loc1_++;
         }
      }

      public function acquireHalo() : *
      {
         var _loc1_:* = undefined;
         if(parent["halo"])
         {
            return false;
         }
         parent["halo"] = true;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            this["pchar" + _loc1_].hp_max *= 2;
            this["pchar" + _loc1_].hp *= 2;
            parent["player_chardata"][_loc1_ - 1].abshp = Math.max(1,this["pchar" + _loc1_].hp);
            _loc1_++;
         }
      }

      public function set tipsenabled(param1:Boolean) : *
      {
         parent["tipsenabled"] = param1;
      }

      public function hideline() : *
      {
         moveline.graphics.clear();
         moveline.visible = false;
         tilelight.visible = false;
      }

      public function playSound(param1:*) : *
      {
         parent["playSound"](param1);
      }

      public function snapSelectArrow() : *
      {
         if(selectedchar is Char)
         {
            if(selectarrow.x != selectedchar.x || selectarrow.y != selectedchar.y)
            {
               selectarrow.visible = true;
               selectarrow.scaleX = selectedchar.scaleX;
               selectarrow.x = selectedchar.x;
               selectarrow.y = selectedchar.y - 100;
            }
         }
         else
         {
            selectarrow.visible = false;
         }
      }

      public function exitLeft() : *
      {
         var _loc1_:* = undefined;
         orderCharToTile(pchar1,pchar1.col - 3,pchar1.row);
         orderCharToTile(pchar2,pchar2.col - 3,pchar2.row);
         orderCharToTile(pchar3,pchar3.col - 3,pchar3.row);
         orderCharToTile(pchar4,pchar4.col - 3,pchar4.row);
         _loc1_ = new SCREEN_Wipe();
         _loc1_.x = 320;
         _loc1_.y = 240;
         _loc1_.scaleX = -1;
         addChild(_loc1_);
      }

      public function exitUp() : *
      {
         var _loc1_:* = undefined;
         pchar1.scaleX = Math.abs(pchar1.scaleX);
         pchar2.scaleX = Math.abs(pchar2.scaleX);
         pchar3.scaleX = -Math.abs(pchar3.scaleX);
         pchar4.scaleX = -Math.abs(pchar4.scaleX);
         orderCharToTile(pchar1,pchar1.col + 1,pchar1.row - 2);
         orderCharToTile(pchar2,pchar2.col,pchar2.row - 2);
         orderCharToTile(pchar3,pchar3.col,pchar3.row - 2);
         orderCharToTile(pchar4,pchar4.col - 1,pchar4.row - 2);
         _loc1_ = new SCREEN_WipeVert();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
      }

      public function key3RoomBattleStart() : *
      {
         paused = false;
         echar1.visible = true;
         echar2.visible = true;
         echar3.visible = true;
         echar4.visible = true;
         echar1.body.gotoAndPlay(696);
         echar2.body.gotoAndPlay(692);
         echar3.body.gotoAndPlay(690);
         echar4.body.gotoAndPlay(694);
      }

      public function endPlayerTurn(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(paused)
         {
            return false;
         }
         if(playerturn)
         {
            ui.endturn.visible = false;
            ui.w1.visible = false;
            ui.w2.visible = false;
            playerturn = false;
            selectNone();
            focused_enemy_index = 1;
            _loc2_ = 1;
            while(_loc2_ <= 4)
            {
               this["pchar" + _loc2_].stunned = false;
               _loc2_++;
            }
            if(enemy_smoke)
            {
               trace("try exiting enemy smoke",grenade_screen);
               if(grenade_screen != null)
               {
                  grenade_screen.gotoAndPlay("exit");
                  trace("SUCCESS exiting enemy smoke");
               }
               smoked = false;
               enemy_smoke = false;
            }
         }
      }

      public function jesusEffect(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         _loc2_ = 1;
         while(_loc2_ <= numEnemies)
         {
            if(this["echar" + _loc2_].hp > 0)
            {
               _loc3_ = new SCREEN_20FrameDelay();
               addChild(_loc3_);
               param1.hp = this["echar" + _loc2_].hp;
               param1.body.gotoAndPlay("empower");
               param1.animating = true;
               _loc5_ = new FX_HPup();
               addChild(_loc5_);
               _loc5_.x = param1.x;
               _loc5_.y = param1.y;
               hurtChar(this["echar" + _loc2_],param1,100,"zap",true);
               trace(param1.hp);
               return true;
            }
            trace("jesusEffect() ENEMY NOT VIABLE",_loc2_);
            _loc2_++;
         }
         if(param1.weapon1 == ITEM.o316)
         {
            _loc3_ = new SCREEN_JesusTeleport();
            _loc3_.char = param1;
            addChild(_loc3_);
            paused = true;
            param1.hp = 10;
            param1.weapon1 = ITEM.oSW500;
            param1.weapon2 = ITEM.oSW500;
            param1.feet.visible = false;
            param1.visible = false;
            if(getCharOnTile(0,3) != false)
            {
               _loc6_ = getCharOnTile(0,3);
               hurtChar(_loc6_,param1,_loc6_.hp_max,"zap",true);
               _loc6_.visible = false;
               selectNone();
            }
            placeCharOnTile(param1,0,3);
            param1.body.gotoAndPlay("teleported");
            param1.animating = true;
            _loc2_ = 1;
            while(_loc2_ <= numEnemies)
            {
               if(this["echar" + _loc2_].hp <= 0)
               {
                  if(getCharOnTile(2 + _loc2_ % 2,_loc2_ % 6) == false)
                  {
                     placeCharOnTile(this["echar" + _loc2_],2 + _loc2_ % 2,_loc2_ % 6);
                     resurrectChar(this["echar" + _loc2_]);
                     this["echar" + _loc2_].weapon1 = 1;
                     this["echar" + _loc2_].weapon2 = 1;
                     this["echar" + _loc2_].head = ITEM.ZOMBIE;
                     this["echar" + _loc2_].charclass = "CQB";
                     this["echar" + _loc2_].hp = 6;
                  }
               }
               _loc2_++;
            }
            return true;
         }
         param1.feet.visible = false;
         param1.body.gotoAndPlay("death_zap");
         _loc4_ = new SCREEN_JesusExit();
         addChild(_loc4_);
         acquireHalo();
      }

      public function useFlashbang() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         parent["flashbang"] = parent["flashbang"] - 1;
         ui.tf_flashbang.text = "" + parent["flashbang"];
         flash_screen = new SCREEN_Flash();
         addChild(flash_screen);
         setChildIndex(flash_screen,getChildIndex(ui));
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            if(this["echar" + _loc1_].hp > 0)
            {
               _loc2_ = false;
               if(this["echar" + _loc1_].head == ITEM.SAUCY)
               {
                  _loc2_ = true;
               }
               if(this["echar" + _loc1_].head == ITEM.HANK)
               {
                  _loc2_ = true;
               }
               if(this["echar" + _loc1_].head == ITEM.SANFORD)
               {
                  _loc2_ = true;
               }
               if(_loc2_)
               {
                  _loc3_ = new FX_Ineffective();
                  weaponBlock(this["echar" + _loc1_]);
                  addChild(_loc3_);
                  _loc3_.x = this["echar" + _loc1_].x;
                  _loc3_.y = this["echar" + _loc1_].y - 70;
               }
               else
               {
                  this["echar" + _loc1_].body.gotoAndPlay(640 + Math.ceil(Math.random() * 39));
                  this["echar" + _loc1_].stunned = true;
               }
            }
            _loc1_++;
         }
         playSound("_SFX_GrenadeFlash");
      }

      public function set paused(param1:Boolean) : *
      {
         hideAlert();
         _paused = param1;
      }

      public function orderSelectedToMove() : *
      {
         if(selectedchar == null)
         {
            return false;
         }
         if(checkTileAvail(targettile.col,targettile.row))
         {
            if(orderCharToTile(selectedchar,targettile.col,targettile.row) == true)
            {
               ui.ap.text = selectedchar.ap;
               targettile = null;
            }
         }
      }

      public function getClosestCharTo(param1:*, param2:String, param3:* = true) : *
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         _loc4_ = null;
         _loc5_ = null;
         _loc6_ = 11;
         _loc7_ = 4;
         if(param2 == "echar")
         {
            _loc7_ = numEnemies;
         }
         _loc8_ = 1;
         while(_loc8_ <= _loc7_)
         {
            _loc9_ = this[param2 + _loc8_];
            if(_loc9_.hp > 0)
            {
               _loc10_ = Math.abs(param1.col - _loc9_.col);
               if(_loc10_ == 0)
               {
                  _loc5_ = _loc9_;
               }
               else if(_loc10_ < _loc6_)
               {
                  _loc4_ = _loc9_;
                  _loc6_ = _loc10_;
               }
               else if(_loc10_ == _loc6_ && Boolean(param3))
               {
                  if(_loc4_.row != param1.row)
                  {
                     if(Math.random() > 0.5)
                     {
                        _loc4_ = _loc9_;
                        _loc6_ = _loc10_;
                     }
                  }
               }
            }
            _loc8_++;
         }
         if(_loc5_ != null && (_loc4_ == null || _loc4_ != null && _loc6_ > 1))
         {
            return _loc5_;
         }
         return _loc4_;
      }

      public function syncUI() : *
      {
         var _loc1_:* = undefined;
         if(tf_timer > 0)
         {
            var _loc3_:int = int(tf_timer - 1);
            tf_timer = _loc3_;
            if(tf_timer == 0)
            {
               ui.tf.visible = false;
               ui.tfbg.visible = false;
               ui.tf_movetip.visible = false;
            }
         }
         if(selectedchar != null)
         {
            ui.w1.gotoAndStop(selectedchar.weapon1);
            ui.w2.gotoAndStop(selectedchar.weapon2);
            ui.w1.jhp.visible = parent["jhp"] && (selectedchar.weapon1 == ITEM.oMP5 || selectedchar.weapon1 == ITEM.oINGRAM);
            ui.w2.jhp.visible = parent["jhp"] && (selectedchar.weapon2 == ITEM.oMP5 || selectedchar.weapon2 == ITEM.oINGRAM);
            ui.ap.text = Math.min(selectedchar.ap,selectedchar.ap_max);
            ui.tf_weapon.text = "AP: " + selectedchar.weapon_ap + " | DMG: " + selectedchar.weapon_damage + " | RNG: " + selectedchar.weapon_range;
         }
         else
         {
            ui.ap.text = "";
            ui.tf_weapon.text = "";
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            if(this["pchar" + _loc1_].hp > 0)
            {
               ui["b" + _loc1_].tf_ap.text = Math.min(this["pchar" + _loc1_].ap,this["pchar" + _loc1_].ap_max);
               ui["b" + _loc1_].tf_hp.text = this["pchar" + _loc1_].hp + "/" + this["pchar" + _loc1_].hp_max;
            }
            else
            {
               ui["b" + _loc1_].visible = false;
            }
            _loc1_++;
         }
      }

      public function createFloor() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc1_ = 0;
         while(_loc1_ < rows)
         {
            tiles[_loc1_] = [];
            _loc2_ = 0;
            while(_loc2_ < cols)
            {
               _loc3_ = new Tile();
               _loc3_.x = _loc2_ * tile_width;
               _loc3_.y = 240 + _loc1_ * 20;
               addChild(_loc3_);
               tiles[_loc1_][_loc2_] = _loc3_;
               _loc2_++;
            }
            _loc1_++;
         }
      }

      public function setSaucyGun(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = getRandomPlayerGun();
         if(_loc2_ != false)
         {
            setBothWeapons(param1,_loc2_);
         }
      }

      public function getClosestPlayerCharTo(param1:*, param2:* = true) : *
      {
         var _loc3_:* = undefined;
         return getClosestCharTo(param1,"pchar",param2);
      }

      public function key3RoomBattle() : *
      {
         var _loc1_:* = undefined;
         paused = true;
         echar1.animating = true;
         echar2.animating = true;
         echar3.animating = true;
         echar4.animating = true;
         focused_enemy_index = 5;
         placeCharOnTile(echar1,3 - 1,2 - 1);
         placeCharOnTile(echar2,4 - 3,4 + 1);
         placeCharOnTile(echar3,6 + 3,4 + 1);
         placeCharOnTile(echar4,7 + 1,2 - 1);
         resurrectChar(echar1,false,64);
         resurrectChar(echar2,false,64);
         resurrectChar(echar3,false,64);
         resurrectChar(echar4,false,64);
         echar1.scaleX = Math.abs(echar1.scaleX);
         echar2.scaleX = Math.abs(echar2.scaleX);
         echar3.scaleX = -Math.abs(echar3.scaleX);
         echar4.scaleX = -Math.abs(echar4.scaleX);
         victory = false;
         victory_timer = 60;
         playerturn = false;
         parent["locker"].mouseEnabled = false;
         parent["nav"].visible = false;
         _loc1_ = new SCREEN_ZombieDrop();
         addChild(_loc1_);
      }

      public function PIDrevive() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = this["pchar" + _loc1_];
            if(_loc2_.hp <= 0 && parent["pid_energy"] > 0)
            {
               parent["pid_energy"] = parent["pid_energy"] - 1;
               resurrectChar(_loc2_);
               _loc2_.ap = 0;
               selectNone();
            }
            _loc1_++;
         }
         updateItemUI();
      }

      public function faceCharToTarget(param1:*) : *
      {
         if(param1.targetenemy != null)
         {
            if(param1.x < param1.targetenemy.x)
            {
               param1.scaleX = Math.abs(param1.scaleX);
            }
            else
            {
               param1.scaleX = -Math.abs(param1.scaleX);
            }
         }
      }

      public function createMoveLine() : *
      {
         moveline = new Shape();
         addChild(moveline);
         tilelight = new TileLight();
         tilelight.mouseEnabled = false;
         tilelight.visible = false;
         addChild(tilelight);
      }

      public function showAlert(param1:*, param2:*) : *
      {
         if(!playerturn)
         {
            return false;
         }
         if(ui.tf.text != param1)
         {
            ui.tf.text = param1;
            ui.tf.visible = true;
            ui.tfbg.visible = true;
            tf_timer = param2;
         }
      }

      public function placeCharOnTile(param1:*, param2:*, param3:*) : *
      {
         var char:* = param1;
         var c:* = param2;
         var r:* = param3;
         try
         {
            char.x = tiles[r][c].x + tile_width / 2;
            char.y = tiles[r][c].y + 10;
            char.tgtx = char.x;
            char.tgty = char.y;
            char.col = c;
            char.row = r;
            charmoved = true;
         }
         catch(e:*)
         {
            trace("placeCharOnTile()",e);
         }
      }

      public function createUI() : *
      {
         selectarrow = new SelectedArrow();
         selectarrow.mouseEnabled = false;
         selectarrow.x = -1000;
         addChild(selectarrow);
         targetreticle = new TargetReticle();
         targetreticle.mouseEnabled = false;
         targetreticle.x = -1000;
         addChild(targetreticle);
         if(parent["tac"] == true)
         {
            targetreticle.gotoAndStop(2);
         }
         else
         {
            targetreticle.tf.visible = false;
         }
         ui = new UI();
         addChild(ui);
         ui.tf_equiptip.visible = false;
         ui.tf_movetip.visible = false;
         ui.tfbg.visible = false;
         ui.tf.visible = false;
         ui.options.addEventListener(MouseEvent.CLICK,showOptions);
         ui.btn_togglequality.addEventListener(MouseEvent.CLICK,toggleQuality);
         ui.endturn.addEventListener(MouseEvent.CLICK,endPlayerTurn);
         ui.saveload.visible = false;
         ui.saveload.addEventListener(MouseEvent.CLICK,showSaveMenu);
         formatShortcutButton(ui.b1);
         formatShortcutButton(ui.b2);
         formatShortcutButton(ui.b3);
         formatShortcutButton(ui.b4);
         ui.w2.addEventListener(MouseEvent.CLICK,clickedSwapButton);
         ui.w2.buttonMode = true;
         ui.tf_quality.text = "TOGGLE QUALITY:" + stage.quality;
         updateItemUI();
         ui.medkit.addEventListener(MouseEvent.CLICK,clickedMedkit);
         ui.supermedkit.addEventListener(MouseEvent.CLICK,clickedMedkit);
         ui.smoke.addEventListener(MouseEvent.CLICK,clickedSmokeGrenade);
         ui.flashbang.addEventListener(MouseEvent.CLICK,clickedFlashbang);
         ui.pid.addEventListener(MouseEvent.CLICK,clickedPID);
         ui.halo.addEventListener(MouseEvent.CLICK,clickedHalo);
      }

      public function clickedSmokeGrenade(param1:*) : *
      {
         if(!playerturn || victory || grenade_screen != null || smoked || paused)
         {
            return false;
         }
         if(parent["smoke"] <= 0)
         {
            return false;
         }
         useSmokeGrenade();
      }

      public function refillEnemyAP() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            if(this["echar" + _loc1_] is Char)
            {
               this["echar" + _loc1_].ap = Math.min(this["echar" + _loc1_].ap_max,this["echar" + _loc1_].ap + this["echar" + _loc1_].ap_gain);
            }
            _loc1_++;
         }
      }

      public function setCharData(param1:*, param2:* = "pchar") : *
      {
         var cd:* = undefined;
         var n:* = undefined;
         var owner:* = undefined;
         var newhp:* = undefined;
         var chardata:* = param1;
         var obj_prefix:* = param2;
         n = 1;
         while(n <= chardata.length)
         {
            try
            {
               cd = chardata[n - 1];
               if(this[obj_prefix + n] == null)
               {
                  owner = 1;
                  if(obj_prefix == "pchar")
                  {
                     owner = 0;
                  }
                  this[obj_prefix + n] = createChar(cd.col,cd.row,owner,n);
               }
               else
               {
                  placeCharOnTile(this[obj_prefix + n],cd.col,cd.row);
               }
               if(cd.scale != null)
               {
                  this[obj_prefix + n].scaleX *= cd.scale;
                  this[obj_prefix + n].scaleY = cd.scale;
               }
               if(Boolean(parent["halo"]) && this[obj_prefix + n].owner == 0)
               {
                  this[obj_prefix + n].hp_max *= 2;
               }
               this[obj_prefix + n].charclass = cd.charclass;
               this[obj_prefix + n].head = cd.head;
               this[obj_prefix + n].armor = cd.armor;
               this[obj_prefix + n].weapon1 = cd.weapon1;
               if(cd.weapon2 == null)
               {
                  this[obj_prefix + n].weapon2 = cd.weapon1;
               }
               else
               {
                  this[obj_prefix + n].weapon2 = cd.weapon2;
               }
               this[obj_prefix + n].hp = this[obj_prefix + n].hp_max;
               this[obj_prefix + n].ap = this[obj_prefix + n].ap_max;
               if(cd.abshp > 0)
               {
                  if(this[obj_prefix + n].owner == 0)
                  {
                     newhp = cd.abshp;
                     if(current_room != parent["prev_room"])
                     {
                        newhp += 2;
                     }
                     this[obj_prefix + n].hp = Math.min(this[obj_prefix + n].hp_max,newhp);
                     cd.abshp = this[obj_prefix + n].hp;
                  }
                  else if(this[obj_prefix + n].owner == 1)
                  {
                     this[obj_prefix + n].hp = this[obj_prefix + n].hp_max = cd.abshp;
                  }
               }
               if(obj_prefix == "pchar")
               {
                  ui["b" + n].char_tgt = this[obj_prefix + n];
                  ui["b" + n].tf_class.text = this[obj_prefix + n].charclass;
                  this[obj_prefix + n].button = ui["b" + n];
               }
               else
               {
                  if(this[obj_prefix + n].head == ITEM.TRICKY || this[obj_prefix + n].head == ITEM.SAUCY)
                  {
                     this[obj_prefix + n].scanblock = true;
                  }
                  if(this[obj_prefix + n].head == ITEM.TRICKY)
                  {
                     trickybattle = true;
                     pid_screen = new FX_pid_screen();
                     addChild(pid_screen);
                     pid_screen.x = 320;
                     pid_screen.y = 240;
                     setChildIndex(pid_screen,getChildIndex(charlayer));
                  }
                  else if(this[obj_prefix + n].head == ITEM.CLOWN)
                  {
                     if(this[obj_prefix + n].armor == ITEM.WHITE)
                     {
                        this[obj_prefix + n].body.gotoAndPlay("travolta");
                        this[obj_prefix + n].feet.visible = false;
                     }
                     else if(this[obj_prefix + n].armor == ITEM.TRICKY)
                     {
                        this[obj_prefix + n].body.gotoAndPlay("arise");
                        this[obj_prefix + n].feet.visible = false;
                     }
                     else
                     {
                        this[obj_prefix + n].body.gotoAndPlay("drop");
                     }
                     this[obj_prefix + n].animating = true;
                  }
               }
            }
            catch(e:*)
            {
            }
            n++;
         }
      }

      public function orderCharToTile(param1:*, param2:*, param3:*) : *
      {
         var col_cost:* = undefined;
         var fx:* = undefined;
         var char:* = param1;
         var c:* = param2;
         var r:* = param3;
         if(c < 0 || c >= cols || r < 0 || r >= rows)
         {
            return false;
         }
         try
         {
            col_cost = Math.abs(char.col - c);
            if(col_cost > char.ap)
            {
               showAlert("CANT MOVE. TOO FAR TO MOVE!!",30);
               return false;
            }
            if(char.head == ITEM.TRICKY || char.head == ITEM.HANK)
            {
               if((char.owner == 0 && !victory || char.owner == 1) && col_cost > 1)
               {
                  --char.ap;
                  if(char.head == ITEM.TRICKY)
                  {
                     fx = new FX_TrickyAfterImage();
                     char.body.gotoAndPlay("drop");
                  }
                  else
                  {
                     fx = new FX_HankAfterImage();
                     char.body.gotoAndPlay("dodge");
                  }
                  addChild(fx);
                  fx.scaleX = char.scaleX;
                  fx.scaleY = char.scaleY;
                  fx.x = char.x;
                  fx.y = char.y;
                  placeCharOnTile(char,c,r);
                  char.feet.visible = false;
                  char.animating = true;
                  return true;
               }
               char.ap -= col_cost;
            }
            else
            {
               char.ap -= col_cost;
            }
            char.tgtx = tiles[r][c].x + tile_width / 2;
            char.tgty = tiles[r][c].y + 10;
            char.col = c;
            char.row = r;
            char.moveclear = false;
            char.movexdone = false;
            char.moveydone = false;
            charmoved = true;
            if(char.owner == 1)
            {
               turn_delay = Math.max(turn_delay,col_cost * 10);
            }
            return true;
         }
         catch(e:*)
         {
            trace("orderCharToTile()",e);
         }
      }

      public function magnifyChar(param1:*, param2:*) : *
      {
         param1.tgtscale = param2;
         param1.addEventListener(Event.ENTER_FRAME,stepMagnify);
      }

      public function clickedMedkit(param1:*) : *
      {
         if(!victory && !playerturn || paused)
         {
            return false;
         }
         if(selectedchar == null)
         {
            return false;
         }
         if(selectedchar.hp >= selectedchar.hp_max)
         {
            return false;
         }
         if(parent["medkit"] <= 0)
         {
            return false;
         }
         useMedkit();
      }

      public function selectNone() : *
      {
         if(selectedchar is Char)
         {
            Util.removeFilterFromMC(selectedchar);
            Util.removeFilterFromMC(selectedchar.button);
            ui.w1.visible = false;
            ui.w2.visible = false;
            selectedchar = null;
            targetreticle.visible = false;
            selectarrow.visible = false;
         }
      }

      public function trickyEffect(param1:*, param2:*, param3:*) : *
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _loc4_ = "lol";
         if(param3 == "melee")
         {
            pid_screen.bar.scaleX = Math.max(0,pid_screen.bar.scaleX - 0.25);
            _loc4_ = "ow";
         }
         else
         {
            pid_screen.bar.scaleX = Math.max(0,pid_screen.bar.scaleX - 0.1);
         }
         if(pid_screen.bar.scaleX > 0)
         {
            trickyTrain(param1,param2,_loc4_);
         }
         else
         {
            param1.hp = 1;
            killAllEnemies("zap",param1);
            param1.hp = 0;
            param1.feet.visible = false;
            param1.body.gotoAndPlay("death_explode");
            pid_screen.warning.stop();
            pid_screen.warning.visible = false;
            _loc5_ = new SCREEN_TrickyExit();
            addChild(_loc5_);
         }
      }

      public function clownBomb(param1:Array) : *
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            if(param1[_loc2_] is Char && param1[_loc2_].head != ITEM.TRICKY)
            {
               hurtChar(param1[_loc2_],param1[_loc2_],32,"shotgun",true,true);
            }
         }
      }

      public function shootEnemy(param1:*, param2:*) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         var _loc11_:* = undefined;
         _loc3_ = "success";
         if(param1.animating)
         {
            return "animating";
         }
         if(param1 != null && param2.hp > 0)
         {
            if(param1.moveclear == false)
            {
               return "moving";
            }
            if(param1.targetenemy != param2)
            {
               param1.targetenemy = param2;
               attackmovetarget = null;
               tilelight.visible = false;
               faceCharToTarget(param1);
               return "switchedtarget";
            }
            faceCharToTarget(param1);
            _loc4_ = param2.row;
            _loc5_ = param1.col;
            _loc6_ = _loc5_ - param2.col;
            if(Boolean(param1.forcewalk) && param1.owner == 1)
            {
               trace("FORCEWALK for ENEMY");
               if(param2.col > param1.col)
               {
                  _loc5_ += 1;
               }
               else
               {
                  _loc5_--;
               }
               if(checkTileAvail(_loc5_,param1.row))
               {
                  orderCharToTile(param1,_loc5_,param1.row);
                  param1.forcewalk = false;
                  return "forcewalk: SAME ROW";
               }
               if(checkTileAvail(_loc5_,_loc4_))
               {
                  orderCharToTile(param1,_loc5_,_loc4_);
                  param1.forcewalk = false;
                  return "forcewalk: TARGET\'S ROW";
               }
               param1.forcewalk = false;
               return "cancel: FORCEWALK DESTINATION is BLOCKED";
            }
            if(param2.col == param1.col)
            {
               _loc5_ = param2.col - 1;
            }
            if(Math.abs(_loc6_) > param1.weapon_range)
            {
               if(param2.col >= param1.col)
               {
                  _loc5_ = param2.col - param1.weapon_range;
               }
               else
               {
                  _loc5_ = param2.col + param1.weapon_range;
               }
            }
            _loc6_ = _loc5_ - param1.col;
            if(!(param1.row != _loc4_ || param1.col != _loc5_))
            {
               if(param1.ap < param1.weapon_ap)
               {
                  showAlert("CAN\'T SHOOT.. NOT ENOUGH AP!! T.T",60);
                  return "cancel: not enough AP";
               }
               param1.ap -= param1.weapon_ap;
               if(param1.melee)
               {
                  param1.body.gotoAndPlay("slashing");
               }
               else
               {
                  param1.body.gotoAndPlay("shooting_" + param1.shottype);
               }
               showAlert("",1);
               param1.animating = true;
               if(param1.weapon1 >= 19)
               {
                  playSound("_SFX_GunRifle");
               }
               if(param1.weapon1 >= 20 || param1.weapon1 == 7)
               {
                  _loc8_ = hurtRow(param1,param2);
               }
               else if(param1.weapon1 == 6 || param1.weapon1 >= 14 && param1.weapon1 <= 16)
               {
                  if(param1.weapon1 == 6)
                  {
                     _loc8_ = hurtTrio(param1,param2,false);
                  }
                  else
                  {
                     _loc8_ = hurtTrio(param1,param2);
                  }
               }
               else if(param1.weapon1 == 17 || param1.weapon1 == 18)
               {
                  _loc9_ = false;
                  if(param1.owner == 0 && Boolean(parent["jhp"]))
                  {
                     _loc9_ = true;
                  }
                  if(param1.owner == 1 && param1.head == ITEM.ATP)
                  {
                     _loc9_ = true;
                  }
                  hurtChar(param2,param1,param1.weapon_damage,param1.shottype,false,_loc9_);
                  playSound("_SFX_GunSMG");
               }
               else if(param1.weapon1 == 8 || param1.weapon1 == 13 || param1.weapon1 == 19)
               {
                  _loc8_ = hurtChar(param2,param1,param1.weapon_damage,param1.shottype,true);
               }
               else
               {
                  _loc8_ = hurtChar(param2,param1,param1.weapon_damage,param1.shottype);
               }
               if(Boolean(param1.head == ITEM.ZOMBIE && !param1.bloodlusted) && Boolean(_loc8_) && param1.shottype == "melee")
               {
                  param1.ap = param1.ap_max;
                  param1.bloodlusted = true;
                  _loc10_ = new FX_Bloodlust();
                  _loc10_.x = param1.x;
                  _loc10_.y = param1.y;
                  addChild(_loc10_);
               }
               if(param1.weapon1 == 9)
               {
                  _loc11_ = new FX_Hookshot();
                  _loc11_.x = param2.x;
                  _loc11_.y = param2.y - 70;
                  _loc11_.scaleX = param1.scaleX;
                  addChild(_loc11_);
               }
               if(param1.targetenemy.hp <= 0)
               {
                  targetenemy = null;
                  param1.targetenemy = null;
               }
               return "success";
            }
            if(!checkTileAvail(_loc5_,_loc4_))
            {
               if(getCharOnTile(_loc5_,_loc4_).owner == param1.owner)
               {
                  _loc7_ = getCharOnTile(_loc5_,_loc4_);
                  if(param1.col == _loc5_)
                  {
                     orderCharToTile(_loc7_,_loc5_,param1.row);
                     orderCharToTile(param1,_loc5_,_loc4_);
                     tilelight.visible = false;
                     return "movingtoattack: SWITCH WITH ALLY";
                  }
                  if(_loc7_.row > 0 && Boolean(checkTileAvail(_loc7_.col,_loc7_.row - 1)))
                  {
                     orderCharToTile(_loc7_,_loc7_.col,_loc7_.row - 1);
                     showAlert("TELLING ALLY TO MOVE ASIDE",60);
                     return "movingtoattack: ALLY MOVING ASIDE";
                  }
                  if(_loc7_.row < 5 && Boolean(checkTileAvail(_loc7_.col,_loc7_.row + 1)))
                  {
                     orderCharToTile(_loc7_,_loc7_.col,_loc7_.row + 1);
                     showAlert("TELLING ALLY TO MOVE ASIDE",60);
                     return "movingtoattack: ALLY MOVING ASIDE";
                  }
                  showAlert("ATTACK LOCATION BLOCKED BY ALLY",60);
                  return "cancel: ALLY STUCK";
               }
               showAlert("OH NOES!! ATTACK LOCATION BLOCKED",60);
               if(param1.owner == 0)
               {
                  tilelight.visible = true;
                  tilelight.x = _loc5_ * tile_width + tile_width / 2;
                  tilelight.y = 250 + _loc4_ * 20;
                  _loc3_ = "suggested move: ATTACK LOCATION BLOCKED";
               }
               else if(param1.owner == 1)
               {
                  param1.forcewalk = true;
                  _loc3_ = "try forcewalk: ATTACK LOCATION BLOCKED";
               }
               return _loc3_;
            }
            if(param1.col != _loc5_)
            {
               if(attackmovetarget != param2)
               {
                  attackmovetarget = param2;
                  if(param1.owner == 0)
                  {
                     tilelight.visible = true;
                     tilelight.x = _loc5_ * tile_width + tile_width / 2;
                     tilelight.y = 250 + _loc4_ * 20;
                  }
                  if(Math.abs(_loc6_) <= param1.ap)
                  {
                     if(tipsenabled)
                     {
                        showAlert("RE-CLICK ENEMY TO GET IN RANGE (AP:" + _loc6_ + ")",90);
                     }
                     else
                     {
                        showAlert("ATTACK MOVE COST:" + _loc6_,90);
                     }
                     return "needsmove: REQUESTED RE-CLICK";
                  }
                  showAlert("ATTACK MOVE COST:" + _loc6_ + ". NOT ENOUGH AP :<",90);
                  _loc3_ = "toofar. try swap weapon or forcewalk";
                  if(param1.owner == 1)
                  {
                     param1.forcewalk = true;
                     if(Math.random() > 0.5)
                     {
                        swapWeapons(param1);
                     }
                  }
                  return _loc3_;
               }
               orderCharToTile(param1,_loc5_,_loc4_);
               attackmovetarget = null;
               tilelight.visible = false;
               return "movingtoattack: RE-CLICKED ENEMY";
            }
            orderCharToTile(param1,_loc5_,_loc4_);
            attackmovetarget = null;
            tilelight.visible = false;
         }
         return _loc3_;
      }

      public function swapWeapons(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(paused)
         {
            return false;
         }
         _loc2_ = param1.weapon1;
         param1.weapon1 = param1.weapon2;
         param1.weapon2 = _loc2_;
         ui.w1.gotoAndStop(param1.weapon1);
         ui.w2.gotoAndStop(param1.weapon2);
         parent["player_chardata"][param1.id - 1].weapon1 = param1.weapon1;
         parent["player_chardata"][param1.id - 1].weapon2 = param1.weapon2;
         if(param1.owner == 0)
         {
            playSound("_SFX_Flick");
         }
      }

      public function zapOnePlayer() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:uint = 0;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         _loc1_ = Math.floor(Math.random() * 4);
         _loc2_ = 0;
         while(!_loc4_ || _loc2_ < 4)
         {
            _loc3_ = this["pchar" + (_loc1_ + 1)];
            if(_loc3_ is Char && _loc3_.hp > 0)
            {
               _loc4_ = hurtChar(_loc3_,_loc3_,12,"zap",true,false);
               if(!_loc4_)
               {
                  _loc5_ = new FX_ResurrectBolt();
                  _loc5_.x = _loc3_.x;
                  _loc5_.y = _loc3_.y;
                  addChild(_loc5_);
               }
               return true;
            }
            _loc2_++;
            _loc1_ = (_loc1_ + 1) % 4;
         }
         return false;
      }

      public function createChar(param1:*, param2:*, param3:uint = 1, param4:* = 0, param5:* = "CQB") : *
      {
         var _loc6_:* = undefined;
         _loc6_ = new Char();
         charlayer.addChild(_loc6_);
         _loc6_.owner = param3;
         _loc6_.id = param4;
         _loc6_.charclass = param5;
         _loc6_.body.gotoAndPlay(Math.ceil(Math.random() * 60));
         placeCharOnTile(_loc6_,param1,param2);
         _loc6_.addEventListener(MouseEvent.CLICK,clickedChar);
         _loc6_.addEventListener(MouseEvent.MOUSE_OVER,mouseOverChar);
         _loc6_.addEventListener(MouseEvent.MOUSE_OUT,mouseOutChar);
         _loc6_.body.mouseEnabled = false;
         _loc6_.body.hand1.mouseEnabled = false;
         changeWeapon1(_loc6_,1);
         orderCharToTile(_loc6_,param1,param2);
         if(param1 < 5)
         {
            _loc6_.scaleX = Math.abs(_loc6_.scaleX);
         }
         else
         {
            _loc6_.scaleX = -Math.abs(_loc6_.scaleX);
         }
         if(param3 == 1)
         {
            var _loc8_:Number = numEnemies + 1;
            numEnemies = _loc8_;
         }
         return _loc6_;
      }

      public function moveChar(param1:*) : *
      {
         syncCharAnimation(param1);
         if(param1.moveclear)
         {
            return false;
         }
         charmoved = true;
         if(param1.x != param1.tgtx)
         {
            if(Math.abs(param1.x - param1.tgtx) < 5.8 * walkspeed)
            {
               param1.x = param1.tgtx;
            }
            else if(param1.x > param1.tgtx)
            {
               param1.x -= 5.8 * walkspeed;
               if(param1.targetenemy == null)
               {
                  param1.scaleX = -Math.abs(param1.scaleX);
               }
               else
               {
                  faceCharToTarget(param1);
               }
            }
            else
            {
               param1.x += 5.8 * walkspeed;
               if(param1.targetenemy == null)
               {
                  param1.scaleX = Math.abs(param1.scaleX);
               }
               else
               {
                  faceCharToTarget(param1);
               }
            }
         }
         else
         {
            param1.movexdone = true;
         }
         if(param1.y != param1.tgty)
         {
            if(param1.y > param1.tgty)
            {
               param1.y -= 4;
            }
            else
            {
               param1.y += 4;
            }
         }
         else
         {
            param1.moveydone = true;
         }
         if(Boolean(param1.movexdone) && Boolean(param1.moveydone) && !param1.moveclear)
         {
            param1.feet.gotoAndStop(1);
            param1.moveclear = true;
            faceCharToTarget(param1);
         }
         else
         {
            param1.feet.play();
         }
      }

      public function tinyMode() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            _loc2_ = this["echar" + _loc1_];
            if(_loc2_ is Char && _loc2_.hp > 0 && Math.abs(_loc2_.scaleX) > 0.5)
            {
               _loc2_.scaleX = Math.max(-0.5,Math.min(0.5,_loc2_.scaleX * 0.5));
               _loc2_.scaleY = 0.5;
               _loc2_.hp = Math.ceil(_loc2_.hp / 2);
            }
            _loc1_++;
         }
      }

      public function convertToClowns() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            _loc2_ = this["echar" + _loc1_];
            if(_loc2_ is Char && _loc2_.hp > 0 && Math.random() > 0.5)
            {
               _loc2_.head = ITEM.CLOWN;
               if(Math.random() >= 0.4)
               {
                  _loc2_.armor = ITEM.WHITE;
               }
               else if(Math.random() >= 0.5)
               {
                  _loc2_.armor = ITEM.SAUCY;
               }
               else
               {
                  _loc2_.armor = ITEM.TRICKY;
               }
            }
            _loc1_++;
         }
      }

      public function checkTileAvail(param1:*, param2:*) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(param1 < 0 || param1 >= cols || param2 < 0 || param2 >= rows)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < charlayer.numChildren)
         {
            _loc4_ = charlayer.getChildAt(_loc3_);
            if(_loc4_.col == param1 && _loc4_.row == param2)
            {
               if(_loc4_.hp > 0)
               {
                  return false;
               }
            }
            _loc3_++;
         }
         return true;
      }

      public function showSaveMenu(param1:*) : *
      {
         if(!paused)
         {
            hideAlert();
            paused = true;
            parent["showSaveMenu"]();
         }
         else if(parent["savemenu"].visible)
         {
            parent["hideSaveMenu"](param1);
         }
      }

      public function hurtTrio(param1:*, param2:*, param3:* = true) : *
      {
         var _loc4_:Boolean = false;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:* = undefined;
         _loc4_ = false;
         _loc5_ = getCharOnTile(param2.col,param2.row - 1);
         _loc6_ = getCharOnTile(param2.col,param2.row + 1);
         _loc7_ = 1;
         if(param1.col > param2.col)
         {
            _loc7_ = -1;
         }
         _loc8_ = getCharOnTile(param2.col + _loc7_,param2.row - 1);
         _loc9_ = getCharOnTile(param2.col + _loc7_,param2.row);
         _loc10_ = getCharOnTile(param2.col + _loc7_,param2.row + 1);
         if(_loc5_ is Char)
         {
            if(Boolean(param3) || _loc5_.owner != param1.owner)
            {
               if(hurtChar(_loc5_,param1,param1.weapon_damage,param1.shottype))
               {
                  _loc4_ = true;
               }
            }
         }
         if(_loc6_ is Char)
         {
            if(Boolean(param3) || _loc6_.owner != param1.owner)
            {
               if(hurtChar(_loc6_,param1,param1.weapon_damage,param1.shottype))
               {
                  _loc4_ = true;
               }
            }
         }
         if(_loc8_ is Char)
         {
            if(Boolean(param3) || _loc8_.owner != param1.owner)
            {
               if(hurtChar(_loc8_,param1,param1.weapon_damage,param1.shottype))
               {
                  _loc4_ = true;
               }
            }
         }
         if(_loc9_ is Char)
         {
            if(Boolean(param3) || _loc9_.owner != param1.owner)
            {
               if(hurtChar(_loc9_,param1,param1.weapon_damage,param1.shottype))
               {
                  _loc4_ = true;
               }
            }
         }
         if(_loc10_ is Char)
         {
            if(Boolean(param3) || _loc10_.owner != param1.owner)
            {
               if(hurtChar(_loc10_,param1,param1.weapon_damage,param1.shottype))
               {
                  _loc4_ = true;
               }
            }
         }
         if(hurtChar(param2,param1,param1.weapon_damage,param1.shottype))
         {
            _loc4_ = true;
         }
         return _loc4_;
      }

      public function clownStun() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            hurtChar(this["pchar" + _loc1_],this["pchar" + _loc1_],0,"shotgun",true,true);
            _loc1_++;
         }
      }

      public function killAllClowns() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            _loc2_ = this["echar" + _loc1_];
            if(_loc2_ is Char && _loc2_.hp > 0 && _loc2_.head == ITEM.CLOWN)
            {
               hurtChar(_loc2_,_loc2_,100,"zap",true,false);
            }
            _loc1_++;
         }
      }

      public function exitDown() : *
      {
         var _loc1_:* = undefined;
         pchar1.scaleX = Math.abs(pchar1.scaleX);
         pchar2.scaleX = Math.abs(pchar2.scaleX);
         pchar3.scaleX = -Math.abs(pchar3.scaleX);
         pchar4.scaleX = -Math.abs(pchar4.scaleX);
         orderCharToTile(pchar1,pchar1.col,pchar1.row + 3);
         orderCharToTile(pchar2,pchar2.col,pchar2.row + 3);
         orderCharToTile(pchar3,pchar3.col,pchar3.row + 3);
         orderCharToTile(pchar4,pchar4.col,pchar4.row + 3);
         _loc1_ = new SCREEN_WipeVert();
         _loc1_.x = 320;
         _loc1_.y = 240;
         _loc1_.scaleY = -1;
         addChild(_loc1_);
      }

      public function showOptions(param1:*) : *
      {
         if(!paused)
         {
            hideAlert();
            paused = true;
            parent["showOptions"]();
         }
         else if(parent["options"].visible)
         {
            parent["options"].hideOptions(param1);
         }
      }

      public function getRandomPlayerGun() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = this["pchar" + _loc2_];
            if(_loc3_.hp > 0)
            {
               if(Math.random() > 0.5 || _loc1_ == null)
               {
                  _loc1_ = _loc3_.weapon1;
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }

      public function finalBossPhase3_rearrange() : *
      {
         trace("PHASE 3: REARRANGE");
         placeCharOnTile(pchar1,9,2);
         placeCharOnTile(pchar2,8,3);
         placeCharOnTile(pchar3,9,4);
         placeCharOnTile(pchar4,8,5);
         pchar1.feet.visible = false;
         pchar2.feet.visible = false;
         pchar3.feet.visible = false;
         pchar4.feet.visible = false;
         pchar1.scaleX = -1;
         pchar2.scaleX = -1;
         pchar3.scaleX = -1;
         pchar4.scaleX = -1;
         pchar1.animating = true;
         pchar2.animating = true;
         pchar3.animating = true;
         pchar4.animating = true;
         pchar1.body.gotoAndPlay("drop");
         pchar2.body.gotoAndPlay("drop");
         pchar3.body.gotoAndPlay("drop");
         pchar4.body.gotoAndPlay("drop");
      }

      public function enterFromRight() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         orderCharToTile(pchar1,pchar1.col - 1,pchar1.row);
         orderCharToTile(pchar2,pchar2.col - 1,pchar2.row);
         orderCharToTile(pchar3,pchar3.col - 1,pchar3.row);
         orderCharToTile(pchar4,pchar4.col - 1,pchar4.row);
         _loc1_ = new SCREEN_Reveal();
         _loc1_.x = 320;
         _loc1_.y = 240;
         _loc1_.scaleX = -1;
         addChild(_loc1_);
         if(current_room == 71 && parent["halo"] == false)
         {
            visible = true;
            _loc2_ = new SCREEN_JesusEnter();
            addChild(_loc2_);
         }
         if(current_room == 150 && parent["pid"] == false)
         {
            visible = true;
            _loc3_ = new SCREEN_TrickyEnter();
            addChild(_loc3_);
            visible = true;
            echar1.visible = false;
            echar2.visible = false;
            echar3.visible = false;
            echar4.visible = false;
            echar1.hp = 0;
            echar2.hp = 0;
            echar3.hp = 0;
            echar4.hp = 0;
         }
         refillPlayerAP();
      }

      public function formatShortcutButton(param1:*) : *
      {
         param1.addEventListener(MouseEvent.CLICK,clickedCharShortcut);
         param1.buttonMode = true;
         param1.tf_class.mouseEnabled = false;
         param1.tf_hp.mouseEnabled = false;
         param1.tf_ap.mouseEnabled = false;
         param1.head.stop();
      }

      public function finalBossPhase1_respawn() : *
      {
         trace("PHASE 1: LEET CREW");
         placeCharOnTile(echar1,1,4);
         placeCharOnTile(echar2,1,2);
         placeCharOnTile(echar3,9,4);
         placeCharOnTile(echar4,9,2);
         placeCharOnTile(echar5,0,5);
         placeCharOnTile(echar6,10,5);
         correctPlacement(echar1,40,"resurrected");
         correctPlacement(echar2,40,"resurrected");
         correctPlacement(echar3,40,"resurrected");
         correctPlacement(echar4,40,"resurrected");
         correctPlacement(echar5,32,"resurrected");
         correctPlacement(echar6,32,"resurrected");
         focused_enemy_index = 1;
         paused = false;
      }

      public function tinyYou() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = this["pchar" + _loc1_];
            if(_loc2_ is Char && _loc2_.hp > 0)
            {
               _loc2_.scaleX *= 0.5;
               _loc2_.scaleY = 0.5;
               _loc2_.hp = Math.ceil(_loc2_.hp / 2);
            }
            _loc1_++;
         }
      }

      public function startPlayerTurn() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         if(!playerturn)
         {
            if(trickybattle)
            {
               killAllClowns();
            }
            _loc1_ = 1;
            while(_loc1_ <= 4)
            {
               if(this["pchar" + _loc1_].hp > 0 && !this["pchar" + _loc1_].stunned)
               {
                  switchSelected(this["pchar" + _loc1_]);
                  break;
               }
               _loc1_++;
            }
            if(parent["pid"])
            {
               PIDrevive();
            }
            _loc2_ = 1;
            while(_loc2_ <= numEnemies)
            {
               if(this["echar" + _loc2_] is Char && this["echar" + _loc2_].hp > 0)
               {
                  this["echar" + _loc2_].targetenemy = null;
                  this["echar" + _loc2_].stunned = false;
               }
               _loc2_++;
            }
            ui.endturn.visible = !victory;
            ui.saveload.visible = victory;
            ui.w1.visible = true;
            ui.w2.visible = true;
            playerturn = true;
            refillPlayerAP();
            refillEnemyAP();
            if(tipsenabled)
            {
               showAlert("YOUR TURN!!!",60);
            }
            if(grenade_screen != null)
            {
               grenade_screen.gotoAndPlay("exit");
            }
            if(flash_screen != null)
            {
               removeChild(flash_screen);
            }
            smoked = false;
            trace("SMOKE STATUS:",smoked);
            if(current_room == 166 && echar10.hp > 0)
            {
               _loc3_ = new FX_DeimosGrenade();
               addChild(_loc3_);
               _loc3_.x = echar10.x;
               _loc3_.y = echar10.y;
               _loc3_.tgt_char = echar10;
               echar10.visible = false;
            }
         }
      }

      public function hankDodge(param1:*, param2:*) : *
      {
         var _loc3_:int = 0;
         var _loc4_:* = undefined;
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         _loc3_ = 1;
         if(param2.col > param1.col)
         {
            _loc3_ = -1;
         }
         _loc4_ = Math.floor(Math.random() * 16);
         _loc5_ = [];
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,(param1.row + 1) % 5),
            "col":param1.col + _loc3_,
            "row":(param1.row + 1) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,(param1.row + 2) % 5),
            "col":param1.col + _loc3_,
            "row":(param1.row + 2) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,(param1.row + 3) % 5),
            "col":param1.col + _loc3_,
            "row":(param1.row + 3) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,(param1.row + 4) % 5),
            "col":param1.col + _loc3_,
            "row":(param1.row + 4) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,(param1.row + 5) % 5),
            "col":param1.col + _loc3_,
            "row":(param1.row + 5) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col + _loc3_,param1.row),
            "col":param1.col + _loc3_,
            "row":param1.row
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col - _loc3_,(param1.row + 1) % 5),
            "col":param1.col - _loc3_,
            "row":(param1.row + 1) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col - _loc3_,(param1.row + 2) % 5),
            "col":param1.col - _loc3_,
            "row":(param1.row + 2) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col - _loc3_,(param1.row + 3) % 5),
            "col":param1.col - _loc3_,
            "row":(param1.row + 3) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col - _loc3_,(param1.row + 4) % 5),
            "col":param1.col - _loc3_,
            "row":(param1.row + 4) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col - _loc3_,(param1.row + 5) % 5),
            "col":param1.col - _loc3_,
            "row":(param1.row + 5) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col,(param1.row + 1) % 5),
            "col":param1.col,
            "row":(param1.row + 1) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col,(param1.row + 2) % 5),
            "col":param1.col,
            "row":(param1.row + 2) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col,(param1.row + 3) % 5),
            "col":param1.col,
            "row":(param1.row + 3) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col,(param1.row + 4) % 5),
            "col":param1.col,
            "row":(param1.row + 4) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         _loc5_[_loc4_] = {
            "legal":checkTileAvail(param1.col,(param1.row + 5) % 5),
            "col":param1.col,
            "row":(param1.row + 5) % 5
         };
         _loc4_ = (_loc4_ + 1) % 16;
         for(_loc6_ in _loc5_)
         {
            if(_loc5_[_loc6_].legal == true)
            {
               param1.animating = true;
               param1.feet.visible = false;
               param1.body.gotoAndPlay("dodge");
               _loc7_ = new FX_HankAfterImage();
               addChild(_loc7_);
               _loc7_.x = param1.x;
               _loc7_.y = param1.y;
               _loc7_.scaleX = param1.scaleX;
               _loc7_.scaleY = param1.scaleY;
               placeCharOnTile(param1,_loc5_[_loc6_].col,_loc5_[_loc6_].row);
               return true;
            }
         }
         return false;
      }

      public function mouseFunc(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(equip_menu.visible || victory || paused)
         {
            return false;
         }
         if(playerturn)
         {
            _loc2_ = getMouseColRow();
            if(_loc2_.row < 0 || _loc2_.col < 0 || _loc2_.row >= rows || _loc2_.col >= cols)
            {
               targettile = null;
               return false;
            }
            if(selectedchar != null && targettile != null && targettile.row == _loc2_.row && targettile.col == _loc2_.col)
            {
               orderSelectedToMove();
            }
            else
            {
               if(selectedchar == null || selectedchar.moveclear == false || targetenemy != null || Boolean(selectedchar.animating))
               {
                  return false;
               }
               if(checkTileAvail(_loc2_.col,_loc2_.row))
               {
                  targettile = _loc2_;
                  playSound("_SFX_click");
               }
            }
         }
      }

      public function toggleQuality(param1:*) : *
      {
         switch(stage.quality)
         {
            case "MEDIUM":
               stage.quality = "LOW";
               break;
            case "LOW":
               stage.quality = "HIGH";
               break;
            default:
               stage.quality = "MEDIUM";
         }
         ui.tf_quality.text = "TOGGLE QUALITY:" + stage.quality;
      }

      public function init(param1:*, param2:*, param3:* = "fromleft", param4:Boolean = false, param5:Boolean = false) : *
      {
         trace("GameEngine INITIALIZED");
         addEventListener(Event.ENTER_FRAME,frameFunc);
         stage.addEventListener(MouseEvent.MOUSE_UP,mouseFunc);
         createFloor();
         createMoveLine();
         createCharLayer();
         if(param4)
         {
            dark_screen = new SCREEN_darkness();
            if(param5)
            {
               nvgOn();
            }
            addChild(dark_screen);
            dark_screen.x = 320;
            dark_screen.mouseEnabled = false;
         }
         createUI();
         hideline();
         setCharData(param1);
         switchSelected(pchar1);
         setCharData(param2,"echar");
         if(param3 == "fromleft")
         {
            enterFromLeft();
         }
         else if(param3 == "fromright")
         {
            repositionFlipAll();
            enterFromRight();
         }
         else if(param3 == "frombottom")
         {
            repositionEnemyToSides();
            enterFromBottom();
         }
         else if(param3 == "fromtop")
         {
            repositionEnemyToSides();
            enterFromTop();
         }
         if(current_room == 107 && numEnemies > 0)
         {
            enterKey3Room();
         }
         else if(current_room == 166 && numEnemies > 0)
         {
            enterFinalRoom();
            parent["explored"][166] = true;
            parent["updateMaps"]();
         }
         if(param2.length <= 0)
         {
            walkspeed = 3;
            victory_timer = 0;
            checkForWin();
         }
      }

      public function clickedHalo(param1:*) : *
      {
         parent["easymode"] = !parent["easymode"];
         ui.redhalo.visible = parent["easymode"];
      }

      public function updateItemUI() : *
      {
         ui.tf_medkit.visible = parent["medkit"] >= 0;
         ui.medkit.visible = parent["medkit"] >= 0 && !parent["supermedkit"];
         ui.supermedkit.visible = parent["medkit"] >= 0 && parent["supermedkit"];
         ui.tf_smoke.visible = ui.smoke.visible = parent["smoke"] >= 0;
         ui.tf_flashbang.visible = ui.flashbang.visible = parent["flashbang"] >= 0;
         ui.tf_medkit.text = "" + parent["medkit"];
         ui.tf_smoke.text = "" + parent["smoke"];
         ui.tf_flashbang.text = "" + parent["flashbang"];
         ui.halo.visible = parent["halo"];
         ui.redhalo.visible = parent["easymode"];
         ui.pid.visible = parent["pid"];
         ui.tf_pid.visible = parent["pid"];
         ui.tf_pid.text = "" + parent["pid_energy"];
         ui.keycard.gotoAndStop(parent["keycard"] + 1);
      }

      public function setupFinalBattle() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         paused = true;
         ui.saveload.visible = false;
         victory = false;
         victory_timer = 60;
         parent["locker"].mouseEnabled = false;
         parent["locker"].visible = false;
         parent["nav"].visible = false;
         _loc1_ = new SCREEN_FinalBoss();
         addChild(_loc1_);
         parent["backdrop"]["desk"].visible = false;
         _loc2_ = new FX_audit_screen0();
         addChild(_loc2_);
         _loc2_.x = 320;
         _loc2_.y = 240;
         setChildIndex(_loc2_,getChildIndex(charlayer));
      }

      public function deactivateClowns() : *
      {
         clownbombson = false;
      }

      public function clownBombEffect(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc2_ = new SCREEN_ClownBomb();
         addChild(_loc2_);
         _loc2_.tgt_char = param1;
         _loc3_ = [];
         _loc3_[0] = getCharOnTile(param1.col - 1,param1.row);
         _loc3_[1] = getCharOnTile(param1.col + 1,param1.row);
         _loc3_[2] = getCharOnTile(param1.col,param1.row - 1);
         _loc3_[3] = getCharOnTile(param1.col,param1.row + 1);
         _loc3_[4] = getCharOnTile(param1.col - 1,param1.row - 1);
         _loc3_[5] = getCharOnTile(param1.col + 1,param1.row - 1);
         _loc3_[6] = getCharOnTile(param1.col - 1,param1.row + 1);
         _loc3_[7] = getCharOnTile(param1.col + 1,param1.row + 1);
         _loc3_[8] = getCharOnTile(param1.col - 2,param1.row);
         _loc3_[9] = getCharOnTile(param1.col + 2,param1.row);
         _loc3_[10] = getCharOnTile(param1.col,param1.row - 2);
         _loc3_[11] = getCharOnTile(param1.col,param1.row + 2);
         param1.clown_hits = _loc3_;
         param1.feet.visible = false;
         param1.body.gotoAndPlay("death_explode");
      }

      public function hideAlert() : *
      {
         ui.tf.text = "";
         ui.tf.visible = false;
         ui.tfbg.visible = false;
         ui.tf_movetip.visible = false;
         tf_timer = 0;
      }

      public function trickySpawn1(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = -1;
         if(param1.scaleX < 0)
         {
            _loc2_ = 1;
         }
         placeCharOnTile(param1,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar1,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar2,param1.col + _loc2_,param1.row + 1);
         correctPlacement(param1,5);
         correctPlacement(echar1);
         correctPlacement(echar2);
      }

      public function get tipsenabled() : Boolean
      {
         return parent["tipsenabled"];
      }

      public function itemGet(param1:*, param2:* = 0) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc3_ = Math.floor(Math.random() * 4);
         switch(_loc3_)
         {
            case 0:
            case 1:
               parent["medkit"] += 1;
               _loc4_ = new FX_GetMedkit();
               break;
            case 2:
               parent["smoke"] += 1;
               _loc4_ = new FX_GetSmoke();
               break;
            case 3:
               parent["flashbang"] += 1;
               _loc4_ = new FX_GetFlashbang();
         }
         _loc4_.x = param1.x + param2;
         _loc4_.y = param1.y;
         addChild(_loc4_);
         updateItemUI();
      }

      public function trickySpawn2(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = -1;
         if(param1.scaleX < 0)
         {
            _loc2_ = 1;
         }
         placeCharOnTile(param1,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar3,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar4,param1.col + _loc2_,param1.row + 1);
         correctPlacement(param1,12);
         correctPlacement(echar3,32);
         correctPlacement(echar4,32);
      }

      public function trickySpawn3(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = -1;
         if(param1.scaleX < 0)
         {
            _loc2_ = 1;
         }
         placeCharOnTile(param1,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar1,param1.col - _loc2_,param1.row - 1);
         placeCharOnTile(echar2,param1.col - _loc2_,param1.row + 1);
         placeCharOnTile(echar3,param1.col + _loc2_,param1.row - 1);
         placeCharOnTile(echar4,param1.col + _loc2_,param1.row + 1);
         correctPlacement(param1,12);
         correctPlacement(echar1);
         correctPlacement(echar2);
         correctPlacement(echar3,32);
         correctPlacement(echar4,32);
      }

      public function snapMoveLine() : *
      {
         var _loc1_:* = undefined;
         if(targettile != null && selectedchar != null)
         {
            _loc1_ = Math.abs(selectedchar.col - targettile.col);
            if(selectedchar.ap <= 0 && _loc1_ > 0)
            {
               return false;
            }
            if(_loc1_ > selectedchar.ap)
            {
               if(tipsenabled)
               {
                  showAlert("MOVE COST: " + _loc1_ + " AP??? ERROR! TOO FAR!!1",90);
               }
               allCharsAlpha(1);
            }
            else
            {
               if(tipsenabled)
               {
                  if(selectedchar.head == ITEM.TRICKY)
                  {
                     showAlert("JUMP COST: 1 AP",90);
                  }
                  else
                  {
                     showAlert("MOVE COST: " + _loc1_ + "AP",90);
                  }
                  ui.tf_movetip.visible = true;
               }
               allCharsAlpha(0.2);
            }
            drawline(selectedchar.x,selectedchar.y,targettile.col * tile_width + tile_width / 2,targettile.row * 20 + 250);
         }
         else if(moveline.visible)
         {
            allCharsAlpha(1);
            hideline();
         }
      }

      public function get paused() : Boolean
      {
         return _paused;
      }

      public function hurtRow(param1:*, param2:*) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:Boolean = false;
         _loc6_ = false;
         if(param1.col < param2.col)
         {
            _loc3_ = 0;
            while(_loc3_ < charlayer.numChildren)
            {
               _loc4_ = charlayer.getChildAt(_loc3_);
               _loc5_ = Math.abs(_loc4_.col - param1.col);
               if(_loc4_.row == param1.row && _loc5_ <= param1.weapon_range && param1.col < _loc4_.col)
               {
                  if(hurtChar(_loc4_,param1,param1.weapon_damage,param1.shottype))
                  {
                     _loc6_ = true;
                  }
               }
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < charlayer.numChildren)
            {
               _loc4_ = charlayer.getChildAt(_loc3_);
               _loc5_ = Math.abs(_loc4_.col - param1.col);
               if(_loc4_.row == param1.row && _loc5_ <= param1.weapon_range && param1.col > _loc4_.col)
               {
                  if(hurtChar(_loc4_,param1,param1.weapon_damage,param1.shottype))
                  {
                     _loc6_ = true;
                  }
               }
               _loc3_++;
            }
         }
         return _loc6_;
      }

      public function refillPlayerAP(param1:Boolean = false) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            if(param1)
            {
               this["pchar" + _loc2_].ap = 100;
            }
            else
            {
               this["pchar" + _loc2_].ap = Math.min(this["pchar" + _loc2_].ap_max,this["pchar" + _loc2_].ap + this["pchar" + _loc2_].ap_gain);
               this["pchar" + _loc2_].bloodlusted = false;
            }
            _loc2_++;
         }
      }

      public function setBothWeapons(param1:*, param2:*) : *
      {
         param1.weapon1 = param2;
         param1.weapon2 = param2;
      }

      public function checkForLose() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         if(lost)
         {
            return false;
         }
         trace("checkForLose");
         _loc1_ = 0;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            if(this["pchar" + _loc2_] is Char && this["pchar" + _loc2_].hp > 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         if(_loc1_ <= 0)
         {
            lost = true;
            if(current_room == 166)
            {
               parent["lootdata"][166] = [{
                  "type":"item",
                  "id":ITEM.DNA,
                  "qty":1
               }];
            }
            else if(current_room == 107)
            {
               parent["keycard"] = 2;
               parent["lootdata"][107] = [{
                  "type":"item",
                  "id":ITEM.KEY3,
                  "qty":1
               }];
            }
            runLosingScene();
         }
      }

      public function drawline(param1:*, param2:*, param3:*, param4:*) : *
      {
         if(!(moveline is Shape))
         {
            moveline = new Shape();
            addChild(moveline);
         }
         moveline.visible = true;
         moveline.graphics.clear();
         moveline.graphics.lineStyle(8,0,0.5);
         moveline.graphics.moveTo(param1,param2);
         moveline.graphics.lineTo(param3,param4);
         moveline.graphics.lineStyle(6,16711680);
         moveline.graphics.moveTo(param1,param2 - 5);
         moveline.graphics.lineTo(param3,param4 - 5);
         tilelight.visible = true;
         tilelight.x = param3;
         tilelight.y = param4;
      }

      public function killAllEnemies(param1:*, param2:* = null) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         deactivateClowns();
         _loc3_ = 1;
         while(_loc3_ <= numEnemies)
         {
            _loc4_ = this["echar" + _loc3_];
            if(!(param2 != null && _loc4_ == param2))
            {
               if(_loc4_ is Char && _loc4_.hp > 0)
               {
                  hurtChar(_loc4_,_loc4_,100,param1,true,false);
               }
            }
            _loc3_++;
         }
      }

      public function mouseOutChar(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(equip_menu.visible || victory)
         {
            return false;
         }
         if(playerturn)
         {
            _loc2_ = param1.currentTarget;
            if(_loc2_.hp <= 0)
            {
               return false;
            }
            if(targetenemy == _loc2_)
            {
               targetenemy = null;
               targetreticle.tf.text = "";
            }
         }
      }

      public function enterFromTop() : *
      {
         var _loc1_:* = undefined;
         placeCharOnTile(pchar3,5,2);
         placeCharOnTile(pchar2,4,1);
         placeCharOnTile(pchar1,6,1);
         placeCharOnTile(pchar4,5,0);
         pchar2.scaleX = -1;
         pchar4.scaleX = -1;
         orderCharToTile(pchar4,pchar4.col,pchar4.row + 1);
         orderCharToTile(pchar1,pchar1.col,pchar1.row + 1);
         orderCharToTile(pchar2,pchar2.col,pchar2.row + 1);
         orderCharToTile(pchar3,pchar3.col,pchar3.row + 2);
         _loc1_ = new SCREEN_RevealVert();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
         refillPlayerAP();
      }

      public function createFloorBlood(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(parent["bloodsplatteroff"])
         {
            return false;
         }
         if(bloodcount > bloodlimit)
         {
            return false;
         }
         if(bloodcount > bloodreduce_mark)
         {
            if(bloodcount % 2 == 0)
            {
               var _loc4_:Number = bloodcount + 1;
               bloodcount = _loc4_;
               return false;
            }
         }
         _loc2_ = new FX_FloorBlood();
         addChild(_loc2_);
         setChildIndex(_loc2_,getChildIndex(charlayer));
         _loc2_.x = param1.x;
         _loc2_.y = param1.y;
         _loc4_ = bloodcount + 1;
         bloodcount = _loc4_;
      }

      public function stepMagnify(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = param1.currentTarget;
         if(_loc2_.scaleX < 0)
         {
            _loc2_.scaleX = Math.max(-_loc2_.tgtscale,_loc2_.scaleX = _loc2_.scaleX - 0.01);
         }
         else
         {
            _loc2_.scaleX = Math.min(_loc2_.tgtscale,_loc2_.scaleX = _loc2_.scaleX + 0.01);
         }
         _loc2_.scaleY = Math.abs(_loc2_.scaleX);
         if(Math.abs(_loc2_.scaleX) == _loc2_.tgtscale)
         {
            delete _loc2_.tgtscale;
            _loc2_.removeEventListener(Event.ENTER_FRAME,stepMagnify);
         }
      }

      public function changeArmor(param1:*, param2:*) : *
      {
         param1.body.armor.gotoAndStop(param2);
      }

      public function nvgOff() : *
      {
         if(dark_screen != null)
         {
            dark_screen.gotoAndStop(1);
         }
      }

      public function weaponDeflect(param1:*, param2:*, param3:*, param4:*, param5:* = true, param6:* = false) : *
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         _loc7_ = {
            "blocker":param1,
            "attacker":param2,
            "damage":param3,
            "shottype":param4,
            "ignoresarmor":param5,
            "stun":param6
         };
         _loc8_ = new FX_Deflector();
         _loc8_.x = param1.x;
         _loc8_.y = param1.y;
         _loc8_.def_obj = _loc7_;
         addChild(_loc8_);
         if(param1.col < param2.col)
         {
            param1.scaleX = Math.abs(param1.scaleX);
         }
         else
         {
            param1.scaleX = -Math.abs(param1.scaleX);
         }
         param1.animating = true;
         param1.body.gotoAndPlay("deflect");
      }

      public function clownStunEffect(param1:*) : *
      {
         var _loc2_:* = undefined;
         _loc2_ = new SCREEN_ClownFlashbang();
         addChild(_loc2_);
         param1.feet.visible = false;
         param1.body.gotoAndPlay("death_explode");
      }

      public function enterFinalRoom() : *
      {
         victory = true;
         victory_timer = 0;
         walkspeed = 1;
         orderCharToTile(pchar1,3,2);
         orderCharToTile(pchar2,4,4);
         orderCharToTile(pchar3,6,4);
         orderCharToTile(pchar4,7,2);
         echar1.hp = 0;
         echar2.hp = 0;
         echar3.hp = 0;
         echar4.hp = 0;
         echar5.hp = 0;
         echar6.hp = 0;
         echar7.hp = 0;
         echar8.hp = 0;
         echar9.hp = 0;
         echar10.hp = 0;
         echar11.hp = 0;
         echar12.hp = 0;
         echar1.visible = false;
         echar2.visible = false;
         echar3.visible = false;
         echar4.visible = false;
         echar5.visible = false;
         echar6.visible = false;
         echar7.visible = false;
         echar8.visible = false;
         echar9.visible = false;
         echar10.visible = false;
         echar11.visible = false;
         echar12.visible = false;
         visible = true;
      }

      public function checkForWin() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         if(victory)
         {
            return false;
         }
         _loc1_ = 0;
         _loc2_ = 1;
         while(_loc2_ <= numEnemies)
         {
            if(this["echar" + _loc2_] is Char && this["echar" + _loc2_].hp > 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         if(_loc1_ <= 0)
         {
            if(current_room == 166)
            {
               if(finalphase < 5)
               {
                  var _loc6_:Number = finalphase + 1;
                  finalphase = _loc6_;
                  this["finalBossPhase" + finalphase]();
                  return false;
               }
            }
            if(echar1 != null)
            {
               _loc3_ = new SCREEN_RoomClear();
               addChild(_loc3_);
               if(parent["pid"])
               {
                  _loc4_ = new FX_PID_Power();
                  addChild(_loc4_);
                  _loc4_.x = 501.5;
                  _loc4_.y = 444.5;
                  parent["pid_energy"] = Math.min(30,parent["pid_energy"] + 2);
                  updateItemUI();
               }
            }
            victory = true;
            selectNone();
            syncUI();
         }
      }

      public function finalBossPhase1_magnify() : *
      {
         magnifyChar(echar1,1.5);
         magnifyChar(echar2,1.5);
         magnifyChar(echar3,1.5);
         magnifyChar(echar4,1.5);
      }

      public function enterFromBottom() : *
      {
         var _loc1_:* = undefined;
         placeCharOnTile(pchar1,5,5);
         placeCharOnTile(pchar2,4,4);
         placeCharOnTile(pchar3,6,4);
         placeCharOnTile(pchar4,5,3);
         pchar1.scaleX = -1;
         pchar2.scaleX = -1;
         orderCharToTile(pchar4,pchar4.col,pchar4.row - 3);
         orderCharToTile(pchar3,pchar3.col,pchar3.row - 2);
         orderCharToTile(pchar2,pchar2.col,pchar2.row - 2);
         orderCharToTile(pchar1,pchar1.col,pchar1.row - 1);
         _loc1_ = new SCREEN_RevealVert();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
         refillPlayerAP();
      }

      public function clickedCharShortcut(param1:*) : *
      {
         var _loc2_:* = undefined;
         if(!playerturn || victory && victory_timer > 0)
         {
            return false;
         }
         _loc2_ = param1.currentTarget;
         if(equip_menu.visible)
         {
            trace("switch while menu open");
            equip_menu.closeMenu();
            switchSelected(_loc2_.char_tgt);
            gotoEquipMenu();
         }
         else
         {
            if(paused)
            {
               return false;
            }
            if(_loc2_.char_tgt == selectedchar)
            {
               gotoEquipMenu();
            }
            else
            {
               switchSelected(_loc2_.char_tgt);
            }
         }
      }

      public function resurrectChar(param1:*, param2:* = true, param3:* = 1) : *
      {
         var _loc4_:* = undefined;
         if(param2)
         {
            _loc4_ = new FX_ResurrectBolt();
            _loc4_.x = param1.x;
            _loc4_.y = param1.y;
            addChild(_loc4_);
            param1.animating = true;
            param1.body.gotoAndStop("resurrected");
            param1.visible = true;
         }
         param1.hp = param3;
         param1.stunned = false;
         param1.ap = param1.ap_max;
         if(param1.owner == 0)
         {
            param1.button.visible = true;
         }
         if(!param1.haslisteners)
         {
            param1.haslisteners = true;
            param1.addEventListener(MouseEvent.CLICK,clickedChar);
            param1.addEventListener(MouseEvent.MOUSE_OVER,mouseOverChar);
            param1.addEventListener(MouseEvent.MOUSE_OUT,mouseOutChar);
         }
      }

      public function magMode() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 1;
         while(_loc1_ <= numEnemies)
         {
            _loc2_ = this["echar" + _loc1_];
            if(_loc2_ is Char && _loc2_.hp > 0 && Math.abs(_loc2_.scaleX) == 1)
            {
               _loc2_.scaleX = Math.max(-1.5,Math.min(1.5,_loc2_.scaleX * 1.5));
               _loc2_.scaleY = Math.abs(_loc2_.scaleX);
               _loc2_.hp = Math.ceil(_loc2_.hp * 2);
            }
            _loc1_++;
         }
      }

      public function exitRight() : *
      {
         var _loc1_:* = undefined;
         orderCharToTile(pchar1,pchar1.col + 3,pchar1.row);
         orderCharToTile(pchar2,pchar2.col + 3,pchar2.row);
         orderCharToTile(pchar3,pchar3.col + 3,pchar3.row);
         orderCharToTile(pchar4,pchar4.col + 3,pchar4.row);
         _loc1_ = new SCREEN_Wipe();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
      }

      public function correctPlacement(param1:*, param2:* = 16, param3:* = "drop") : *
      {
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         _loc4_ = [];
         _loc4_[0] = {
            "legal":checkTileAvail(param1.col,param1.row),
            "c":param1.col,
            "r":param1.row
         };
         _loc4_[1] = {
            "legal":checkTileAvail(param1.col - 1,param1.row),
            "c":param1.col - 1,
            "r":param1.row
         };
         _loc4_[2] = {
            "legal":checkTileAvail(param1.col + 1,param1.row),
            "c":param1.col + 1,
            "r":param1.row
         };
         _loc4_[3] = {
            "legal":checkTileAvail(param1.col,param1.row - 1),
            "c":param1.col,
            "r":param1.row - 1
         };
         _loc4_[4] = {
            "legal":checkTileAvail(param1.col,param1.row + 1),
            "c":param1.col,
            "r":param1.row + 1
         };
         _loc4_[5] = {
            "legal":checkTileAvail(param1.col - 2,param1.row),
            "c":param1.col - 2,
            "r":param1.row
         };
         _loc4_[6] = {
            "legal":checkTileAvail(param1.col + 2,param1.row),
            "c":param1.col + 2,
            "r":param1.row
         };
         _loc4_[7] = {
            "legal":checkTileAvail(param1.col,param1.row - 2),
            "c":param1.col,
            "r":param1.row - 2
         };
         _loc4_[8] = {
            "legal":checkTileAvail(param1.col,param1.row + 2),
            "c":param1.col,
            "r":param1.row + 2
         };
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(_loc4_[_loc7_].legal)
            {
               _loc5_ = _loc4_[_loc7_].c;
               _loc6_ = _loc4_[_loc7_].r;
               break;
            }
            _loc7_++;
         }
         if(_loc5_ == null || _loc6_ == null)
         {
            return false;
         }
         resurrectChar(param1,false,param2);
         placeCharOnTile(param1,_loc5_,_loc6_);
         param1.visible = true;
         param1.feet.visible = false;
         param1.body.gotoAndPlay(param3);
         param1.animating = true;
      }

      public function gotoEquipMenu() : *
      {
         if(!victory)
         {
            return false;
         }
         if(!equip_menu.visible)
         {
            playSound("_SFX_Open");
         }
         allCharsAlpha(0.99);
         equip_menu.openMenu(selectedchar);
         paused = true;
      }

      public function moveAllChars() : *
      {
         var _loc1_:* = undefined;
         _loc1_ = 0;
         while(_loc1_ < charlayer.numChildren)
         {
            moveChar(charlayer.getChildAt(_loc1_));
            _loc1_++;
         }
      }

      public function runLosingScene() : *
      {
         var _loc1_:* = undefined;
         trace("runLosingScene");
         _loc1_ = new SCREEN_Lost();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
      }

      public function enterKey3Room() : *
      {
         orderCharToTile(pchar1,3,2);
         orderCharToTile(pchar2,4,4);
         orderCharToTile(pchar3,6,4);
         orderCharToTile(pchar4,7,2);
         echar1.hp = 0;
         echar2.hp = 0;
         echar3.hp = 0;
         echar4.hp = 0;
         echar1.visible = false;
         echar2.visible = false;
         echar3.visible = false;
         echar4.visible = false;
         victory = true;
         victory_timer = 0;
         walkspeed = 1;
         visible = true;
      }

      public function enemyAI() : *
      {
         var e:* = undefined;
         var p:* = undefined;
         var walk_dir:* = undefined;
         var walk_dirY:* = undefined;
         var rand_tgt:* = undefined;
         var shoot_result:* = undefined;
         var move_try:* = undefined;
         var tgtc:* = undefined;
         var tgtr:* = undefined;
         if(playerturn)
         {
            return false;
         }
         if(focused_enemy_index > numEnemies)
         {
            if(turn_delay > 0)
            {
               var _loc3_:Number = turn_delay - 1;
               turn_delay = _loc3_;
            }
            else
            {
               startPlayerTurn();
            }
            return true;
         }
         try
         {
            e = this["echar" + focused_enemy_index];
            if(!(e is Char) || e.ap <= 0 || e.hp <= 0)
            {
               e.targetenemy = null;
               _loc3_ = focused_enemy_index + 1;
               focused_enemy_index = _loc3_;
               return false;
            }
            if(e.animating)
            {
               return false;
            }
            if(e.stunned)
            {
               if(e.ap >= e.weapon_ap && (Math.random() <= 0.3 || e.targetenemy != null && e.targetenemy.owner == 1))
               {
                  rand_tgt = e.targetenemy;
                  if(rand_tgt == null || rand_tgt.owner == 0 && Math.random() <= 0.3)
                  {
                     if(Math.random() >= 0.5)
                     {
                        trace("enemyAI() GOT NEW TARGET ENEMY");
                        rand_tgt = getClosestEnemyCharTo(e);
                     }
                     else
                     {
                        trace("enemyAI() GOT NEW TARGET PLAYER");
                        rand_tgt = getClosestPlayerCharTo(e);
                     }
                     e.targetenemy = rand_tgt;
                  }
                  trace("enemyAI() TRY SHOOTING",rand_tgt);
                  if(rand_tgt is Char)
                  {
                     if(shootEnemy(e,rand_tgt) == "success")
                     {
                        e.targetenemy = null;
                     }
                     if(Math.random() <= 0.2)
                     {
                        _loc3_ = focused_enemy_index + 1;
                        focused_enemy_index = _loc3_;
                     }
                     return false;
                  }
               }
               walk_dir = 1;
               walk_dirY = Math.floor(Math.random() * 3) - 1;
               if(Math.random() > 0.5)
               {
                  walk_dir = -1;
               }
               if(checkTileAvail(e.col + walk_dir,e.row + walk_dirY))
               {
                  orderCharToTile(e,e.col + walk_dir,e.row + walk_dirY);
               }
               else if(checkTileAvail(e.col + -1 * walk_dir,e.row + walk_dirY))
               {
                  orderCharToTile(e,e.col + -1 * walk_dir,e.row + walk_dirY);
               }
               else if(Math.random() > 0.5)
               {
                  trace("enemyAI() STUNNED AI LUCKY END",e.ap);
                  _loc3_ = focused_enemy_index + 1;
                  focused_enemy_index = _loc3_;
               }
               return false;
            }
            p = getClosestPlayerCharTo(e);
            if(p is Char)
            {
               try
               {
                  shoot_result = shootEnemy(e,p);
                  if(shoot_result.substring(0,6) == "cancel")
                  {
                     e.targetenemy = null;
                     _loc3_ = focused_enemy_index + 1;
                     focused_enemy_index = _loc3_;
                     return false;
                  }
               }
               catch(err1:*)
               {
                  trace("shootEnemy() FAILED",err1," || TRYING MOVE");
                  if(e.ap > 0)
                  {
                     move_try = 1;
                     if(p.col <= e.col)
                     {
                        move_try = -1;
                     }
                     tgtc = e.col;
                     tgtr = e.row;
                     if(checkTileAvail(e.col + move_try,e.row))
                     {
                        tgtc = e.col + move_try;
                     }
                     else if(checkTileAvail(e.col + move_try,e.row + 1))
                     {
                        tgtc = e.col + move_try;
                        tgtr = e.row + 1;
                     }
                     else if(checkTileAvail(e.col + move_try,e.row - 1))
                     {
                        tgtc = e.col + move_try;
                        tgtr = e.row - 1;
                     }
                     if(tgtc != e.col || tgtr != e.row)
                     {
                        orderCharToTile(e,tgtc,tgtr);
                        return false;
                     }
                  }
                  var _loc4_:Number = focused_enemy_index + 1;
                  focused_enemy_index = _loc4_;
                  return false;
               }
            }
         }
         catch(err2:*)
         {
            trace(e.id,"ENEMY AI ",err2,"PLAYER CHECK",p,"shoot_result:",shoot_result);
            _loc4_ = focused_enemy_index + 1;
            focused_enemy_index = _loc4_;
         }
      }

      public function snapTargetReticle() : *
      {
         if(targetenemy is Char)
         {
            targetreticle.visible = !victory;
            targetreticle.x = mouseX;
            targetreticle.y = mouseY;
         }
         else
         {
            targetreticle.visible = false;
         }
      }

      public function victoryProcedures() : *
      {
         refillPlayerAP(true);
         syncUI();
         if(victory_timer > 0)
         {
            parent["explored"][current_room] = true;
            parent["updateMaps"]();
            targetreticle.visible = false;
            var _loc2_:int = int(victory_timer - 1);
            victory_timer = _loc2_;
         }
         else if(victory_timer == 0)
         {
            walkspeed = 2;
            victory_timer = -1;
            ui.endturn.visible = false;
            ui.saveload.visible = true;
            pchar1.stunned = false;
            pchar2.stunned = false;
            pchar3.stunned = false;
            pchar4.stunned = false;
            if(pchar1.hp <= 0)
            {
               placeCharOnTile(pchar1,3,2);
               resurrectChar(pchar1);
            }
            else
            {
               orderCharToTile(pchar1,3,2);
            }
            if(pchar2.hp <= 0)
            {
               placeCharOnTile(pchar2,4,4);
               resurrectChar(pchar2);
            }
            else
            {
               orderCharToTile(pchar2,4,4);
            }
            if(pchar3.hp <= 0)
            {
               placeCharOnTile(pchar3,6,4);
               resurrectChar(pchar3);
            }
            else
            {
               orderCharToTile(pchar3,6,4);
            }
            if(pchar4.hp <= 0)
            {
               placeCharOnTile(pchar4,7,2);
               resurrectChar(pchar4);
            }
            else
            {
               orderCharToTile(pchar4,7,2);
            }
         }
         else if(victory_timer == -1)
         {
            if(tipsenabled)
            {
               ui.tf_equiptip.visible = true;
            }
            parent["enableLocker"]();
            if(!pchar1.moveclear || Boolean(pchar1.animating))
            {
               return false;
            }
            pchar1.scaleX = -Math.abs(pchar1.scaleX);
            if(!pchar2.moveclear || Boolean(pchar2.animating))
            {
               return false;
            }
            pchar2.scaleX = -Math.abs(pchar2.scaleX);
            if(!pchar3.moveclear || Boolean(pchar3.animating))
            {
               return false;
            }
            pchar3.scaleX = Math.abs(pchar3.scaleX);
            if(!pchar4.moveclear || Boolean(pchar4.animating))
            {
               return false;
            }
            pchar4.scaleX = Math.abs(pchar4.scaleX);
            victory_timer = -2;
            root["showNav"]();
         }
      }

      public function set current_room(param1:int) : *
      {
         parent["current_room"] = param1;
      }

      public function changeHead(param1:*, param2:*) : *
      {
         param1.body.head.gotoAndStop(param2);
         if(param1.owner == 0)
         {
            ui["b" + param1.id].head.gotoAndStop(param2);
         }
      }

      public function enterFromLeft() : *
      {
         var _loc1_:* = undefined;
         orderCharToTile(pchar1,pchar1.col + 1,pchar1.row);
         orderCharToTile(pchar2,pchar2.col + 1,pchar2.row);
         orderCharToTile(pchar3,pchar3.col + 1,pchar3.row);
         orderCharToTile(pchar4,pchar4.col + 1,pchar4.row);
         _loc1_ = new SCREEN_Reveal();
         _loc1_.x = 320;
         _loc1_.y = 240;
         addChild(_loc1_);
         refillPlayerAP();
      }

      public function changeWeapon2(param1:*, param2:*) : *
      {
      }

      public function useEnemySmokeGrenade() : *
      {
         if(grenade_screen != null)
         {
            grenade_screen.stop();
            removeChild(grenade_screen);
         }
         enemy_smoke = true;
         smoked = true;
         grenade_screen = new SCREEN_Smoke();
         addChild(grenade_screen);
         setChildIndex(grenade_screen,getChildIndex(ui));
         playSound("_SFX_GrenadeSmoke");
      }

      public function clickedFlashbang(param1:*) : *
      {
         if(!playerturn || victory || flash_screen != null || paused)
         {
            return false;
         }
         if(parent["flashbang"] <= 0)
         {
            return false;
         }
         useFlashbang();
      }

      public function frameFunc(param1:*) : *
      {
         if(lost)
         {
            return false;
         }
         moveAllChars();
         orderCharLayer();
         if(victory)
         {
            victoryProcedures();
         }
         else
         {
            snapSelectArrow();
            snapTargetReticle();
            snapMoveLine();
            enemyAI();
            syncUI();
         }
      }

      public function hidePChar(param1:*) : *
      {
         this["pchar" + param1].visible = false;
         ui["b" + param1].visible = false;
      }

      public function finalBossPhase3_respawn2() : *
      {
         trace("PHASE 3: LEETS (NORMAL)");
         placeCharOnTile(echar1,1,1);
         placeCharOnTile(echar2,1,4);
         correctPlacement(echar1,20,"resurrected");
         correctPlacement(echar2,20,"resurrected");
      }

      public function removeBlood() : *
      {
         var n:* = undefined;
         n = this.numChildren - 1;
         while(n >= 0)
         {
            if(this.getChildAt(n) is FX_FloorBlood)
            {
               try
               {
                  removeChild(this.getChildAt(n));
               }
               catch(e:*)
               {
               }
            }
            n--;
         }
      }

      public function finalBossPhase3_respawn4() : *
      {
         trace("PHASE 3: zombie & clown");
         echar3.head = ITEM.ZOMBIE;
         echar3.armor = ITEM.ASSAULT;
         setBothWeapons(echar3,1);
         echar4.head = ITEM.CLOWN;
         echar4.armor = ITEM.WHITE;
         placeCharOnTile(echar3,3,5);
         placeCharOnTile(echar4,2,1);
         correctPlacement(echar3,62,"resurrected");
         correctPlacement(echar4,16,"resurrected");
         magnifyChar(echar3,1.5);
      }

      public function trainEffect(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         trace("TRAIN EFFECT");
         useEnemySmokeGrenade();
         _loc2_ = param1.clown;
         _loc3_ = param1.playerchar;
         _loc4_ = _loc2_.col;
         _loc5_ = _loc2_.row;
         placeCharOnTile(_loc2_,_loc3_.col,_loc3_.row);
         placeCharOnTile(_loc3_,_loc4_,_loc5_);
         _loc3_.animating = true;
         _loc3_.body.gotoAndPlay("drop");
         if(_loc3_ == selectedchar)
         {
            selectNone();
         }
         echar1.head = ITEM.CLOWN;
         echar2.head = ITEM.CLOWN;
         echar3.head = ITEM.CLOWN;
         echar4.head = ITEM.CLOWN;
         if(pid_screen.bar.scaleX > 0.7)
         {
            trickySpawn1(_loc2_);
         }
         else if(pid_screen.bar.scaleX >= 0.3)
         {
            trickySpawn2(_loc2_);
         }
         else
         {
            pid_screen.warning.play();
            trickySpawn3(_loc2_);
         }
      }

      public function changeWeapon1(param1:*, param2:*) : *
      {
         param1.body.hand1.gotoAndStop(param2);
         if(param2 == 1)
         {
            param1.body.hand2.gotoAndStop(2);
         }
         else
         {
            param1.body.hand2.gotoAndStop(1);
         }
         setWeaponStats(param1,param2);
         attackmovetarget = null;
         tilelight.visible = false;
      }

      public function nvgOn() : *
      {
         if(dark_screen != null)
         {
            dark_screen.gotoAndStop(2);
         }
      }

      public function weaponBlock(param1:*) : *
      {
         param1.animating = true;
         param1.body.gotoAndPlay("block");
      }

      public function get current_room() : int
      {
         return parent["current_room"];
      }

      public function finalBossPhase2_respawn() : *
      {
         trace("PHASE 2: SAUCY");
         placeCharOnTile(echar7,1,3);
         placeCharOnTile(echar8,9,3);
         correctPlacement(echar7,24,"drop");
         correctPlacement(echar8,24,"drop");
         echar7.scaleX = 1;
         focused_enemy_index = 1;
         setSaucyGun(echar7);
         setSaucyGun(echar8);
         paused = false;
      }

      public function clickedPID(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:uint = 0;
         if(parent["pid_energy"] < 1)
         {
            return false;
         }
         if(current_room == 166)
         {
            trace("PID BLOCKED");
            return false;
         }
         if(victory)
         {
            parent["pid_energy"] = parent["pid_energy"] - 1;
            updateItemUI();
            _loc2_ = new SCREEN_FlashSimple();
            parent.addChild(_loc2_);
            randomWarp();
         }
         else
         {
            if(!playerturn)
            {
               return false;
            }
            parent["pid_energy"] = parent["pid_energy"] - 1;
            updateItemUI();
            _loc2_ = new SCREEN_FlashSimple();
            parent.addChild(_loc2_);
            _loc3_ = Math.floor(Math.random() * 12);
            if(_loc3_ < 5)
            {
               zapOneEnemy();
            }
            else
            {
               switch(_loc3_)
               {
                  case 6:
                     zapOnePlayer();
                     break;
                  case 7:
                     magMode();
                     break;
                  case 8:
                     tinyMode();
                     break;
                  case 9:
                     convertToClowns();
                     break;
                  case 10:
                     tinyYou();
                     break;
                  case 11:
                     killAllEnemies("zap");
               }
            }
         }
      }

      public function finalBossPhase3_respawn1() : *
      {
         echar1.scaleX = echar1.scaleY = 1;
         echar2.scaleX = echar2.scaleY = 1;
         echar3.scaleX = echar3.scaleY = 1;
         echar4.scaleX = echar4.scaleY = 1;
         echar5.scaleX = echar5.scaleY = 1;
         echar6.scaleX = echar6.scaleY = 1;
         echar7.scaleX = echar7.scaleY = 1;
         echar8.scaleX = echar8.scaleY = 1;
         echar9.scaleX = echar9.scaleY = 1;
         echar10.scaleX = echar10.scaleY = 1;
         echar11.scaleX = echar11.scaleY = 1;
         echar12.scaleX = echar12.scaleY = 1;
         trace("PHASE 3: SAUCY");
         placeCharOnTile(echar7,0,0);
         placeCharOnTile(echar8,0,5);
         correctPlacement(echar7,24,"drop");
         correctPlacement(echar8,24,"drop");
         focused_enemy_index = 1;
         setSaucyGun(echar7);
         setSaucyGun(echar8);
      }

      public function finalBossPhase3_respawn3() : *
      {
         trace("PHASE 3: ATPS");
         placeCharOnTile(echar5,0,2);
         placeCharOnTile(echar6,0,3);
         correctPlacement(echar5,32,"resurrected");
         correctPlacement(echar6,32,"resurrected");
      }

      public function randomWarp() : *
      {
         var _loc1_:uint = 0;
         var _loc2_:Boolean = false;
         var _loc3_:uint = 0;
         _loc1_ = 1;
         _loc2_ = false;
         _loc3_ = 0;
         while(!_loc2_ && _loc3_ < 100)
         {
            _loc1_ = Math.ceil(Math.random() * 176);
            _loc2_ = Boolean(parent["explored"][_loc1_]);
            _loc3_++;
         }
         current_room = _loc1_;
         parent["noenemies"] = false;
         parent["nextRoom"]();
      }

      public function switchSelected(param1:*) : *
      {
         if(param1 != selectedchar && !param1.stunned)
         {
            if(selectedchar is Char)
            {
               allCharsAlpha(1);
               Util.removeFilterFromMC(selectedchar);
               Util.removeFilterFromMC(selectedchar.button);
               playSound("_SFX_Flick");
            }
            selectedchar = param1;
            targettile = null;
            tilelight.visible = false;
            ui.ap.text = selectedchar.ap;
            ui.w1.visible = true;
            ui.w2.visible = true;
            if(selectedchar.targetenemy != null)
            {
               targetreticle.visible = !victory;
            }
            Util.addGlowFilterToMC(selectedchar);
            Util.addGlowFilterToMC(selectedchar.button);
         }
      }

      public function syncCharAnimation(param1:*) : *
      {
         var char:* = param1;
         if(char.alpha == 1 && !paused)
         {
            if(char.hp > 0)
            {
               char.body.play();
            }
         }
         else if(char.hp > 0)
         {
            char.body.stop();
         }
         if(char.hp <= 0)
         {
            if(char.haslisteners)
            {
               char.haslisteners = false;
               char.removeEventListener(MouseEvent.CLICK,clickedChar);
               char.removeEventListener(MouseEvent.MOUSE_OVER,mouseOverChar);
               char.removeEventListener(MouseEvent.MOUSE_OUT,mouseOutChar);
            }
            return false;
         }
         if(char.animating)
         {
            return false;
         }
         if(victory && victory_timer > 0 && victory_timer < 35)
         {
            if(char.body.currentFrame < 470)
            {
               char.body.gotoAndPlay(470 + Math.floor(Math.random() * 19));
            }
         }
         else if(char.targetenemy != null)
         {
            if(char.targetenemy.hp <= 0)
            {
               char.targetenemy = null;
            }
            else if(char.body.currentFrame < 65 || char.body.currentFrame > 96)
            {
               try
               {
                  if(parent["idleanimsoff"] == true)
                  {
                     char.body.gotoAndStop(65);
                  }
                  else
                  {
                     char.body.gotoAndPlay(65);
                  }
               }
               catch(e:*)
               {
               }
            }
         }
         else
         {
            try
            {
               if(parent["idleanimsoff"] == true)
               {
                  char.body.gotoAndStop(1);
               }
               else
               {
                  if(char.stunned)
                  {
                     if(char.body.currentFrame < 640)
                     {
                        char.body.gotoAndPlay("dizzy");
                     }
                  }
                  else if(char.body.currentFrame > 60)
                  {
                     char.body.gotoAndPlay(1);
                  }
                  if(Boolean(char.clown && char.alpha == 1) && Boolean(!char.stunned) && !paused)
                  {
                     if(char.targetenemy == null)
                     {
                        char.body.gotoAndPlay(Math.ceil(Math.random() * 59));
                     }
                     else
                     {
                        char.body.gotoAndPlay(65 + Math.ceil(Math.random() * 29));
                     }
                  }
               }
            }
            catch(e:*)
            {
            }
         }
      }

      public function orderCharLayer() : *
      {
         var _loc1_:Boolean = false;
         var _loc2_:* = undefined;
         if(!charmoved)
         {
            return false;
         }
         _loc1_ = false;
         _loc2_ = 0;
         while(_loc2_ < charlayer.numChildren - 1)
         {
            if(charlayer.getChildAt(_loc2_).y > charlayer.getChildAt(_loc2_ + 1).y)
            {
               charlayer.swapChildren(charlayer.getChildAt(_loc2_),charlayer.getChildAt(_loc2_ + 1));
               _loc1_ = true;
            }
            else if(charlayer.getChildAt(_loc2_).y == charlayer.getChildAt(_loc2_ + 1).y)
            {
               if(playerturn)
               {
                  if(charlayer.getChildAt(_loc2_).x < charlayer.getChildAt(_loc2_ + 1).x)
                  {
                     charlayer.swapChildren(charlayer.getChildAt(_loc2_),charlayer.getChildAt(_loc2_ + 1));
                     _loc1_ = true;
                  }
               }
               else if(charlayer.getChildAt(_loc2_).x > charlayer.getChildAt(_loc2_ + 1).x)
               {
                  charlayer.swapChildren(charlayer.getChildAt(_loc2_),charlayer.getChildAt(_loc2_ + 1));
                  _loc1_ = true;
               }
            }
            _loc2_++;
         }
         if(!_loc1_)
         {
            charmoved = false;
         }
      }

      public function finalBossPhase1() : *
      {
         audit_screen = new FX_audit_screen1();
         addChild(audit_screen);
         audit_screen.x = 320;
         audit_screen.y = 240;
         setChildIndex(audit_screen,getChildIndex(charlayer));
      }

      public function finalBossPhase2() : *
      {
         removeChild(audit_screen);
         audit_screen = null;
         audit_screen = new FX_audit_screen2();
         addChild(audit_screen);
         audit_screen.x = 320;
         audit_screen.y = 240;
         setChildIndex(audit_screen,getChildIndex(charlayer));
      }

      public function clownZombify(param1:Array) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         trace("clownZombify()",param1);
         for(_loc2_ in param1)
         {
            if(param1[_loc2_].owner == 1)
            {
               if(param1[_loc2_].head != ITEM.TRICKY)
               {
                  _loc3_ = Math.max(2,param1[_loc2_].hp * 2);
                  param1[_loc2_].weapon1 = param1[_loc2_].weapon2 = 1;
                  param1[_loc2_].head = ITEM.ZOMBIE;
                  resurrectChar(param1[_loc2_],false,_loc3_);
                  param1[_loc2_].animating = true;
                  param1[_loc2_].feet.visible = false;
                  param1[_loc2_].charclass = "CQB";
                  param1[_loc2_].body.gotoAndPlay("teleported");
               }
            }
            else
            {
               hurtChar(param1[_loc2_],param1[_loc2_],16,"shotgun",true,true);
            }
         }
      }

      public function getClosestEnemyCharTo(param1:*, param2:* = true) : *
      {
         var _loc3_:* = undefined;
         return getClosestCharTo(param1,"echar",param2);
      }

      public function clownZombifyEffect(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         _loc2_ = new SCREEN_ClownZombify();
         addChild(_loc2_);
         _loc2_.tgt_char = param1;
         _loc3_ = [];
         _loc3_[0] = getCharOnTile(param1.col - 1,param1.row);
         _loc3_[1] = getCharOnTile(param1.col + 1,param1.row);
         _loc3_[2] = getCharOnTile(param1.col,param1.row - 1);
         _loc3_[3] = getCharOnTile(param1.col,param1.row + 1);
         _loc3_[4] = getCharOnTile(param1.col - 1,param1.row - 1);
         _loc3_[5] = getCharOnTile(param1.col + 1,param1.row - 1);
         _loc3_[6] = getCharOnTile(param1.col - 1,param1.row + 1);
         _loc3_[7] = getCharOnTile(param1.col + 1,param1.row + 1);
         _loc3_[8] = getCharOnTile(param1.col - 2,param1.row);
         _loc3_[9] = getCharOnTile(param1.col + 2,param1.row);
         _loc3_[10] = getCharOnTile(param1.col,param1.row - 2);
         _loc3_[11] = getCharOnTile(param1.col,param1.row + 2);
         _loc4_ = _loc3_.length - 1;
         while(_loc4_ >= 0)
         {
            if(!(_loc3_[_loc4_] is Char))
            {
               _loc3_.splice(_loc4_,1);
            }
            _loc4_--;
         }
         param1.clown_hits = _loc3_;
         param1.feet.visible = false;
         param1.body.gotoAndPlay("death_explode");
      }

      public function repositionFlipAll() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         _loc1_ = 0;
         while(_loc1_ < charlayer.numChildren)
         {
            _loc2_ = charlayer.getChildAt(_loc1_);
            placeCharOnTile(_loc2_,10 - _loc2_.col,_loc2_.row);
            _loc2_.scaleX = -1 * _loc2_.scaleX;
            _loc1_++;
         }
      }
   }
}
