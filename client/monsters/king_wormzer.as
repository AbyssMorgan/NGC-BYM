package monsters {
	
	import com.monsters.monsters.creeps.inferno.KingWormzer;

	public class king_wormzer {

		public const DATA:Object = {
			"index":8,
			"page":4,
			"order":1,
			"resource":4915200,
			"time":3600 * 72,
			"level":4,
			"name":"#m_king_wormzer#",
			"shortName":"#m_k_wormzer#",
			"classType":KingWormzer,
			"description":"mi_King_Wormzer_desc",
			"stream":["mi_King_Wormzer_stream","mi_King_Wormzer_streambody","quests/king_wormzer.png"],
			"trainingCosts":[
				[4915200, 3600 * 72], // Level 2
				[7268000, 3600 * 144], // Level 3
				[9296000, 3600 * 216], // Level 4
				[13624000, 3600 * 288], // Level 5
				[19248000, 3600 * 432], // Level 6
				[38496000, 3600 * 480], // Level 7
				[76992000, 3600 * 528], // Level 8
				[153984000, 3600 * 576], // Level 9
				[307968000, 3600 * 624], // Level 10
				[615936000, 3600 * 672], // Level 11
				[1231872000, 3600 * 720], // Level 12
			],
			"movement":"burrow",
			"pathing":"direct",
			"props":{
				"speed":[
					2.50, // Level 1
					2.60, // Level 2
					2.70, // Level 3
					2.80, // Level 4
					2.90, // Level 5
					3.00, // Level 6
					3.10, // Level 7
					3.20, // Level 8
					3.30, // Level 9
					3.40, // Level 10
					3.50, // Level 11
					3.60, // Level 12
				],
				"health":[
					6200, // Level 1
					7600, // Level 2
					8700, // Level 3
					10900, // Level 4
					13100, // Level 5
					16000, // Level 6
					18900, // Level 7
					21800, // Level 8
					24700, // Level 9
					27600, // Level 10
					30500, // Level 11
					33400, // Level 12
				],
				"damage":[
					1200, // Level 1
					1360, // Level 2
					1630, // Level 3
					1920, // Level 4
					2220, // Level 5
					2500, // Level 6
					2780, // Level 7
					3060, // Level 8
					3340, // Level 9
					3620, // Level 10
					3900, // Level 11
					4180, // Level 12
				],
				"cTime":[
					2700, // Level 1
				],
				"cResource":[
					425000, // Level 1
					476000, // Level 2
					580000, // Level 3
					700000, // Level 4
					910000, // Level 5
					1204000, // Level 6
					2408000, // Level 7
					4816000, // Level 8
					9632000, // Level 9
					19264000, // Level 10
					38528000, // Level 11
					77056000, // Level 12
				],
				"cStorage":[
					70, // Level 1
				],
				"bucket":[
					70, // Level 1
				],
				"targetGroup":[1],
				"hTime":[
					810, // Level 1
				],
				"hResource":[
					127500, // Level 1
					142800, // Level 2
					174000, // Level 3
					210000, // Level 4
					273000, // Level 5
					361200, // Level 6
					722400, // Level 7
					1444800, // Level 8
					2889600, // Level 9
					5779200, // Level 10
					11558400, // Level 11
					23116800, // Level 12
				]
			}
		};
		
	}
}