package
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;

   [Embed(source="/_assets/assets.swf", symbol="symbol293")]
   public dynamic class EquipMenu extends MovieClip
   {

      public var tf_id:TextField;

      public var chardata:*;

      public var tf_desc:TextField;

      public var armor:SimpleButton;

      public var char:Char;

      public var equipbuttons:Array;

      public var tf_class:TextField;

      public var engine:GameEngine;

      public var equip_target:String;

      public var tf_stats:TextField;

      public var closer:SimpleButton;

      public var hand1:SimpleButton;

      public var tf_classbonus:TextField;

      public var hand2:SimpleButton;

      public var head:SimpleButton;

      public function EquipMenu()
      {
         super();
         addFrameScript(0,frame1);
      }

      public function disableButtonListeners() : *
      {
         trace("EquipMenu > disableButtonListeners()");
         closer.removeEventListener(MouseEvent.CLICK,closeMenu);
         head.removeEventListener(MouseEvent.CLICK,clickedCategoryButton);
         armor.removeEventListener(MouseEvent.CLICK,clickedCategoryButton);
         hand1.removeEventListener(MouseEvent.CLICK,clickedCategoryButton);
         hand2.removeEventListener(MouseEvent.CLICK,clickedCategoryButton);
      }

      public function get gear_hand() : Array
      {
         return parent["gear_hand"];
      }

      public function enableButtonListeners() : *
      {
         trace("EquipMenu > enableButtonListeners()");
         closer.addEventListener(MouseEvent.CLICK,closeMenu);
         head.addEventListener(MouseEvent.CLICK,clickedCategoryButton);
         armor.addEventListener(MouseEvent.CLICK,clickedCategoryButton);
         hand1.addEventListener(MouseEvent.CLICK,clickedCategoryButton);
         hand2.addEventListener(MouseEvent.CLICK,clickedCategoryButton);
      }

      public function get gear_armo() : Array
      {
         return parent["gear_armo"];
      }

      public function clickedButton(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         _loc2_ = param1.currentTarget.id;
         equipItem(_loc2_);
         switchCategory(equip_target);
         _loc3_ = new _SFX_Flick();
         _loc3_.play();
      }

      public function showData(param1:*) : *
      {
         if(equip_target.substring(0,4) == "hand")
         {
            switch(param1)
            {
               case 1:
                  tf_desc.text = "COMBAT KNIFE  -  [ Melee Weapon ] AP:2 \n" + "A sharp knife. . . Used for combat. . .  DUH. \n\n  - RANGE: 1\n  - DAMAGE: 3\n\nTIP: melee attacks are 2x more likely to penetrate armor";
                  break;
               case 2:
                  tf_desc.text = "TRENCH KNIFE  -  [ Melee Weapon ] AP:2 \n" + "Big knife with a spiked knuckle guard. \n\n  - RANGE: 1\n  - DAMAGE: 4\n\nTIP: melee attacks are 2x more likely to penetrate armor";
                  break;
               case 3:
                  tf_desc.text = "HAND AXE  -  [ Melee Weapon ] AP:2 \n" + "When you want to bury the hatchet. In their face. \n\n  - RANGE: 1\n  - DAMAGE: 5\n\nTIP: melee attacks are 2x more likely to penetrate armor";
                  break;
               case 4:
                  tf_desc.text = "MACHETE  -  [ Melee Weapon ] AP:2 \n" + "Danny Trejo\'s weapon of choice. \n\n  - RANGE: 2\n  - DAMAGE: 4\n\nTIP: melee attacks are 2x more likely to penetrate armor";
                  break;
               case 5:
                  tf_desc.text = "KATANA  -  [ Melee Weapon ] AP:2 \n" + "Thai inscription says \"Crush, Destroy, Kills\" \n\n [ CLEAVING  ] Hits 2x3 area around target.\n\n  - RANGE: 1\n  - DAMAGE: 8\n  - LOCKED AP Cost: 2      (CQB\'s do not get AP reduction)";
                  break;
               case 6:
                  tf_desc.text = "WARNING SIGN  -  [ Melee Weapon ] AP:2 \n" + "If you can read this sign, you\'re already dead. \n\n [ PENETRATING ] Hits all targets in range.\n\n  - RANGE: 3\n  - DAMAGE: 8\n  - LOCKED AP Cost: 2      (CQB\'s do not get AP reduction)";
                  break;
               case 7:
                  tf_desc.text = "316 SWORD  -  [ Melee Weapon ] AP:3 \n" + "Purge the wicked with the instrument of Armageddon. \n\n [ ARMOR PIERCING ] Ignores enemy armor.\n\n  - RANGE: 2\n  - DAMAGE: 12 \n  - LOCKED AP Cost: 3      (CQB\'s do not get AP reduction)";
                  break;
               case 8:
                  tf_desc.text = "SANFORD\'S HOOK  -  [ Melee Weapon ] AP:2 \n" + "Excellent for gutting enemies from afar. \n\n [ THROWN WEAPON ] 50% harder to evade even at range.\n\n  - RANGE: 8\n  - DAMAGE: 4\n  - LOCKED AP Cost: 2      (CQB\'s do not get AP reduction)";
                  break;
               case 9:
                  tf_desc.text = "GLOCK 17  -  [ Pistol ] AP:2 \n" + "Compact, lightweight & reliable. Like a baby (whut?)\n\n  - RANGE: 4\n  - DAMAGE: 2\n";
                  break;
               case 10:
                  tf_desc.text = "BERETTA 92  -  [ Pistol ] AP:2 \n" + "Made by Italians to pack a little more \'OOMPH\'\n\n  - RANGE: 4\n  - DAMAGE: 3\n";
                  break;
               case 11:
                  tf_desc.text = "DESERT EAGLE  -  [ Pistol ] AP:2 \n" + "Super strong. Super shiny. Everyone loves the Deagle.\n\n  - RANGE: 4\n  - DAMAGE: 4\n";
                  break;
               case 12:
                  tf_desc.text = "SMITH & WESSON MODEL 500  -  [ Pistol ] AP:2 \n" + "The most powerful production model revolver today.\n . . . FOR REAL.\n\n [ ARMOR PIERCING ] Ignores enemy armor.\n\n  - RANGE: 4\n  - DAMAGE: 4\n";
                  break;
               case 13:
                  tf_desc.text = "SAWED-OFF  -  [ Shotgun ] AP:3 \n" + "Get those danged trespassers \"off o\' mah propertay!\"\n\n [ SPREAD SHOT ] Hits 2x3 area around target.\n               ( Warning: Splash damage can hurt your allies too )\n  - RANGE: 3\n  - DAMAGE: 8\n";
                  break;
               case 14:
                  tf_desc.text = "MOSSBERG 500  -  [ Shotgun ] AP:3 \n" + "Shoots magical bullets that make faces disappear!!\n\n [ SPREAD SHOT ] Hits 2x3 area around target.\n               ( Warning: Splash damage can hurt your allies too )\n  - RANGE: 4\n  - DAMAGE: 6\n";
                  break;
               case 15:
                  tf_desc.text = "AUTO-SHOTGUN  -  [ Shotgun ] AP:2 \n" + "Your best friend in the impending Zombie Apocalypse.\n\n [ RAPID FIRE ] Fires faster than other shotguns.\n [ SPREAD SHOT ] Hits 2x3 area around target.\n               ( Warning: Splash damage can hurt your allies too )\n  - RANGE: 4\n  - DAMAGE: 4\n";
                  break;
               case 16:
                  tf_desc.text = "INGRAM MAC-10  -  [ SMG ] AP:3 \n" + "9 out of 10 doctors agree that the MAC-10 gives your enemies the Recommended Dietary Allowance of Lead.\n\n";
                  if(parent["jhp"])
                  {
                     tf_desc.appendText("[ JHP Ammo ] 75% chance to stun enemy\n");
                  }
                  tf_desc.appendText("  - RANGE: 6\n  - DAMAGE: 6");
                  break;
               case 17:
                  tf_desc.text = "Heckler & Koch MP5  -  [ SMG ] AP:3 \n" + "This gun also shoots bullets, surpize, surprize. Booooooooring. I look at this gun and want to barf.\n\n";
                  if(parent["jhp"])
                  {
                     tf_desc.appendText("[ JHP Ammo ] 75% chance to stun enemy\n");
                  }
                  tf_desc.appendText("  - RANGE: 7\n  - DAMAGE: 5");
                  break;
               case 18:
                  tf_desc.text = "STEYR AUG  -  [ Rifle ] AP:3 \n" + "The rifle that decided that it did not want to look like all the other rifles. It\'s good friends with the FN P90.\n\n [ PRECISE ] Unlike other rifles, only hits one target.\n [ ARMOR PIERCING ] Ignores enemy armor.\n  - RANGE: 7\n  - DAMAGE: 5";
                  break;
               case 19:
                  tf_desc.text = "BREN GUN  -  [ Machine Gun ] AP:3 \n" + "This bipod mounted light machine gun transforms people into crimson hued Spongebob Squarepants.\n\n [ PENETRATING ] Hits all targets in range.\n               ( Warning: Splash damage can hurt your allies too )\n  - RANGE: 6\n  - DAMAGE: 12";
                  break;
               case 20:
                  tf_desc.text = "M60  -  [ Machine Gun ] AP:3 \n" + "Want to unleash your inner Rambo? Drop on by to the nearest Rob\'s Gun Shack and get your own M60 today!\n\n [ PENETRATING ] Hits all targets in range.\n               ( Warning: Splash damage can hurt your allies too )\n  - RANGE: 5\n  - DAMAGE: 16";
            }
         }
         else if(equip_target.substring(0,4) == "armo")
         {
            switch(param1)
            {
               case 1:
                  tf_desc.text = "GRAY SHIRT\n" + "If you can\'t decide what to wear, just go with gray.\n\n  - NO STAT BONUSES";
                  break;
               case 2:
                  tf_desc.text = "SLEEVELESS SHIRT\n" + "Casual wear for chilling with your homies.\n\n  - MAX HP + 2";
                  break;
               case 3:
                  tf_desc.text = "FUR-LINED JACKET\n" + "This trendy cover-up makes a statement: \n\"I WEAR ANIMALS\".\n\n  - MAX HP + 2";
                  break;
               case 4:
                  tf_desc.text = "BANDAGE\n" + "Chicks dig guys in bandages. True story.\n\n  - MAX HP + 2";
                  break;
               case 5:
                  tf_desc.text = "BLOODY BANDAGES\n" + ". . . but they\'re a grossed out by blood.\n\n  - MAX HP + 2";
                  break;
               case 6:
                  tf_desc.text = "VEST and KNIFE BELT\n" + "No. It\'s not an extra weapon. Purely aesthetic.\n\n  - AP GAIN + 1";
                  break;
               case 7:
                  tf_desc.text = "ASSAULT ARMOR\n" + "A stylish little number with elegant kevlar weave.\n\n  - ARMOR CLASS + 3\n  - MAX HP + 3";
                  break;
               case 8:
                  tf_desc.text = "AMMO and CAMO\n" + "Real men don\'t nead armor. They wear bullets.\n\n  - MAX AP + 2";
                  break;
               case 9:
                  tf_desc.text = "CHESTPLATE\n" + "Keeps your innards nice and safe. You can still get shot in the limbs, but at the very least you won\'t die from organ failure.\n\n  - ARMOR CLASS + 2\n  - MAX AP + 1";
                  break;
               case 10:
                  tf_desc.text = "1337 SUIT\n" + "Nothing says \"Bad-ass Killer Man\" like a suit and tie.\n\n  - ARMOR CLASS + 1\n  - MAX HP + 2";
                  break;
               case 11:
                  tf_desc.text = "WHITE TUXEDO\n" + "All you need now is a sexy blonde and a dry martini.\n\n  - ARMOR CLASS + 1\n  - MAX HP + 2\n  - AP GAIN + 2";
                  break;
               case 12:
                  tf_desc.text = "ATP COMBAT JACKET\n" + "The crossed straps are strategically placed to provide maximum protection to your vulnerable nipples.\n\n  - ARMOR CLASS + 2\n  - MAX HP + 4\n  - AP GAIN + 1";
                  break;
               case 13:
                  tf_desc.text = "HANK\'S TRENCH COAT\n" + "The sweat and blood encrusted in this coat have imbued it with incredible combat enhancing powers.\n\n [ DEFLECT ] If you\'re using a melee weapon you have \n                       a 75% chance to deflect any attack.\n  - ARMOR CLASS + 3\n  - MAX HP + 3\n  - MAX AP + 3  |  - AP GAIN + 1";
                  break;
               case 14:
                  tf_desc.text = "SANFORD\'S CAMO SHORTS\n" + "The shorts also come with Sanford\'s back tattoo. These are the best shorts EVAR!!!\n\n  - ARMOR CLASS + 2\n  - MAX HP + 1\n  - MAX AP + 2\n  - AP GAIN + 1";
                  break;
               case 15:
                  tf_desc.text = "DEIMOS\' TAC JACKET\n" + "The backpack does not contain communication gear. It contains hotdogs. . . And pie. . . mmMMMm. . . PIE.\n\n [ MARKSMANSHIP ] Your guns have +1 to range\n  - MAX AP + 1\n  - MAX HP - 1";
                  break;
               case 16:
                  tf_desc.text = "TATTERED RAGS\n" + "Tonight you hit the town. . . HOBO STYLE.\n\n  - MAX HP + 12";
                  break;
               case 17:
                  tf_desc.text = "BLOODY TATTERS\n" + "It\'s just a flesh wound.\n\n  - MAX HP + 12";
                  break;
               case 18:
                  tf_desc.text = "DARK TATTERS\n" + "The reaper left his cloak out. I took it. It was easy.\n\n  - MAX HP + 6\n  - ARMOR CLASS + 2";
                  break;
               case 19:
                  tf_desc.text = "HEAVY CHESTPLATE\n" + "Actually, it\'s not heavy at all. You wanna know why? \n. . . \'Cause It\'s made of mithril! MiiiiTHRiiiiLL!! >.<\n\n  [ HEAVY MASTERY ] Allows a CQB or Assault Class to\n                                       use 1 less AP on rifles & shotguns.\n  - MAX HP + 4\n  - ARMOR CLASS + 2";
                  break;
               case 20:
                  tf_desc.text = "SAUCY\'S FANCY SUIT\n" + "Made from 50% silk and 50% hatred of ragtime music.\nWARNING: DO NOT DRY CLEAN. DISHWASHER SAFE.\n\n  - MAX AP + 4\n  - AP GAIN + 3";
            }
         }
         else if(equip_target.substring(0,4) == "head")
         {
            switch(param1)
            {
               case 1:
                  tf_desc.text = "NO HEADGEAR\n" + "Not even a hat. Nothing. Also, you have NO HAIR.\n\n-  NO STAT BONUSES";
                  break;
               case 2:
                  tf_desc.text = "AMBER SHADES\n" + "$2 at the corner store. The ladies love it.\n\n  - MAX HP + 1";
                  break;
               case 3:
                  tf_desc.text = "GOGGLES\n" + ". . . and if you put them over your eyes they\'d actually serve a purpose.\n\n  - MAX HP + 2";
                  break;
               case 4:
                  tf_desc.text = "HEAD BANDAGE\n" + "We broke the bank on this one. Three-ply tissue paper, baby!\n\n  - MAX HP + 2";
                  break;
               case 5:
                  tf_desc.text = "BLOODY BANDAGES\n" + "Your head is bleeding. It\'s a sign of intelligence.\n\n  - MAX HP + 2";
                  break;
               case 6:
                  tf_desc.text = "NIGHT VISION GOGGLES\n" + "Comes with the Collector\'s Edition of Sphincter Cell.\n\n [ NIGHT VISION ] Allows you to see better in the dark\n  - AP GAIN + 1";
                  break;
               case 7:
                  tf_desc.text = "ASSAULT HELMET\n" + "People soon discovered that biker helmets are equally good at stopping bullets as it at stopping speeding concrete.\n\n  - ARMOR CLASS + 3\n  - MAX HP + 3";
                  break;
               case 8:
                  tf_desc.text = "BANDANA\n" + "The bandana used to be white but over time it\'s been tinted bright red by the blood of your enemies.\n\n  - MAX AP + 2";
                  break;
               case 9:
                  if(parent["advanced_tac"])
                  {
                     tf_desc.text = "ADVANCED TAC MASK\n" + "This plexiglass mask has a built-in bluetooth headset that allows you to chat with your friends even in the heat of combat. Comes with 1 month AT&T subscription.\n\n [ ADVANCED TAC SCAN ] Lets you see the HP, Armor Class, AP and AP Gain of your enemies\n - NO STAT BONUSES";
                  }
                  else
                  {
                     tf_desc.text = "TACTICAL MASK\n" + "This plexiglass mask has a built-in bluetooth headset that allows you to chat with your friends even in the heat of combat. Comes with 1 month AT&T subscription.\n\n [ TACTICAL SCAN ] Lets you see the HP and Armor Class of your enemies\n - NO STAT BONUSES";
                  }
                  break;
               case 10:
                  tf_desc.text = "1337 SHADES\n" + "Maximum SPF UV Protection brought to you by Bay-Ran.\n\n  - ARMOR CLASS + 1\n  - MAX HP + 2";
                  break;
               case 11:
                  tf_desc.text = "TERMINATOR SHADES\n" + "When you put on these sunglasses, a Heads-Up Display will prompt you to say \"Chill out, dick-wad.\"\n\n  - ARMOR CLASS + 1\n  - MAX HP + 2\n  - AP GAIN + 2";
                  break;
               case 12:
                  tf_desc.text = "ATP MASK\n" + "The asymmetric eyeshield was designed by Saiyan techs from planet Vegeta. It\'s style is over 9000!!!\n\n  - ARMOR CLASS + 2\n  - MAX HP + 4\n  - AP MAX + 1";
                  break;
               case 13:
                  tf_desc.text = "HANK\'S HEAD GEAR\n" + "You DO NOT want to see what\'s under there. It\'ll seriously @%!# you up.\n\n [ SHADOW DASH ] Teleport to a location for 1AP\n                                   Maximum range equals current AP.\n [ SHADOW DODGE ] Teleport away when hit\n  - ARMOR CLASS + 3  |  - MAX HP + 3\n  - MAX AP + 3  |  - AP GAIN + 1";
                  break;
               case 14:
                  tf_desc.text = "SANFORD\'S HEAD GEAR\n" + "Whoa!!! A lower lip?!? . . . And eyebrows??? \n. . He\'s got #@%&iNG EYEBROWSSSS MAN!!!\n\n [ HOOK SHOT ] Use the hook to pull an enemy to you\n  - ARMOR CLASS + 2\n  - MAX HP + 1\n  - MAX AP + 2\n  - AP GAIN + 1";
                  break;
               case 15:
                  tf_desc.text = "DEIMOS\' HEAD GEAR\n" + "The visor is a memento from the time Deimos lost to Andre Agassi in the Wimbledon semi-finals. Honest.\n\n [ MARKSMANSHIP ] Your guns have +1 to range\n  - MAX AP + 3\n  - MAX HP - 1";
                  break;
               case 16:
                  tf_desc.text = "CLOWN MAKE-UP\n" + "Can\'t sleep Clown\'ll eat me Can\'t sleep Clown\'ll eat me\nCan\'t sleep Clown\'ll eat me Can\'t sleep Clown\'ll eat me\n\n  [ CLOWN KILLS YOU ] You explode on death, dealing \n     massive damage to anything and anyone nearby.";
                  break;
               case 17:
                  tf_desc.text = "TRICKY\'S FACE\n" + "No. This is not a mask. This his actual FACE. . . You pulled a Hannibal man. YOU\'RE WEARING HIS FACE!!! . . psycho.\n\n [ BOUNCY ] Jump to a location for 1AP. \n                      Maximum jump range equals current AP.\n  - MAX HP + 6";
                  break;
               case 18:
                  tf_desc.text = "ZOMBIE HEAD\n" + "A few shots of T-Virus under the cheeks and around the mouth area will make you look mean and green.\n\n [ BLOODLUST ] You gain Full AP when you kill an enemy \n   with a melee weapon. Works once per turn.\n  - NO STAT BONUSES";
                  break;
               case 19:
                  tf_desc.text = "JESUS\' HEAD\n" + "Look into my eyes. Your soul is stained by the blood of the innocent. Feel their pain.\n\n [ MARKSMANSHIP ] Your guns have +1 to range\n  - MAX HP + 4\n  - ARMOR CLASS + 2";
                  break;
               case 20:
                  if(parent["advanced_tac"])
                  {
                     tf_desc.text = "SAUCY\'S HEAD\n" + "What\'s the point of a monocle? You\'re holding up a piece of glass with only the muscle power in your eyebrows and cheeks. That\'s so F$%*ING RETARDED!\n\n [ ADVANCED TAC SCAN ] Lets you see the HP, Armor Class, AP and AP Gain of your enemies\n  - MAX AP + 4\n  - AP GAIN + 3";
                  }
                  else
                  {
                     tf_desc.text = "SAUCY\'S HEAD\n" + "What\'s the point of a monocle? You\'re holding up a piece of glass with only the muscle power in your eyebrows and cheeks. That\'s so F$%*ING RETARDED!\n\n [ TACTICAL SCAN ] Lets you see the HP and Armor Class of your enemies\n  - MAX AP + 4\n  - AP GAIN + 3";
                  }
            }
         }
      }

      public function switchCategory(param1:*) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         if(equip_target != param1)
         {
            _loc3_ = new _SFX_click();
            _loc3_.play();
         }
         equip_target = param1;
         if(equip_target == "hand2")
         {
            char.body.hand1.gotoAndStop(chardata.weapon2);
         }
         else
         {
            char.body.hand1.gotoAndStop(chardata.weapon1);
         }
         for(_loc2_ in equipbuttons)
         {
            _loc4_ = equipbuttons[_loc2_];
            _loc5_ = this["gear_" + equip_target.substring(0,4)];
            _loc4_.item.visible = false;
            _loc4_.head.visible = gear_head[_loc4_.id] >= 0 && equip_target == "head";
            _loc4_.weapon.visible = gear_hand[_loc4_.id] >= 0 && equip_target.substring(0,4) == "hand";
            _loc4_.armor.visible = gear_armo[_loc4_.id] >= 0 && equip_target == "armor";
            _loc4_.armor_head.visible = gear_armo[_loc4_.id] >= 0 && equip_target == "armor";
            _loc4_.label.visible = _loc5_[_loc4_.id] >= 0;
            _loc4_.lock.visible = _loc5_[_loc4_.id] < 0;
            _loc4_.qty.visible = _loc5_[_loc4_.id] >= 0;
            _loc4_.qty.text = _loc5_[_loc4_.id];
            if(_loc5_[_loc4_.id] <= 0)
            {
               if(_loc5_[_loc4_.id] == 0)
               {
                  Util.addFilterToMC(_loc4_,Util.matrix_dark);
               }
               else
               {
                  Util.removeFilterFromMC(_loc4_);
               }
               _loc4_.mouseEnabled = false;
            }
            else
            {
               Util.removeFilterFromMC(_loc4_);
               _loc4_.mouseEnabled = true;
            }
            if(equip_target.substring(0,4) == "hand")
            {
               if(chardata["weapon" + equip_target.substring(4,5)] == _loc4_.id + 1)
               {
                  Util.addGlowFilterToMC(_loc4_);
                  _loc4_.mouseEnabled = false;
                  showData(_loc4_.id);
               }
            }
            else if(chardata[equip_target] == _loc4_.id)
            {
               Util.addGlowFilterToMC(_loc4_);
               _loc4_.mouseEnabled = false;
               showData(_loc4_.id);
            }
         }
      }

      public function makeEquipMenu() : *
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         char = new Char();
         addChild(char);
         char.x = 470;
         char.y = 256;
         char.feet.stop();
         char.body.gotoAndStop(1);
         updateChar();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               _loc3_ = new Button_equip();
               addChild(_loc3_);
               _loc3_.buttonMode = true;
               _loc3_.x = 125 + _loc2_ * 65;
               _loc3_.y = 95 + _loc1_ * 40;
               _loc3_.id = _loc1_ * 4 + _loc2_ + 1;
               _loc3_.addEventListener(MouseEvent.CLICK,clickedButton);
               _loc3_.label.mouseEnabled = false;
               _loc3_.qty.mouseEnabled = false;
               _loc3_.weapon.mouseEnabled = false;
               _loc3_.head.mouseEnabled = false;
               _loc3_.armor_head.mouseEnabled = false;
               _loc3_.weapon.gotoAndStop(1 + _loc3_.id);
               _loc3_.weapon.jhp.visible = parent["jhp"] && (_loc3_.id == ITEM.MP5 || _loc3_.id == ITEM.INGRAM);
               _loc3_.weapon.bg.visible = false;
               _loc3_.head.gotoAndStop(_loc3_.id);
               _loc3_.head.visible = false;
               _loc3_.armor.gotoAndStop(_loc3_.id);
               _loc3_.armor.mouseEnabled = false;
               _loc3_.armor.visible = false;
               _loc3_.qty.text = gear_hand[_loc3_.id];
               equipbuttons[_loc3_.id] = _loc3_;
               _loc2_++;
            }
            _loc1_++;
         }
         switchCategory("hand1");
      }

      public function closeMenu(param1:* = null) : *
      {
         var _loc2_:* = undefined;
         engine.setWeaponStats(chardata,chardata.weapon1);
         engine.allCharsAlpha(1);
         engine.paused = false;
         parent["nav"].visible = true;
         visible = false;
         if(param1 != null)
         {
            equip_target = "hand1";
            hand1.alpha = 1;
            hand2.alpha = 0.3;
            head.alpha = 0.3;
            armor.alpha = 0.3;
         }
         _loc2_ = new _SFX_Close();
         _loc2_.play();
         disableButtonListeners();
      }

      public function get gear_head() : Array
      {
         return parent["gear_head"];
      }

      internal function frame1() : *
      {
         equipbuttons = [];
         equip_target = "hand1";
         chardata = {
            "weapon1":20,
            "weapon2":11,
            "armor":7,
            "head":16,
            "id":4
         };
         enableButtonListeners();
         makeEquipMenu();
      }

      public function get player_chardata() : *
      {
         return parent["player_chardata"];
      }

      public function setCharData(param1:*) : *
      {
         chardata = param1;
         tf_id.text = chardata.id;
         tf_class.text = chardata.charclass;
         updateChar();
         switchCategory(equip_target);
      }

      public function openMenu(param1:*) : *
      {
         setCharData(param1);
         enableButtonListeners();
         visible = true;
         parent["nav"].visible = false;
      }

      public function updateChar() : *
      {
         char.body.head.gotoAndStop(chardata.head);
         char.body.armor.gotoAndStop(chardata.armor);
         char.body.hand1.gotoAndStop(chardata.weapon1 + 1);
         tf_stats.text = "HP MAX : " + chardata.hp_max + "\nAP MAX : " + chardata.ap_max + "\nAP GAIN : " + chardata.ap_gain + " (per turn)" + "\n\nArmor Class: " + chardata.armorclass + "\n      (" + Math.ceil(chardata.armorclass / 12 * 100) + "% block)";
         switch(chardata.charclass)
         {
            case "CQB":
               tf_classbonus.text = "CLASS BONUS \n-Less 1 AP to use Pistols\n-Less 1 AP to use Melee";
               break;
            case "Assault":
               tf_classbonus.text = "CLASS BONUS \n-Less 1 AP to use SMG\'s\n-Less 1 AP to use Pistols";
               break;
            case "Heavy":
               tf_classbonus.text = "CLASS BONUS \n-Less 1 AP to use Shotguns\n-Less 1 AP to use Rifles";
         }
      }

      public function clickedCategoryButton(param1:*) : *
      {
         switchCategory(param1.currentTarget.name);
         head.alpha = 0.3 + int(param1.currentTarget == head);
         armor.alpha = 0.3 + int(param1.currentTarget == armor);
         hand1.alpha = 0.3 + int(param1.currentTarget == hand1);
         hand2.alpha = 0.3 + int(param1.currentTarget == hand2);
      }

      public function equipItem(param1:*) : *
      {
         var n:* = param1;
         try
         {
            if(equip_target.substring(0,4) == "hand")
            {
               if(gear_hand[n] <= 0)
               {
                  return false;
               }
               gear_hand[chardata["weapon" + equip_target.substring(4,5)] - 1] = gear_hand[chardata["weapon" + equip_target.substring(4,5)] - 1] + 1;
               gear_hand[n] = gear_hand[n] - 1;
               chardata["weapon" + equip_target.substring(4,5)] = n + 1;
               player_chardata[chardata.id - 1].weapon1 = chardata.weapon1;
               player_chardata[chardata.id - 1].weapon2 = chardata.weapon2;
            }
            else
            {
               if(this["gear_" + equip_target.substring(0,4)][n] <= 0)
               {
                  return false;
               }
               if(equip_target == "head")
               {
                  if(n == ITEM.NVG)
                  {
                     engine.nvgOn();
                  }
                  else if(chardata[equip_target] == ITEM.NVG)
                  {
                     engine.nvgOff();
                  }
               }
               this["gear_" + equip_target.substring(0,4)][chardata[equip_target]] = this["gear_" + equip_target.substring(0,4)][chardata[equip_target]] + 1;
               this["gear_" + equip_target.substring(0,4)][n] = this["gear_" + equip_target.substring(0,4)][n] - 1;
               player_chardata[chardata.id - 1][equip_target] = n;
               chardata[equip_target] = n;
            }
         }
         catch(e:*)
         {
            trace(e);
         }
         updateChar();
      }
   }
}
