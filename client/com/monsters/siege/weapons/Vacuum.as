package com.monsters.siege.weapons
{
	import com.monsters.siege.SiegeWeaponProperty;
	import com.monsters.siege.SiegeWeapons;
	import flash.events.TimerEvent;
	import flash.utils.Timer;
	
	public class Vacuum extends SiegeWeapon implements IDurable
	{
		
		public static const ID:String = "vacuum";
		
		public static const LOOT_BONUS:String = "siegeWeaponLootBonus";
		
		public static var target:BFOUNDATION;
		
		public var hose:VacuumHose;

		private var _vacuumTimer:Timer;
		
		public function Vacuum()
		{
			weaponID = ID;
			dropTarget = DROPZONE.SIEGEWEAPON_GROUND;
			super();
			addProperty(LOOT_BONUS, new SiegeWeaponProperty([
				250000,
				500000,
				750000,
				1000000,
				1500000,
				2000000,
				3000000,
				4000000,
				6000000,
				8000000,
				12000000,
				16000000,
				20000000,
				25000000,
				35000000,
				45000000,
				60000000,
				80000000,
				120000000,
				150000000
			],1));
			addProperty(DURABILITY, new SiegeWeaponProperty([
				60000,
				72000,
				78000,
				94000,
				103000,
				112000,
				146000,
				205000,
				290000,
				442000,
				675000,
				1020000,
				1550000,
				2400000,
				3650000,
				5500000,
				8500000,
				12500000,
				20000000,
				25000000,
			],2));
			addProperty(DURATION, new SiegeWeaponProperty([
				30,
				35,
				40,
				45,
				50,
				60,
				65,
				70,
				80,
				85,
				90,
				96,
				102,
				108,
				115,
				122,
				130,
				138,
				147,
				156,
			],3));
			addProperty(RANGE, new SiegeWeaponProperty([]));
			addProperty(UPGRADE_COSTS, new SiegeWeaponProperty([
				{"r1":36525, "r2":35451, "r3":35451, "r4":0, "time":7200},
				{"r1":72856, "r2":70713, "r3":70713, "r4":0, "time":11700},
				{"r1":145311, "r2":141038, "r3":141038, "r4":0, "time":18900},
				{"r1":289715, "r2":281194, "r3":281194, "r4":0, "time":28800},
				{"r1":576767, "r2":559803, "r3":559803, "r4":0, "time":49500},
				{"r1":1141625, "r2":1108047, "r3":1108047, "r4":0, "time":86400},
				{"r1":2211351, "r2":2146311, "r3":2146311, "r4":0, "time":259200},
				{"r1":3995477, "r2":3877963, "r3":3877963, "r4":0, "time":388800},
				{"r1":6194145, "r2":6011964, "r3":6011964, "r4":0, "time":475200},
				{"r1":7981712, "r2":7746956, "r3":7746956, "r4":0, "time":475200},
				{"r1":10285153, "r2":9982649, "r3":9982649, "r4":0, "time":475200},
				{"r1":13253343, "r2":12863541, "r3":12863541, "r4":0, "time":475200},
				{"r1":17078122, "r2":16575828, "r3":16575828, "r4":0, "time":475200},
				{"r1":22006694, "r2":21359445, "r3":21359445, "r4":0, "time":475200},
				{"r1":28357601, "r2":27523565, "r3":27523565, "r4":0, "time":475200},
				{"r1":36541315, "r2":35466587, "r3":35466587, "r4":0, "time":475200},
				{"r1":47086765, "r2":45701885, "r3":45701885, "r4":0, "time":475200},
				{"r1":60675524, "r2":58890987, "r3":58890987, "r4":0, "time":475200},
				{"r1":78185861, "r2":75886330, "r3":75886330, "r4":0, "time":475200},
				{"r1":100749502, "r2":97786358, "r3":97786358, "r4":0, "time":475200}
			]));
			addProperty(BUILD_COSTS, new SiegeWeaponProperty([
				{"r1":28648, "r2":14324, "r3":28648, "r4":0, "time":3600},
				{"r1":57143, "r2":28571, "r3":57143, "r4":0, "time":3400},
				{"r1":113970, "r2":56985, "r3":113970, "r4":0, "time":3200},
				{"r1":227228, "r2":113614, "r3":227228, "r4":0, "time":3000},
				{"r1":452367, "r2":226183, "r3":452367, "r4":0, "time":2800},
				{"r1":895392, "r2":447696, "r3":895392, "r4":0, "time":2600},
				{"r1":1734393, "r2":867197, "r3":1734393, "r4":0, "time":2400},
				{"r1":3133708, "r2":1566854, "r3":3133708, "r4":0, "time":2200},
				{"r1":4858153, "r2":2429077, "r3":4858153, "r4":0, "time":2000},
				{"r1":6260167, "r2":3130083, "r3":6260167, "r4":0, "time":1800},
				{"r1":7600000, "r2":3800000, "r3":7600000, "r4":0, "time":1700}, // Poziom 11
				{"r1":8945200, "r2":4472600, "r3":8945200, "r4":0, "time":1600},
				{"r1":10527945, "r2":5263973, "r3":10527945, "r4":0, "time":1500},
				{"r1":12391693, "r2":6195847, "r3":12391693, "r4":0, "time":1400},
				{"r1":14585266, "r2":7292633, "r3":14585266, "r4":0, "time":1300},
				{"r1":17166955, "r2":8583478, "r3":17166955, "r4":0, "time":1200},
				{"r1":20206779, "r2":10103390, "r3":20206779, "r4":0, "time":1100},
				{"r1":23783418, "r2":11891709, "r3":23783418, "r4":0, "time":1000},
				{"r1":27995091, "r2":13997546, "r3":27995091, "r4":0, "time":900},
				{"r1":35000000, "r2":17500000, "r3":35000000, "r4":0, "time":900} // Poziom 20
			]));
			canUseInOutposts = true;
		}
		
		public static function getHose() : VacuumHose
		{
			var _loc1_:SiegeWeapon = SiegeWeapons.activeWeapon;
			if(Boolean(_loc1_) && _loc1_ is Vacuum)
			{
				return Vacuum(_loc1_).hose;
			}
			return null;
		}
		
		public static function getTarget() : BFOUNDATION
		{
			var _loc1_:SiegeWeapon = SiegeWeapons.activeWeapon;
			if(Boolean(_loc1_) && _loc1_ is Vacuum)
			{
				return Vacuum(_loc1_).hose._target;
			}
			return null;
		}
		
		override public function canFire() : Boolean
		{
			return super.canFire() && this.findTarget() != null;
		}
		
		public function get lootBonus() : int
		{
			return getProperty(LOOT_BONUS).getValueForLevel(level);
		}
		
		public function get durability() : int
		{
			return getProperty(DURABILITY).getValueForLevel(level);
		}
		
		public function get activeDurability() : Number
		{
			if(this.hose)
			{
				return this.hose.health;
			}
			return 0;
		}
		
		override public function activate(param1:Number, param2:Number) : Boolean
		{
			var _loc3_:BFOUNDATION = this.findTarget();
			if(!_loc3_ || Boolean(this.hose))
			{
				print("Could not start Vacuum, either no valid target or the weapon is already on");
				return false;
			}
			return super.activate(param1,param2);
		}
		
		override public function onActivation(param1:Number, param2:Number) : void
		{
			var _loc3_:BFOUNDATION = this.findTarget();
			if(!_loc3_ || Boolean(this.hose))
			{
				print("Could not start Vacuum, either no valid target or the weapon is already on");
				return;
			}
			this.hose = new VacuumHose(_loc3_, this.durability, this.lootBonus);
			if(this._vacuumTimer)
			{
				this._vacuumTimer.stop();
				this._vacuumTimer.removeEventListener(TimerEvent.TIMER,this.onTimer);
				this._vacuumTimer = null;
			}
			this._vacuumTimer = new Timer(GLOBAL.tickFastInterval);
			this._vacuumTimer.addEventListener(TimerEvent.TIMER,this.onTimer,false,0,true);
			this._vacuumTimer.start();
			Vacuum.target;
		}
		
		protected function onTimer(param1:TimerEvent) : void
		{
			if(this.hose)
			{
				this.hose.tick();
			}
		}
		
		override public function onDeactivation() : void
		{
			if(this._vacuumTimer)
			{
				this._vacuumTimer.stop();
				this._vacuumTimer.removeEventListener(TimerEvent.TIMER,this.onTimer);
				this._vacuumTimer = null;
			}
			if(this.hose)
			{
				this.hose.RemoveVacuum();
			}
			this.hose = null;
		}

		private function findTarget() : BFOUNDATION {
			var building:BFOUNDATION;
			for each(building in BASE._buildingsSuck){
				if(building.health > 0){
					return building;
				}
			}
			return null;
		}
	}
}
