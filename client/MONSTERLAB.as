package
{
	import com.cc.utils.SecNum;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.geom.Rectangle;
	
	public class MONSTERLAB extends BFOUNDATION
	{
		
		public static var _open:Boolean = false;
		
		public static var _mcPopup:MONSTERLABPOPUP;
		
		public static var _powerupProps:Object = {};
		
		public var _field:BitmapData;
		
		public var _fieldBMP:Bitmap;
		
		public var _frameNumber:int;
		
		public var _animBitmap:BitmapData;
		
		public var _upgradeLevel:int = 0;
		
		public var _upgradeFinishTime:SecNum;
		
		public var _streamUpgradeCache:String = "";
		
		public function MONSTERLAB()
		{
			super();
			_type = 116;
			_footprint = [new Rectangle(0,0,100,100)];
			_gridCost = [[new Rectangle(0,0,100,100),10],[new Rectangle(10,10,80,80),200]];
			this.SetProps();
		}
      
		public static function Hide(param1:MouseEvent = null) : void
		{
			if(_open)
			{
				GLOBAL.BlockerRemove();
				SOUNDS.Play("close");
				BASE.BuildingDeselect();
				_open = false;
				GLOBAL._layerWindows.removeChild(_mcPopup);
				_mcPopup = null;
			}
		}
		
		public static function GetPuttyCost(param1:String, param2:int) : Number
		{
			if(_powerupProps)
			{
				if(_powerupProps[param1])
				{
					return _powerupProps[param1].costs[param2 - 1][0];
				}
			}
			return 0;
		}
		
		public static function GetTimeCost(param1:String, param2:int) : int
		{
			if(_powerupProps)
			{
				if(_powerupProps[param1])
				{
					return _powerupProps[param1].costs[param2 - 1][1];
				}
			}
			return 0;
		}
		
		public static function GetShinyCost(param1:String, param2:int) : Number
		{
			var _loc3_:int = STORE.GetTimeCost(GetTimeCost(param1,param2),false);
			var _loc4_:Number = Math.ceil(Math.pow(Math.sqrt(GetPuttyCost(param1,param2) / 2),0.75));
			return _loc3_ + _loc4_;
		}
      
		override public function SetProps() : void
		{
			super.SetProps();
			_powerupProps = {
				"C3":{
					"name":"lab_boltname",
					"order":1,
					"description":"lab_boltdesc",
					"ability":"Blink Range",
					"upgrade_description":"lab_boltdesc_u",
					"costs":[
						[48000, 60 * 60 * 24], // Level 1
						[72000, 60 * 60 * 24], // Level 2
						[108000, 60 * 60 * 24], // Level 3
						[432000, 60 * 60 * 24], // Level 4
						[1728000, 60 * 60 * 24], // Level 5
						[6912000, 60 * 60 * 24], // Level 6
						[27648000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						150, // Level 1
						300, // Level 2
						450, // Level 3
						600, // Level 4
						750, // Level 5
						900, // Level 6
						1050, // Level 7
					]
				},
				"C4":{
					"name":"lab_finkname",
					"order":2,
					"description":"lab_finkdesc",
					"ability":"Extra Target(s)",
					"upgrade_description":"lab_finkdesc_u",
					"costs":[
						[96000, 60 * 60 * 24], // Level 1
						[128000, 60 * 60 * 24], // Level 2
						[144000, 60 * 60 * 24], // Level 3
						[576000, 60 * 60 * 24], // Level 4
						[2304000, 60 * 60 * 24], // Level 5
						[9216000, 60 * 60 * 24], // Level 6
						[36864000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C7":{
					"name":"lab_banditoname",
					"order":3,
					"description":"lab_banditodesc",
					"ability":"Whirlwind",
					"upgrade_description":"lab_banditodesc_u",
					"costs":[
						[1000000, 60 * 60 * 24], // Level 1
						[1500000, 60 * 60 * 24], // Level 2
						[2000000, 60 * 60 * 24], // Level 3
						[8000000, 60 * 60 * 24], // Level 4
						[32000000, 60 * 60 * 24], // Level 5
						[128000000, 60 * 60 * 24], // Level 6
						[512000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1.0, // Level 1
						1.5, // Level 2
						2.0, // Level 3
						2.5, // Level 4
						3.0, // Level 5
						3.5, // Level 6
						4.0, // Level 7
					]
				},
				"C8":{
					"name":"lab_fangname",
					"order":4,
					"description":"lab_fangdesc",
					"ability":"Venom Damage",
					"upgrade_description":"lab_fangdesc_u",
					"costs":[
						[2000000, 60 * 60 * 24], // Level 1
						[3000000, 60 * 60 * 24], // Level 2
						[4500000, 60 * 60 * 24], // Level 3
						[18000000, 60 * 60 * 24], // Level 4
						[72000000, 60 * 60 * 24], // Level 5
						[288000000, 60 * 60 * 24], // Level 6
						[1152000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						0.1, // Level 1
						0.2, // Level 2
						0.3, // Level 3
						0.4, // Level 4
						0.5, // Level 5
						0.6, // Level 6
						0.7, // Level 7
					]
				},
				"C5":{
					"name":"lab_eyeraname",
					"order":5,
					"description":"lab_eyeradesc",
					"ability":"Airburst Bonus",
					"upgrade_description":"lab_eyeradesc_u",
					"costs":[
						[3560000, 60 * 60 * 24], // Level 1
						[4120000, 60 * 60 * 24], // Level 2
						[5120000, 60 * 60 * 24], // Level 3
						[20480000, 60 * 60 * 24], // Level 4
						[81920000, 60 * 60 * 24], // Level 5
						[327680000, 60 * 60 * 24], // Level 6
						[1310720000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						0.2, // Level 1
						0.3, // Level 2
						0.4, // Level 3
						0.5, // Level 4
						0.6, // Level 5
						0.7, // Level 6
						0.8, // Level 7
					]
				},
				"C9":{
					"name":"lab_brainname",
					"order":6,
					"description":"lab_braindesc",
					"ability":"s Cloak Delay",
					"upgrade_description":"lab_braindesc_u",
					"costs":[
						[3000000, 60 * 60 * 24], // Level 1
						[4500000, 60 * 60 * 24], // Level 2
						[6000000, 60 * 60 * 24], // Level 3
						[24000000, 60 * 60 * 24], // Level 4
						[96000000, 60 * 60 * 24], // Level 5
						[384000000, 60 * 60 * 24], // Level 6
						[1536000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						0, // Level 1
						4, // Level 2
						8, // Level 3
						12, // Level 4
						16, // Level 5
						20, // Level 6
						24, // Level 7
					]
				},
				"C10":{
					"name":"Additional health",
					"order":7,
					"description":"Increase health",
					"ability":"Additional health",
					"upgrade_description":"Increase health",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C11":{
					"name":"lab_projectxname",
					"order":8,
					"description":"lab_projectxdesc",
					"ability":"Acid Damage",
					"upgrade_description":"lab_projectxdesc_u",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C12":{
					"name":"lab_davename",
					"order":9,
					"description":"lab_davedesc",
					"ability":"Rocket Range",
					"upgrade_description":"lab_davedesc_u",
					"costs":[
						[15000000, 60 * 60 * 24], // Level 1
						[22500000, 60 * 60 * 24], // Level 2
						[33750000, 60 * 60 * 24], // Level 3
						[135000000, 60 * 60 * 24], // Level 4
						[540000000, 60 * 60 * 24], // Level 5
						[2160000000, 60 * 60 * 24], // Level 6
						[8640000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						140, // Level 1
						180, // Level 2
						220, // Level 3
						260, // Level 4
						300, // Level 5
						340, // Level 6
						380, // Level 7
					]
				},
				"C13":{
					"name":"lab_wormzername",
					"order":10,
					"description":"lab_wormzerdesc",
					"ability":"Splash Damage",
					"upgrade_description":"lab_wormzerdesc_u",
					"costs":[
						[10000000, 60 * 60 * 24], // Level 1
						[15000000, 60 * 60 * 24], // Level 2
						[22500000, 60 * 60 * 24], // Level 3
						[90000000, 60 * 60 * 24], // Level 4
						[360000000, 60 * 60 * 24], // Level 5
						[1440000000, 60 * 60 * 24], // Level 6
						[5760000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C14":{
					"name":"Additional damage multiplier",
					"order":11,
					"description":"Multiple fireball power",
					"ability":"multiplier",
					"upgrade_description":"Multiple fireball power",
					"costs":[
						[12000000, 60 * 60 * 24], // Level 1
						[18000000, 60 * 60 * 24], // Level 2
						[27000000, 60 * 60 * 24], // Level 3
						[108000000, 60 * 60 * 24], // Level 4
						[432000000, 60 * 60 * 24], // Level 5
						[1728000000, 60 * 60 * 24], // Level 6
						[6912000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						0.5, // Level 1
						1.0, // Level 2
						1.5, // Level 3
						2.0, // Level 4
						2.5, // Level 5
						3.0, // Level 6
						3.5, // Level 7
					]
				},
				"C15":{
					"name":"Additional speed",
					"order":12,
					"description":"Increase speed",
					"ability":"Additional speed",
					"upgrade_description":"Increase speed",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C16":{
					"name":"Additional speed",
					"order":13,
					"description":"Increase speed",
					"ability":"Additional speed",
					"upgrade_description":"Increase speed",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"C19":{
					"name":"Additional healing",
					"order":14,
					"description":"Increase healing power",
					"ability":"Additional healing",
					"upgrade_description":"Increase healing power",
					"costs":[
						[15000000, 60 * 60 * 24], // Level 1
						[22500000, 60 * 60 * 24], // Level 2
						[33750000, 60 * 60 * 24], // Level 3
						[135000000, 60 * 60 * 24], // Level 4
						[540000000, 60 * 60 * 24], // Level 5
						[2160000000, 60 * 60 * 24], // Level 6
						[8640000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"IC5":{
					"name":"Additional damage",
					"order":15,
					"description":"Increase damage",
					"ability":"Additional damage",
					"upgrade_description":"Increase damage",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"IC6":{
					"name":"Additional damage",
					"order":16,
					"description":"Increase damage",
					"ability":"Additional damage",
					"upgrade_description":"Increase damage",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"IC7":{
					"name":"Additional health",
					"order":17,
					"description":"Increase health",
					"ability":"Additional health",
					"upgrade_description":"Increase health",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				},
				"IC8":{
					"name":"Additional health",
					"order":18,
					"description":"Increase health",
					"ability":"Additional health",
					"upgrade_description":"Increase health",
					"costs":[
						[8000000, 60 * 60 * 24], // Level 1
						[12000000, 60 * 60 * 24], // Level 2
						[18000000, 60 * 60 * 24], // Level 3
						[72000000, 60 * 60 * 24], // Level 4
						[288000000, 60 * 60 * 24], // Level 5
						[1152000000, 60 * 60 * 24], // Level 6
						[4608000000, 60 * 60 * 24], // Level 7
					],
					"effect":[
						1, // Level 1
						2, // Level 2
						3, // Level 3
						4, // Level 4
						5, // Level 5
						6, // Level 6
						7, // Level 7
					]
				}
			};
		}
      
		override public function Click(param1:MouseEvent = null) : void
		{
			if(Boolean(_upgrading) && (!this._upgradeFinishTime || this._upgradeFinishTime.Get() == 0))
			{
				_upgrading = null;
			}
			super.Click(param1);
		}
		
		override public function Tick(param1:int) : void
		{
			super.Tick(param1);
			if(Boolean(_upgrading) && GLOBAL.Timestamp() >= this._upgradeFinishTime.Get())
			{
				this.FinishMonsterPowerup();
			}
			if(_open)
			{
				(_mcPopup as MONSTERLABPOPUP).Tick();
			}
		}
      
		override public function TickFast(param1:Event = null) : void
		{
			super.TickFast(param1);
			var remainingTime:int = _upgrading && this._upgradeFinishTime ? this._upgradeFinishTime.Get() - GLOBAL.Timestamp() : 0;
			var upgradeTitle:String = _upgrading && CREATURELOCKER._mainCreatures[_upgrading] ? KEYS.Get(CREATURELOCKER._mainCreatures[_upgrading].name) + " Lv " + this._upgradeLevel : "";
			UpdateUpgradeTimerLabel(remainingTime,upgradeTitle);
			if(_upgrading && GLOBAL._render && _countdownBuild.Get() + _countdownUpgrade.Get() == 0)
			{
				if((GLOBAL.mode == GLOBAL.e_BASE_MODE.BUILD || GLOBAL.mode == "help" || GLOBAL.mode == "view") && this._frameNumber % 3 == 0 && CREEPS._creepCount == 0)
				{
					AnimFrame(true);
				}
				else if(this._frameNumber % 10 == 0)
				{
					AnimFrame(true);
				}
			}
			++this._frameNumber;
		}
      
		override public function Constructed() : void
		{
			super.Constructed();
			GLOBAL._bLab = this;
		}
		
		override public function Upgrade() : Boolean
		{
			if(_upgrading)
			{
				GLOBAL.Message(KEYS.Get("lab_err_cantupgrade"));
				return false;
			}
			return super.Upgrade();
		}
		
		override public function Recycle() : void
		{
			if(_upgrading)
			{
				GLOBAL.Message(KEYS.Get("lab_err_cantrecycle"));
			}
			else
			{
				GLOBAL._bAcademy = null;
				super.Recycle();
			}
		}
      
		public function Show() : void
		{
			if(!_open)
			{
				_open = true;
				GLOBAL.BlockerAdd();
				_mcPopup = GLOBAL._layerWindows.addChild(new MONSTERLABPOPUP()) as MONSTERLABPOPUP;
				_mcPopup.Center();
				_mcPopup.ScaleUp();
			}
		}
      
		public function CanPowerup(param1:String, param2:int) : Object
		{
			if(GLOBAL.player.m_upgrades[param1] == null)
			{
				return {
					"error":true,
					"errorString":"Not Unlocked"
				};
			}
			if(Boolean(GLOBAL.player.m_upgrades[param1]) && GLOBAL.player.m_upgrades[param1].powerup == 7)
			{
				return {
					"error":true,
					"errorString":"Fully Powered Up"
				};
			}
			if(param2 > _lvl.Get())
			{
				return {
					"error":true,
					"errorString":"Upgrade Monster Lab"
				};
			}
			if(CREATURELOCKER._lockerData[param1] == null)
			{
				return {
					"error":true,
					"errorString":"Not Unlocked"
				};
			}
			if(CREATURELOCKER._lockerData[param1].t < 2)
			{
				return {
					"error":true,
					"errorString":"Not Unlocked"
				};
			}
			if(GLOBAL.player.m_upgrades[param1].level < param2 + 1)
			{
				return {
					"error":true,
					"errorString":"Needs Training"
				};
			}
			if(!BASE.Charge(3,_powerupProps[param1].costs[param2 - 1][0],true))
			{
				return {
					"error":true,
					"errorString":KEYS.Get("acad_err_putty")
				};
			}
			return {"error":false};
		}
      
		public function StartMonsterPowerup(param1:String, param2:int) : void
		{
			if(this.CanPowerup(param1,param2).error)
			{
				return;
			}
			BASE.Charge(3,GetPuttyCost(param1,param2));
			_upgrading = param1;
			this._upgradeFinishTime = new SecNum(GLOBAL.Timestamp() + GetTimeCost(param1,param2));
			this._upgradeLevel = param2;
			BASE.Save();
			LOGGER.Stat([49,param1.substr(1),param2]);
		}
		
		public function FinishMonsterPowerup() : void
		{
			var wasUpgrading:String = _upgrading;
			this._upgradeFinishTime = new SecNum(0);
			// Comment: Safe fix. Tries to access .powerup which doesn't exist on certain monsters
			if (GLOBAL.player && GLOBAL.player.m_upgrades && GLOBAL.player.m_upgrades[_upgrading]) 
			{
				GLOBAL.player.m_upgrades[_upgrading].powerup = this._upgradeLevel;
			}
			LOGGER.Stat([50,_upgrading.substr(1),this._upgradeLevel]);
			if(GLOBAL.mode == GLOBAL.e_BASE_MODE.BUILD)
			{
				this._streamUpgradeCache = _upgrading;
			}
			_upgrading = null;
			if(_open)
			{
				(_mcPopup as MONSTERLABPOPUP).Setup(wasUpgrading);
			}
			BASE.Save();
		}
      
		public function CancelMonsterPowerup(param1:MouseEvent) : void
		{
			if(_upgrading)
			{
				GLOBAL.Message(KEYS.Get("lab_confirmcancel",{
					"v1":KEYS.Get(CREATURELOCKER._creatures[_upgrading].name),
					"v2":KEYS.Get(_powerupProps[_upgrading].name)
				}),KEYS.Get("lab_confirmcancel_btn"),this.CancelMonsterPowerupB);
			}
		}
		
		public function CancelMonsterPowerupB() : void
		{
			POPUPS.Next();
			BASE.Charge(3,GetPuttyCost(_upgrading,this._upgradeLevel) * -1);
			var _loc1_:String = _upgrading;
			_upgrading = null;
			this._upgradeLevel = 0;
			this._upgradeFinishTime = new SecNum(0);
			_mcPopup.Setup(_loc1_);
			BASE.Save();
		}
		
		public function InstantMonsterPowerup(param1:String, param2:int) : void
		{
			var id:String = param1;
			var level:int = param2;
			var instantCost:int = GetShinyCost(id,level);
			if(BASE._credits.Get() < instantCost)
			{
				POPUPS.DisplayGetShiny();
				return;
			}
			GLOBAL.player.m_upgrades[id].powerup = level;
			this._upgradeLevel = level;
			LOGGER.Stat([48,id.substr(1),level]);
			if(GLOBAL.mode == GLOBAL.e_BASE_MODE.BUILD)
			{
				this._streamUpgradeCache = id;
			}
			if(_upgrading)
			{
				_upgrading = null;
			}
			BASE.Purchase("IPU",instantCost,"monsterlab");
		}
      
		override public function Setup(param1:Object) : void
		{
			super.Setup(param1);
			if(param1.upg)
			{
				_upgrading = param1.upg;
			}
			if(param1.upt)
			{
				this._upgradeFinishTime = new SecNum(param1.upt);
			}
			if(param1.upl)
			{
				this._upgradeLevel = param1.upl;
			}
			if(_countdownBuild.Get() <= 0)
			{
				GLOBAL._bLab = this;
			}
		}
		
		override public function Export() : Object
		{
			var _loc1_:Object = super.Export();
			if(_upgrading)
			{
				_loc1_.upg = _upgrading;
			}
			if(Boolean(this._upgradeFinishTime) && this._upgradeFinishTime.Get() > 0)
			{
				_loc1_.upt = this._upgradeFinishTime.Get();
			}
			if(this._upgradeLevel)
			{
				_loc1_.upl = this._upgradeLevel;
			}
			return _loc1_;
		}
	}
}
