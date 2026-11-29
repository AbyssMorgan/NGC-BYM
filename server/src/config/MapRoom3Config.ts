import { EnumYardType } from "../enums/EnumYardType.js";
import type { SaveData } from "../types/EntityData.js";
import { strongholds } from "../game-data/tribes/v3/strongholds.js";
import { resources } from "../game-data/tribes/v3/resources.js";
import { defenders } from "../game-data/tribes/v3/defenders.js";
import { kozu } from "../game-data/tribes/v3/outposts/kozu.js";
import { moloch } from "../game-data/tribes/v3/outposts/moloch.js";
import { legionnaire } from "../game-data/tribes/v3/outposts/legionnaire.js";
import { abunakki } from "../game-data/tribes/v3/outposts/abunakki.js";
import { dreadnaught } from "../game-data/tribes/v3/outposts/dreadnaught.js";
import { pumpkin } from "../game-data/tribes/v3/outposts/pumpkin.js";
import { christmas } from "../game-data/tribes/v3/outposts/christmas.js";

/**
 * The seed for cell generation. Changing this will produce a different cell layout.
 * @constant {string}
 */
export const CELL_SEED = "maproom3-cells";

/**
 * The scale factor for placement noise. This determines how clustered cells are.
 * Lower values = more scattered, higher values = larger clusters
 * @constant {number}
 */
export const PLACEMENT_NOISE_SCALE = 5;

/**
 * Threshold for placing cells. Only cells with placement noise above this value get cells.
 * Range: -1 to 1. Higher values = fewer cells, lower values = more cells
 * @constant {number}
 */
export const PLACEMENT_THRESHOLD = 0.45;

/**
 * Number of cells from the map edge where cells will not be placed.
 * @constant {number}
 */
export const CELL_EDGE = 1;

/**
 * Minimum altitude value for cells (corresponds to clover01.png)
 * @constant {number}
 */
export const MIN_CELL_ALTITUDE = 32;

/**
 * Maximum altitude value for cells (corresponds to spiky07.png)
 * @constant {number}
 */
export const MAX_CELL_ALTITUDE = 79;

/**
 * Seed for stronghold placement randomization
 * @constant {string}
 */
export const STRONGHOLD_SEED = "maproom3-strongholds";

/**
 * Grid size for stronghold placement. One stronghold per grid cell.
 * Smaller value = more strongholds. Higher value = fewer strongholds.
 * @constant {number}
 */
export const STRONGHOLD_GRID_SIZE = 18;

/**
 * Maximum random jitter for stronghold positions within their grid cell.
 * Adds randomness to break up the grid pattern while maintaining minimum spacing.
 * @constant {number}
 */
export const STRONGHOLD_JITTER = 8;

/**
 * Seed for resource outpost placement randomization
 * @constant {string}
 */
export const RESOURCE_SEED = "maproom3-resources-v2";

export const ULTIMATE_RESOURCE_SEED = "maproom3-ultimate-resources-v2";

/**
 * Seed for tribe outpost placement randomization
 * @constant {string}
 */
export const TRIBE_OUTPOST_SEED = "maproom3-tribes";

/**
 * Seed for tribe outpost placement randomization
 * @constant {string}
 */
export const MOLOCH_TRIBE_OUTPOST_SEED = "maproom3-moloch-tribes";

export const PUMPKIN_TRIBE_OUTPOST_SEED = "maproom3-pumpkin-tribes";

export const CHRISTMAS_TRIBE_OUTPOST_SEED = "maproom3-christmas-tribes";

/** Available levels per structure type. */
export const STRUCTURE_LEVELS: Record<number, number[]> = {
	[EnumYardType.STRONGHOLD]: [
		60,
		80,
		100
	],
	[EnumYardType.RESOURCE]: [
		50,
		60,
		70,
		80,
		90
	],
	[EnumYardType.OUTPOST]: [
		25, 25, 25, 25, 25, // 5 %
		35, 35, 35, 35, 35, // 5 %
		45, 45, 45, 45, 45, // 5 %
		50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, // 15 %
		55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, // 15 %
		60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, // 15 %
		65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65,             // 12 %
		70, 70, 70, 70, 70, 70, 70, 70, 70, 70,                     // 10 %
		75, 75, 75, 75, 75, 75, 75, 75,                             //  8 %
		80, 80, 80, 80, 80, 80,                                     //  6 %
		100, 100, 100,                                              //  3 %
		120,                                                        //  1 %
	],
	[EnumYardType.MOLOCH_OUTPOST]: [
		50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, // 20 %
		55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 50, 50, 50,         // 18 %
		60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60,                 // 16 %
		65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65, 65,                         // 14 %
		70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70, 70,                                 // 12 %
		75, 75, 75, 75, 75, 75, 75, 75,                                                 //  8 %
		80, 80, 80, 80, 80, 80,                                                         //  6 %
		100, 100, 100,                                                                  //  3 %
		110, 110,                                                                       //  2 %
		120,                                                                            //  1 %
	],
	[EnumYardType.PUMPKIN_OUTPOST]: [
		20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35
	],
	[EnumYardType.CHRISTMAS_OUTPOST]: [
		35,
	],
};

