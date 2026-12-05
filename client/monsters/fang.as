package monsters {
	
	import com.monsters.monsters.creeps.Fang;

	public class fang {

		public const DATA:Object = {
			"index":8,
			"page":2,
			"order":4,
			"resource":512000,
			"time":3600 * 40,
			"level":2,
			"name":"#m_fang#",
			"classType":Fang,
			"description":"mon_fangdesc",
			"stream":["mon_fangstream","mon_fangstreambody","quests/monster8.png"],
			"trainingCosts":[
				[512000, 3600 * 12], // Level 2
				[512000, 3600 * 16], // Level 3
				[756000, 3600 * 24], // Level 4
				[1024000, 3600 * 36], // Level 5
				[1440000, 3600 * 48], // Level 6
				[2880000, 3600 * 60], // Level 7
				[5760000, 3600 * 72], // Level 8
				[11520000, 3600 * 84], // Level 9
				[23040000, 3600 * 96], // Level 10
				[46080000, 3600 * 108], // Level 11
				[92160000, 3600 * 120], // Level 12
			],
			"props":{
				"speed":[
					1.10, // Level 1
					1.20, // Level 2
					1.30, // Level 3
					1.40, // Level 4
					1.50, // Level 5
					1.60, // Level 6
					1.70, // Level 7
					1.80, // Level 8
					1.90, // Level 9
					2.00, // Level 10
					2.10, // Level 11
					2.20, // Level 12
				],
				"health":[
					400, // Level 1
					450, // Level 2
					500, // Level 3
					550, // Level 4
					600, // Level 5
					650, // Level 6
					700, // Level 7
					750, // Level 8
					800, // Level 9
					850, // Level 10
					900, // Level 11
					950, // Level 12
				],
				"damage":[
					600, // Level 1
					600, // Level 2
					620, // Level 3
					660, // Level 4
					720, // Level 5
					800, // Level 6
					880, // Level 7
					960, // Level 8
					1040, // Level 9
					1120, // Level 10
					1200, // Level 11
					1280, // Level 12
				],
				"cTime":[
					450, // Level 1
					350, // Level 2
					250, // Level 3
					225, // Level 4
					195, // Level 5
					195, // Level 6
					175, // Level 7
					160, // Level 8
					145, // Level 9
					130, // Level 10
					115, // Level 11
					100, // Level 12
				],
				"cResource":[
					18000, // Level 1
					27000, // Level 2
					40500, // Level 3
					60500, // Level 4
					80000, // Level 5
					100000, // Level 6
					125000, // Level 7
					156250, // Level 8
					195313, // Level 9
					244141, // Level 10
					305176, // Level 11
					381470, // Level 12
				],
				"cStorage":[
					30, // Level 1
				],
				"bucket":[
					30, // Level 1
				],
				"targetGroup":[1],
				"hTime":[
					135, // Level 1
					105, // Level 2
					75, // Level 3
					68, // Level 4
					59, // Level 5
					59, // Level 6
					53, // Level 7
					50, // Level 8
					48, // Level 9
					46, // Level 10
					44, // Level 11
					42, // Level 12
				],
				"hResource":[
					5400, // Level 1
					8100, // Level 2
					12150, // Level 3
					18150, // Level 4
					24000, // Level 5
					30000, // Level 6
					37500, // Level 7
					46875, // Level 8
					58594, // Level 9
					73242, // Level 10
					87890, // Level 11
					102538, // Level 12
				]
			}
		};
		
	}
}