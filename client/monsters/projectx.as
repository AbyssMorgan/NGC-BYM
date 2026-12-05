package monsters {
	
	import com.monsters.monsters.creeps.ProjectX;

	public class projectx {

		public const DATA:Object = {
			"index":12,
			"page":3,
			"order":4,
			"resource":4096000,
			"time":3600 * 62,
			"level":3,
			"name":"#m_projectx#",
			"classType":ProjectX,
			"description":"mon_projectxdesc",
			"stream":["mon_projectxstream","mon_projectxstreambody","quests/monster11.png"],
			"trainingCosts":[
				[4096000, 3600 * 24], // Level 2
				[7000000, 3600 * 36], // Level 3
				[12000000, 3600 * 48], // Level 4
				[18000000, 3600 * 96], // Level 5
				[24000000, 3600 * 128], // Level 6
				[48000000, 3600 * 160], // Level 7
				[96000000, 3600 * 192], // Level 8
				[192000000, 3600 * 224], // Level 9
				[384000000, 3600 * 256], // Level 10
				[768000000, 3600 * 288], // Level 11
				[1536000000, 3600 * 320], // Level 12
			],
			"props":{
				"speed":[
					0.90, // Level 1
					0.90, // Level 2
					1.00, // Level 3
					1.20, // Level 4
					1.20, // Level 5
					1.30, // Level 6
					1.30, // Level 7
					1.40, // Level 8
					1.40, // Level 9
					1.50, // Level 10
					1.60, // Level 11
					1.70, // Level 12
				],
				"health":[
					1800, // Level 1
					1900, // Level 2
					1950, // Level 3
					2000, // Level 4
					2100, // Level 5
					2200, // Level 6
					2400, // Level 7
					2600, // Level 8
					2800, // Level 9
					3000, // Level 10
					3200, // Level 11
					3400, // Level 12
				],
				"damage":[
					1200, // Level 1
					1400, // Level 2
					1600, // Level 3
					1800, // Level 4
					2000, // Level 5
					2200, // Level 6
					2400, // Level 7
					2600, // Level 8
					2800, // Level 9
					3000, // Level 10
					3200, // Level 11
					3400, // Level 12
				],
				"cTime":[
					1384, // Level 1
				],
				"cResource":[
					60000, // Level 1
					90000, // Level 2
					135000, // Level 3
					180000, // Level 4
					234000, // Level 5
					280000, // Level 6
					560000, // Level 7
					1120000, // Level 8
					2240000, // Level 9
					4480000, // Level 10
					8960000, // Level 11
					17920000, // Level 12
				],
				"cStorage":[
					70, // Level 1
				],
				"bucket":[
					70, // Level 1
				],
				"targetGroup":[4],
				"hTime":[
					415, // Level 1
				],
				"hResource":[
					18000, // Level 1
					27000, // Level 2
					40500, // Level 3
					54000, // Level 4
					70200, // Level 5
					84000, // Level 6
					168000, // Level 7
					336000, // Level 8
					672000, // Level 9
					1344000, // Level 10
					2688000, // Level 11
					5376000, // Level 12
				]
			}
		};
		
	}
}