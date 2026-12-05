package monsters {

	import com.monsters.monsters.creeps.Bolt;

	public class bolt {

		public const DATA:Object = {
			"index":3,
			"page":1,
			"order":3,
			"resource":16000,
			"time":3600 * 2,
			"level":1,
			"name":"#m_bolt#",
			"classType":Bolt,
			"description":"mon_boltdesc",
			"stream":["mon_boltstream","mon_boltstreambody","quests/monster3.png"],
			"trainingCosts":[
				[16000, 3600 * 4], // Level 2
				[32000, 3600 * 6], // Level 3
				[48000, 3600 * 8], // Level 4
				[96000, 3600 * 12], // Level 5
				[144000, 3600 * 16], // Level 6
				[288000, 3600 * 20], // Level 7
				[576000, 3600 * 24], // Level 8
				[1152000, 3600 * 30], // Level 9
				[2304000, 3600 * 34], // Level 10
				[4608000, 3600 * 38], // Level 11
				[9216000, 3600 * 42], // Level 12
			],
			"props":{
				"speed":[
					2.50, // Level 1
					2.55, // Level 2
					2.60, // Level 3
					2.80, // Level 4
					3.00, // Level 5
					3.20, // Level 6
					3.30, // Level 7
					3.40, // Level 8
					3.50, // Level 9
					3.60, // Level 10
					3.70, // Level 11
					3.80, // Level 12
				],
				"health":[
					450, // Level 1
					480, // Level 2
					510, // Level 3
					540, // Level 4
					570, // Level 5
					600, // Level 6
					630, // Level 7
					660, // Level 8
					690, // Level 9
					750, // Level 10
					810, // Level 11
					870, // Level 12
				],
				"damage":[
					15, // Level 1
					20, // Level 2
					25, // Level 3
					35, // Level 4
					45, // Level 5
					55, // Level 6
					70, // Level 7
					90, // Level 8
					120, // Level 9
					150, // Level 10
					180, // Level 11
					210, // Level 12
				],
				"cTime":[
					23, // Level 1
				],
				"cResource":[
					350, // Level 1
					675, // Level 2
					1015, // Level 3
					1400, // Level 4
					1800, // Level 5
					2400, // Level 6
					2800, // Level 7
					3200, // Level 8
					3600, // Level 9
					4000, // Level 10
					4400, // Level 11
					4800, // Level 12
				],
				"cStorage":[
					15, // Level 1
				],
				"bucket":[
					15, // Level 1
				],
				"targetGroup":[3],
				"hTime":[
					7, // Level 1
				],
				"hResource":[
					105, // Level 1
					203, // Level 2
					305, // Level 3
					420, // Level 4
					540, // Level 5
					720, // Level 6
					900, // Level 7
					1200, // Level 8
					2500, // Level 9
					3500, // Level 10
					4500, // Level 11
					5500, // Level 12
				]
			}
		};
		
	}
}