package monsters {

	import com.monsters.monsters.creeps.Slimeattikus;

	public class slimeattikus {

		public const DATA:Object = {
			"index":10,
			"page":3,
			"order":2,
			"resource":2048000,
			"time":3600 * 36,
			"level":3,
			"name":"#m_slimeattikus#",
			"classType":Slimeattikus,
			"description":"mon_slimeattikusdesc",
			"trainingCosts":[
				[2560000, 3600 * 24], // Level 2
				[3840000, 3600 * 36], // Level 3
				[4096000, 3600 * 48], // Level 4
				[6250000, 3600 * 60], // Level 5
				[8500000, 3600 * 80], // Level 6
				[17000000, 3600 * 100], // Level 7
				[34000000, 3600 * 120], // Level 8
				[68000000, 3600 * 140], // Level 9
				[136000000, 3600 * 160], // Level 10
				[272000000, 3600 * 180], // Level 11
				[544000000, 3600 * 200], // Level 12
			],
			"stream":["","","quests/monster17.png"],
			"blocked":true,
			"props":{
				"speed":[
					1.00, // Level 1
					1.10, // Level 2
					1.20, // Level 3
					1.30, // Level 4
					1.40, // Level 5
					1.50, // Level 6
					1.60, // Level 7
					1.70, // Level 8
					1.80, // Level 9
					1.90, // Level 10
					2.00, // Level 11
					2.10, // Level 12
				],
				"health":[
					1700, // Level 1
					1725, // Level 2
					1750, // Level 3
					1800, // Level 4
					1900, // Level 5
					2000, // Level 6
					2100, // Level 7
					2200, // Level 8
					2300, // Level 9
					2400, // Level 10
					2500, // Level 11
					2600, // Level 12
				],
				"damage":[
					850, // Level 1
					850, // Level 2
					900, // Level 3
					1000, // Level 4
					1200, // Level 5
					1400, // Level 6
					1600, // Level 7
					1800, // Level 8
					2000, // Level 9
					2200, // Level 10
					2400, // Level 11
					2600, // Level 12
				],
				"cTime":[
					500, // Level 1
					450, // Level 2
					400, // Level 3
					350, // Level 4
					300, // Level 5
					250, // Level 6
					300, // Level 7
					350, // Level 8
					400, // Level 9
					450, // Level 10
					500, // Level 11
					550, // Level 12
				],
				"cResource":[
					27000, // Level 1
					40500, // Level 2
					60750, // Level 3
					90000, // Level 4
					125000, // Level 5
					150000, // Level 6
					300000, // Level 7
					600000, // Level 8
					1200000, // Level 9
					2400000, // Level 10
					4800000, // Level 11
					9600000, // Level 12
				],
				"cStorage":[
					40, // Level 1
				],
				"bucket":[
					40, // Level 1
				],
				"targetGroup":[1],
				"splits":[
					2, // Level 1
					2, // Level 2
					3, // Level 3
					3, // Level 4
					4, // Level 5
					5, // Level 6
					5, // Level 7
					5, // Level 8
					5, // Level 9
					6, // Level 10
					7, // Level 11
					8, // Level 12
				],
				"hTime":[
					150, // Level 1
					135, // Level 2
					120, // Level 3
					105, // Level 4
					90, // Level 5
					75, // Level 6
					75, // Level 7
					75, // Level 8
					75, // Level 9
					75, // Level 10
					75, // Level 11
					75, // Level 12
				],
				"hResource":[
					8100, // Level 1
					12150, // Level 2
					18225, // Level 3
					27000, // Level 4
					37500, // Level 5
					45000, // Level 6
					90000, // Level 7
					180000, // Level 8
					360000, // Level 9
					720000, // Level 10
					1440000, // Level 11
					2880000, // Level 12
				]
			}
		};
		
	}
}