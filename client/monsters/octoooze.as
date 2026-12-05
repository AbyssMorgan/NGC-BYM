package monsters {

	public class octoooze {

		public const DATA:Object = {
			"index":2,
			"page":1,
			"order":2,
			"resource":8000,
			"time":3600 * 1,
			"level":1,
			"name":"#m_octoooze#",
			"description":"mon_octooozedesc",
			"stream":["mon_octooozestream","mon_octooozestreambody","quests/monster2.png"],
			"trainingCosts":[
				[8000, 3600 * 4], // Level 2
				[16000, 3600 * 6], // Level 3
				[24000, 3600 * 10], // Level 4
				[48000, 3600 * 16], // Level 5
				[64000, 3600 * 24], // Level 6
				[128000, 3600 * 30], // Level 7
				[256000, 3600 * 36], // Level 8
				[512000, 3600 * 42], // Level 9
				[1024000, 3600 * 48], // Level 10
				[2048000, 3600 * 54], // Level 11
				[4096000, 3600 * 60], // Level 12
			],
			"props":{
				"speed":[
					1.40, // Level 1
				],
				"health":[
					1000, // Level 1
					1100, // Level 2
					1300, // Level 3
					1450, // Level 4
					1600, // Level 5
					1800, // Level 6
					2000, // Level 7
					2200, // Level 8
					2400, // Level 9
					2600, // Level 10
					2800, // Level 11
					3000, // Level 12
				],
				"damage":[
					15, // Level 1
					15, // Level 2
					20, // Level 3
					25, // Level 4
					30, // Level 5
					35, // Level 6
					45, // Level 7
					55, // Level 8
					65, // Level 9
					80, // Level 10
					95, // Level 11
					110, // Level 12
				],
				"cTime":[
					15, // Level 1
					16, // Level 2
				],
				"cResource":[
					500, // Level 1
					900, // Level 2
					1350, // Level 3
					1800, // Level 4
					2100, // Level 5
					2500, // Level 6
					5000, // Level 7
					10000, // Level 8
					20000, // Level 9
					40000, // Level 10
					80000, // Level 11
					160000, // Level 12
				],
				"cStorage":[
					10, // Level 1
				],
				"bucket":[
					10, // Level 1
				],
				"targetGroup":[4],
				"hTime":[
					5, // Level 1
				],
				"hResource":[
					150, // Level 1
					270, // Level 2
					405, // Level 3
					540, // Level 4
					630, // Level 5
					750, // Level 6
					1500, // Level 7
					3000, // Level 8
					6000, // Level 9
					12000, // Level 10
					24000, // Level 11
					48000, // Level 12
				]
			}
		};
		
	}
}