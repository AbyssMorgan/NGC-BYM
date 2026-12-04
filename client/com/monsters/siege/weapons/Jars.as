package com.monsters.siege.weapons
{
	import com.cc.utils.SecNum;
	import com.monsters.siege.SiegeWeaponProperty;
	import com.monsters.siege.SiegeWeapons;
	import flash.events.TimerEvent;
	import flash.utils.Timer;
	
	public class Jars extends SiegeWeapon implements IDurable
	{
		
		public static const ID:String = "jars";
		
		public static const CRACKING_SOUNDS:Vector.<String> = Vector.<String>(["othersounds/glass_cracking_1.mp3","othersounds/glass_cracking_2.mp3","othersounds/glass_cracking_3.mp3","othersounds/glass_cracking_4.mp3"]);
		
		public static const EXPLODE_SOUNDS:Vector.<String> = Vector.<String>(["othersounds/glass_explode_1.mp3","othersounds/glass_explode_2.mp3"]);
		
		public static const LAND_SOUNDS:Vector.<String> = Vector.<String>(["othersounds/jar_land_2.mp3"]);
		
		public static const JAR_GRAPHIC:String = "jarAnimation";
		
		public static const JAR_GRAPHIC_URL:String = "effects/jar_anim.png";
		
		public static const JAR_GRAPHIC_WIDTH:int = 163;
		
		public static const JAR_GRAPHIC_HEIGHT:int = 150;
		
		public static const JAR_GRAPHIC_FRAMES:int = 23;
		
		private var _targets:Vector.<BTOWER>;
		
		private var _activeTimer:Timer;
		
		public function Jars()
		{
			weaponID = ID;
			dropTarget = DROPZONE.SIEGEWEAPON_BUILDINGS;
			super();
			addProperty(RANGE, new SiegeWeaponProperty([
				240,
				260,
				280,
				300,
				320,
				340,
				360,
				380,
				400,
				420,
				450,
				480,
				510,
				540,
				570,
				600,
				650,
				700,
				750,
				800
			],1));
			addProperty(DURABILITY, new SiegeWeaponProperty([
				20000,
				30000,
				45000,
				70000,
				110000,
				135000,
				165000,
				205000,
				255000,
				315000,
				389118,
				480675,
				593775,
				733486,
				906071,
				1119265,
				1382621,
				1707944,
				2109813,
				2606239
			],2));
			addProperty(DURATION, new SiegeWeaponProperty([
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0
			]));
			addProperty(UPGRADE_COSTS, new SiegeWeaponProperty([
				{"r1":54788, "r2":73051, "r3":54788, "r4":0, "time":8100},
				{"r1":94981, "r2":126642, "r3":94981, "r4":0, "time":13500},
				{"r1":164651, "r2":219534, "r3":164651, "r4":0, "time":19800},
				{"r1":285371, "r2":380495, "r3":285371, "r4":0, "time":30600},
				{"r1":494329, "r2":659106, "r3":494329, "r4":0, "time":51300},
				{"r1":854888, "r2":1139850, "r3":854888, "r4":0, "time":86400},
				{"r1":1471266, "r2":1961688, "r3":1471266, "r4":0, "time":216000},
				{"r1":2497108, "r2":3329477, "r3":2497108, "r4":0, "time":302400},
				{"r1":4086751, "r2":5449001, "r3":4086751, "r4":0, "time":345600},
				{"r1":6188066, "r2":8250755, "r3":6188066, "r4":0, "time":388800},
				{"r1":9369830, "r2":12493108, "r3":9369830, "r4":0, "time":437400},
				{"r1":14187584, "r2":18916784, "r3":14187584, "r4":0, "time":492075},
				{"r1":21482520, "r2":28643369, "r3":21482520, "r4":0, "time":553584},
				{"r1":32528346, "r2":43371147, "r3":32528346, "r4":0, "time":622782},
				{"r1":49253686, "r2":65671617, "r3":49253686, "r4":0, "time":700630},
				{"r1":74578818, "r2":99438488, "r3":74578818, "r4":0, "time":788209},
				{"r1":112925560, "r2":150567527, "r3":112925560, "r4":0, "time":886735},
				{"r1":170989331, "r2":227985969, "r3":170989331, "r4":0, "time":997577},
				{"r1":258908181, "r2":345211237, "r3":258908181, "r4":0, "time":1122274},
				{"r1":392032916, "r2":522711106, "r3":392032916, "r4":0, "time":1262558}
			]));
			addProperty(BUILD_COSTS, new SiegeWeaponProperty([
				{"r4":0, "r1":42971, "r2":42971, "r3":21486, "time":3600},
				{"r4":0, "r1":74495, "r2":74495, "r3":37248, "time":3400},
				{"r4":0, "r1":129138, "r2":129138, "r3":64569, "time":3200},
				{"r4":0, "r1":223821, "r2":223821, "r3":111910, "time":3000},
				{"r4":0, "r1":387710, "r2":387710, "r3":193855, "time":2800},
				{"r4":0, "r1":670501, "r2":670501, "r3":335250, "time":2600},
				{"r4":0, "r1":1153934, "r2":1153934, "r3":576967, "time":2400},
				{"r4":0, "r1":1958516, "r2":1958516, "r3":979258, "time":2200},
				{"r4":0, "r1":3205295, "r2":3205295, "r3":1602648, "time":2000},
				{"r4":0, "r1":4853386, "r2":4853386, "r3":2426693, "time":1800},
				{"r4":0, "r1":6839896, "r2":6839896, "r3":3419948, "time":1700},
				{"r4":0, "r1":9639491, "r2":9639491, "r3":4819746, "time":1600},
				{"r4":0, "r1":13584972, "r2":13584972, "r3":6792486, "time":1500},
				{"r4":0, "r1":19145354, "r2":19145354, "r3":9572677, "time":1400},
				{"r4":0, "r1":26981622, "r2":26981622, "r3":13490811, "time":1300},
				{"r4":0, "r1":38025303, "r2":38025303, "r3":19012652, "time":1200},
				{"r4":0, "r1":53589207, "r2":53589207, "r3":26794604, "time":1100},
				{"r4":0, "r1":75523477, "r2":75523477, "r3":37761739, "time":1000},
				{"r4":0, "r1":106435527, "r2":106435527, "r3":53217764, "time":900},
				{"r4":0, "r1":150000000, "r2":150000000, "r3":75000000, "time":900}
			]));
			SPRITES.SetupSprite(JAR_GRAPHIC);
		}
		
		override public function get logMessage() : String
		{
			return KEYS.Get("attack_log_siegeplural",{
				"v1":level,
				"v2":name
			});
		}
		
		public function get durability() : int
		{
			return getProperty(DURABILITY).getValueForLevel(level);
		}
		
		public function get activeDurability() : Number
		{
			var _loc4_:SecNum = null;
			var _loc1_:Number = 0;
			var _loc2_:uint = this._targets.length;
			var _loc3_:int = 0;
			while(_loc3_ < _loc2_)
			{
				_loc4_ = this._targets[_loc3_]._jarHealth;
				if(_loc4_)
				{
				_loc1_ += _loc4_.Get();
				}
				_loc3_++;
			}
			return _loc1_ / (_loc2_ * this.durability) * this.durability;
		}
		
		override public function onActivation(param1:Number, param2:Number) : void
		{
			SPRITES.SetupSprite(JAR_GRAPHIC);
			this._targets = this.getValidTargets(param1,param2);
			var _loc3_:int = 0;
			while(_loc3_ < this._targets.length)
			{
				this._targets[_loc3_].ApplyJar(this.durability);
				_loc3_++;
			}
			this._activeTimer = new Timer(1000,duration);
			this._activeTimer.addEventListener(TimerEvent.TIMER,this.update);
			this._activeTimer.start();
		}
		
		private function update(param1:TimerEvent) : void
		{
			if(Boolean(SiegeWeapons.activeWeapon) && this.activeDurability <= 0)
			{
				SiegeWeapons.deactivateWeapon();
			}
		}
		
		override public function onDeactivation() : void
		{
			var _loc1_:int = 0;
			while(_loc1_ < this._targets.length)
			{
				this._targets[_loc1_].KillJar();
				_loc1_++;
			}
			this._activeTimer.removeEventListener(TimerEvent.TIMER,this.update);
			this._activeTimer.stop();
		}
		
		private function getValidTargets(param1:Number, param2:Number) : Vector.<BTOWER>
		{
			var _loc5_:* = undefined;
			var _loc3_:Vector.<BFOUNDATION> = new Vector.<BFOUNDATION>();
			BASE.GetBuildingOverlap(param1,param2,range,_loc3_);
			var _loc4_:Vector.<BTOWER> = new Vector.<BTOWER>();
			for each(_loc5_ in _loc3_)
			{
				if(_loc5_ is BTOWER)
				{
				_loc4_.push(_loc5_);
				}
			}
			return _loc4_;
		}
	}
}