/** Attack range in cells for a player's main yard. */
export const PLAYER_RANGE = 16;

/** Minimum hex distance required between any two player yards. */
export const MIN_PLAYER_DISTANCE = 7;

/** Attack range in cells per structure type and level. */
export const STRUCTURE_RANGE: Record<number, Record<number, number>> = {
	[EnumYardType.STRONGHOLD]: {
		60: 10,
		80: 15,
		100: 20,
	},
	[EnumYardType.RESOURCE]: {
		50: 2,
		60: 3,
		70: 4,
		80: 5,
		90: 6,
		100: 7,
		110: 8,
		120: 9,
	},
};

/** Resource production rate in units per second per level (client displays as ×60/min). */
export const RESOURCE_PRODUCTION_RATES: Record<number, number> = {
	50: 25,
	60: 50,
	70: 100,
	80: 200,
	90: 400,
	100: 800,
	110: 1600,
	120: 3200,
};

/** Additional resource storage capacity granted by a RESOURCE outpost per level. */
export const RESOURCE_CAPACITIES: Record<number, number> = {
	50: 5000000,
	60: 10000000,
	70: 20000000,
	80: 40000000,
	90: 80000000,
	100: 160000000,
	110: 320000000,
	120: 640000000,
};

/** Monster and tower damage bonus (%) granted by a STRONGHOLD per level. */
export const STRONGHOLD_BONUSES: Record<number, number> = {
	60: 10,
	80: 20,
	100: 30,
};

/** Save data templates per structure type and level. */
export const STRUCTURE_SAVES: Record<number, Record<number, SaveData>> = {
	[EnumYardType.STRONGHOLD]: strongholds,
	[EnumYardType.RESOURCE]: resources,
	[EnumYardType.FORTIFICATION]: defenders,
	[EnumYardType.MOLOCH_OUTPOST]: moloch,
	[EnumYardType.MIRANDA_OUTPOST]: moloch,
	[EnumYardType.PUMPKIN_OUTPOST]: pumpkin,
	[EnumYardType.CHRISTMAS_OUTPOST]: christmas,
};

/** Save data templates for tribe outposts, keyed by tribe index then level. */
export const OUTPOST_SAVES: Record<number, Record<number, SaveData>> = {
	0: legionnaire,
	1: kozu,
	2: abunakki,
	3: dreadnaught,
};

/** Time in milliseconds before a destroyed tribe outpost regenerates. (3 days) */
export const TRIBE_REGEN_TIME = 3 * 24 * 60 * 60 * 1000;

/** Damage reduction (%) granted per number of owned FORTIFICATION defenders surrounding a structure. Index = defender count. */
export const DEFENDER_DAMAGE_REDUCTION = [0, 20, 35, 50, 65, 80, 90];

/** Defender levels per parent structure type and level. */
export const DEFENDER_LEVELS = {
	[EnumYardType.PLAYER]: {
		10: [5, 5, 5, 5, 5, 5],
		15: [10, 10, 10, 10, 10, 10],
		20: [15, 15, 15, 15, 15, 15],
		25: [20, 20, 20, 20, 20, 20],
		30: [25, 25, 25, 25, 25, 25],
		35: [30, 30, 30, 30, 30, 30],
		40: [35, 35, 35, 35, 35, 35],
		45: [40, 40, 40, 40, 40, 40],
		50: [45, 45, 45, 45, 45, 45],
		60: [50, 50, 50, 50, 50, 50],
		70: [60, 60, 60, 60, 60, 60],
		80: [70, 70, 70, 70, 70, 70],
		90: [80, 80, 80, 80, 80, 80],
		100: [90, 90, 90, 90, 90, 90],
		// 110: [100, 100, 100, 100, 100, 100],
		// 120: [110, 110, 110, 110, 110, 110],
	},

	[EnumYardType.RESOURCE]: {
		50: [45, 45, 45, 45, 45, 45],
		60: [50, 50, 50, 50, 50, 50],
		70: [60, 60, 60, 60, 60, 60],
		80: [70, 70, 70, 70, 70, 70],
		90: [80, 80, 80, 80, 80, 80],
		// 100: [95, 95, 95, 95, 95, 95],
		// 110: [105, 105, 105, 105, 105, 105],
		120: [115, 115, 115, 115, 115, 115],
	},

	[EnumYardType.STRONGHOLD]: {
		60: [50, 50, 50, 50, 50, 50],
		80: [70, 70, 70, 70, 70, 70],
		100: [90, 90, 90, 90, 90, 90],
	},
};
