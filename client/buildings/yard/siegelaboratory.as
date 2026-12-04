package buildings.yard {

	import com.cc.utils.SecNum;
	import flash.geom.Point;
	import flash.geom.Rectangle;
	import com.monsters.siege.SiegeLab;

	public class siegelaboratory {

		public static const DATA:Object = {
			"id":134,
			"group":2,
			"order":8,
			"buildStatus":0,
			"type":"special",
			"name":"#b_siegeworks#",
			"size":90,
			"attackgroup":2,
			"tutstage":200,
			"sale":0,
			"description":"b_siegeworks_desc",
			"block":true,
			"cls":SiegeLab,
			"hitCls":siegeLabHit,
			"costs":[
				{"r1":new SecNum(600000), "r2":new SecNum(600000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(43200), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 1
				{"r1":new SecNum(1200000), "r2":new SecNum(1200000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(64800), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 2
				{"r1":new SecNum(1800000), "r2":new SecNum(1800000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(86400), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 3
				{"r1":new SecNum(2400000), "r2":new SecNum(2400000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(129600), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 4
				{"r1":new SecNum(3000000), "r2":new SecNum(3000000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(172800), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 5
				{"r1":new SecNum(4000000), "r2":new SecNum(4000000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(216000), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 6
				{"r1":new SecNum(5000000), "r2":new SecNum(5000000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(259200), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 7
				{"r1":new SecNum(6000000), "r2":new SecNum(6000000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(302400), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 8
				{"r1":new SecNum(7500000), "r2":new SecNum(7500000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(345600), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 9
				{"r1":new SecNum(9000000), "r2":new SecNum(9000000), "r3":new SecNum(0), "r4":new SecNum(0), "time":new SecNum(86400 * 5), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1]]}, // Level 10
				{"r1":new SecNum(500000000), "r2":new SecNum(500000000), "r3":new SecNum(500000000), "r4":new SecNum(0), "time":new SecNum(86400 * 6), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,3]]}, // Level 11
				{"r1":new SecNum(1000000000), "r2":new SecNum(1000000000), "r3":new SecNum(1000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 7), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,4]]}, // Level 12
				{"r1":new SecNum(2000000000), "r2":new SecNum(2000000000), "r3":new SecNum(2000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 8), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,5]]}, // Level 13
				{"r1":new SecNum(4000000000), "r2":new SecNum(4000000000), "r3":new SecNum(4000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 9), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,6]]}, // Level 14
				{"r1":new SecNum(6000000000), "r2":new SecNum(6000000000), "r3":new SecNum(6000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 10), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,7]]}, // Level 15
				{"r1":new SecNum(8000000000), "r2":new SecNum(8000000000), "r3":new SecNum(8000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 11), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,8]]}, // Level 16
				{"r1":new SecNum(10000000000), "r2":new SecNum(10000000000), "r3":new SecNum(10000000000), "r4":new SecNum(0), "time":new SecNum(86400 * 12), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,9]]}, // Level 17
				{"r1":new SecNum(12000000000), "r2":new SecNum(12000000000), "r3":new SecNum(12000000000), "r4":new SecNum(0), "r6": new SecNum(1), "time":new SecNum(86400 * 13), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,10]]}, // Level 18
				{"r1":new SecNum(14000000000), "r2":new SecNum(14000000000), "r3":new SecNum(14000000000), "r4":new SecNum(0), "r6": new SecNum(2), "time":new SecNum(86400 * 14), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,11]]}, // Level 19
				{"r1":new SecNum(16000000000), "r2":new SecNum(16000000000), "r3":new SecNum(16000000000), "r4":new SecNum(0), "r6": new SecNum(5), "time":new SecNum(86400 * 15), "re":[[INFERNOQUAKETOWER.UNDERHALL_ID,1,1],[145,1,12]]}, // Level 20
			],
			"imageData":{
				"baseurl":"buildings/siegelaboratory/",
				"1":{
					"top":["top.1.v6.png",new Point(-69,-68)],
					"topdamaged":["top.1.damaged.v4.png",new Point(-66,-98)],
					"topdestroyed":["top.1.destroyed.png",new Point(-57,-44)],
					"anim":["anim1.v4.png",new Rectangle(-54,22,43,39),60],
					"anim2":["anim2.v3.png",new Rectangle(-24,-92,59,100),60],
					"anim3":["anim3.v3.png",new Rectangle(19,11,38,40),60],
					"shadow":["shadow.1.jpg",new Point(-50,4)],
					"shadowdamaged":["shadow.1.jpg",new Point(-50,4)],
					"shadowdestroyed":["shadow.1.jpg",new Point(-50,4)]
				}
			},
			"buildingbuttons":["siege_lab"],
			"upgradeImgData":{
				"baseurl":"buttons/buildings/",
				"1":{
					"img":"siege_lab.jpg"
				}
			},
			"quantity":[
				0, // Level 0
				1, // Level 1
				1, // Level 2
				1, // Level 3
				1, // Level 4
				1, // Level 5
				1, // Level 6
				1, // Level 7
				1, // Level 8
				1, // Level 9
				1, // Level 10
				1, // Level 11
				1, // Level 12
				1, // Level 13
				1, // Level 14
				1, // Level 15
				1, // Level 16
				1, // Level 17
				1, // Level 18
				1, // Level 19
				1, // Level 20
				1, // Level 21
				1, // Level 22
				1, // Level 23
				1, // Level 24
				1, // Level 25
			],
			"hp":[
				10000, // Level 1
				14400, // Level 2
				19200, // Level 3
				26100, // Level 4
				35300, // Level 5
				43200, // Level 6
				52000, // Level 7
				60000, // Level 8
				72000, // Level 9
				84000, // Level 10
				96000, // Level 11
				108000, // Level 12
				120000, // Level 13
				132000, // Level 14
				144000, // Level 15
				156000, // Level 16
				168000, // Level 17
				180000, // Level 18
				192000, // Level 19
				205000, // Level 20
			],
			"repairTime":[
				3600, // Level 1 
				3600, // Level 2
				3600, // Level 3
				3600, // Level 4
				3600, // Level 5
				3600, // Level 6
				3600, // Level 7
				3600, // Level 8
				3600, // Level 9
				3600, // Level 10
				3600, // Level 11
				3600, // Level 12
				3600, // Level 13
				3600, // Level 14
				3600, // Level 15
				3600, // Level 16
				3600, // Level 17
				3600, // Level 18
				3600, // Level 19
				3600, // Level 20
			]
		};
		
	}
}