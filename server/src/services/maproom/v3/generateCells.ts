import alea from "alea";

import { createNoise2D } from "simplex-noise";
import { MapRoom3 } from "../../../enums/MapRoom.js";
import { EnumYardType } from "../../../enums/EnumYardType.js";
import { getDefenderCoords } from "./getDefenderCoords.js";
import { getDefenderLevels } from "./getDefenderLevels.js";
import { calculateStructureLevel } from "./calculateStructureLevel.js";
import { isValidPosition } from "./utils/isValidPosition.js";

import {
	CELL_SEED,
	CELL_EDGE,
	PLACEMENT_NOISE_SCALE,
	PLACEMENT_THRESHOLD,
	MAX_CELL_ALTITUDE,
	MIN_CELL_ALTITUDE,
	STRONGHOLD_SEED,
	STRONGHOLD_GRID_SIZE,
	STRONGHOLD_JITTER,
	RESOURCE_SEED,
	ULTIMATE_RESOURCE_SEED,
	TRIBE_OUTPOST_SEED,
	MOLOCH_TRIBE_OUTPOST_SEED,
	// PUMPKIN_TRIBE_OUTPOST_SEED,
	CHRISTMAS_TRIBE_OUTPOST_SEED,
	STRUCTURE_LEVELS,
} from "../../../config/MapRoom3Config.js";

export interface GeneratedCell {
	x: number;
	y: number;
	altitude?: number;
	type?: number;
	level?: number;
	tribe?: number;
}

let cachedCells: Map<number, GeneratedCell> | null = null;

/** Packs x,y coordinates into a single numeric key for Map lookups. */
export const cellKey = (x: number, y: number): number => (x << 16) | y;

/**
 * Generates all procedural cells for Map Room 3 and returns them as a Map.
 * Results are cached at module level - only generated once per server lifetime.
 *
 * Cells include: strongholds, resources, tribe outposts, defenders, and terrain (bushes/clover).
 */
export const getGeneratedCells = (): Map<number, GeneratedCell> => {
	if (cachedCells) return cachedCells;

	const cells: GeneratedCell[] = [];
	const occupiedCells = new Set<number>();

	const { WIDTH, HEIGHT } = MapRoom3;

	// ============================================================================
	// PHASE 1: Strongholds
	// ============================================================================
	const strongholdRng = alea(STRONGHOLD_SEED);

	for (let gridY = CELL_EDGE; gridY < HEIGHT - CELL_EDGE; gridY += STRONGHOLD_GRID_SIZE) {
		for (let gridX = CELL_EDGE; gridX < WIDTH - CELL_EDGE; gridX += STRONGHOLD_GRID_SIZE) {

			const centerX = gridX + Math.floor(STRONGHOLD_GRID_SIZE / 2);
			const centerY = gridY + Math.floor(STRONGHOLD_GRID_SIZE / 2);

			const jitterX = Math.floor((strongholdRng() - 0.5) * 2 * STRONGHOLD_JITTER);
			const jitterY = Math.floor((strongholdRng() - 0.5) * 2 * STRONGHOLD_JITTER);

			const x = centerX + jitterX;
			const y = centerY + jitterY;

			const key = cellKey(x, y);

			if (!isValidPosition(x, y) || occupiedCells.has(key)) continue;

			const tribeIndex = (x + y) % 4;
			cells.push({ x, y, type: EnumYardType.STRONGHOLD, tribe: tribeIndex });
			occupiedCells.add(key);

			const defenders = getDefenderCoords(x, y);
			
			const strongholdLevel = calculateStructureLevel(x, y, EnumYardType.STRONGHOLD);
			const defenderLevels = getDefenderLevels(EnumYardType.STRONGHOLD, strongholdLevel);

			if (!defenderLevels) continue;

			for (let i = 0; i < defenders.length; i++) {
				const [fortX, fortY] = defenders[i];

				cells.push({ 
					x: fortX, 
					y: fortY, 
					type: EnumYardType.FORTIFICATION, 
					level: defenderLevels[i],
					tribe: tribeIndex,
				});

				occupiedCells.add((fortX << 16) | fortY);
			}
		}
	}

	// ============================================================================
	// PHASE 2: Resource Outposts
	// ============================================================================
	const resourceRng = alea(RESOURCE_SEED);
	const maxResourceAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.08; // 8 %

	for (let attempt = 0; attempt < maxResourceAttempts; attempt++) {
		const x = CELL_EDGE + Math.floor(resourceRng() * (WIDTH - 2 * CELL_EDGE));
		const y = CELL_EDGE + Math.floor(resourceRng() * (HEIGHT - 2 * CELL_EDGE));
		const key = cellKey(x, y);
		
		if (occupiedCells.has(key)) continue;

		const defenders = getDefenderCoords(x, y);
		if (defenders.some(([dx, dy]) => occupiedCells.has((dx << 16) | dy))) continue;

		const tribeIndex = (x + y) % 4;
		cells.push({ x, y, type: EnumYardType.RESOURCE, tribe: tribeIndex });
		occupiedCells.add(key);

		const resourceLevel = calculateStructureLevel(x, y, EnumYardType.RESOURCE);
		const defenderLevels = getDefenderLevels(EnumYardType.RESOURCE, resourceLevel);

		if (!defenderLevels) continue;

		for (let i = 0; i < defenders.length; i++) {
			const [fortX, fortY] = defenders[i];
			cells.push({
				x: fortX, 
				y: fortY, 
				type: EnumYardType.FORTIFICATION, 
				level: defenderLevels[i],
				tribe: tribeIndex
			});
			occupiedCells.add((fortX << 16) | fortY);
		}
	}

	// ============================================================================
	// PHASE 3: Tribe Outposts
	// ============================================================================
	const tribeRng = alea(TRIBE_OUTPOST_SEED);
	const maxAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.20; // 20 %

	for (let attempt = 0; attempt < maxAttempts; attempt++) {
		const x = CELL_EDGE + Math.floor(tribeRng() * (WIDTH - 2 * CELL_EDGE));
		const y = CELL_EDGE + Math.floor(tribeRng() * (HEIGHT - 2 * CELL_EDGE));
		const key = cellKey(x, y);
		if (!occupiedCells.has(key)) {
			const outpostLevels = STRUCTURE_LEVELS[EnumYardType.OUTPOST];
			cells.push({
				x,
				y,
				type: EnumYardType.OUTPOST,
				level: outpostLevels[Math.floor(tribeRng() * outpostLevels.length)],
				tribe: (x + y) % 4
			});
			occupiedCells.add(key);
		}
	}

	// ============================================================================
	// PHASE 4: Bushes/Clover
	// ============================================================================
	const noise = createNoise2D(alea(CELL_SEED));
	const cloverRng = alea(CELL_SEED + "-clover");

	for (let y = 0; y < MapRoom3.HEIGHT; y++) {
		for (let x = 0; x < MapRoom3.WIDTH; x++) {
			const key = cellKey(x, y);

			if (occupiedCells.has(key)) continue;

			let altitude: number | null = null;

			const noiseValue = noise(
				x / PLACEMENT_NOISE_SCALE,
				y / PLACEMENT_NOISE_SCALE
			);

			if (noiseValue > PLACEMENT_THRESHOLD) {
				// Map noise value to altitude, excluding clover range (32-49)
				const normalizedValue = (noiseValue - PLACEMENT_THRESHOLD) / (1 - PLACEMENT_THRESHOLD);
				const lowerRange = 31 - MIN_CELL_ALTITUDE + 1;
				const upperRange = MAX_CELL_ALTITUDE - 50 + 1;
				const totalRange = lowerRange + upperRange;
				const scaledValue = normalizedValue * totalRange;

				if (scaledValue < lowerRange) {
					altitude = Math.floor(MIN_CELL_ALTITUDE + scaledValue);
				} else {
					altitude = Math.floor(50 + (scaledValue - lowerRange));
				}
			} else {
				const cloverChance = cloverRng();

				if (cloverChance > 0.7) {
					// 30% chance for clover
					const cloverVariant = cloverRng();
					altitude = Math.floor(32 + cloverVariant * 17); // 32-49 range
				}
			}

			if (altitude !== null) {
				cells.push({
					x,
					y,
					altitude
				});
			}
		}
	}

	// ============================================================================
	// PHASE 5: Ultimate Resource Outposts
	// ============================================================================
	const ultimateResourceRng = alea(ULTIMATE_RESOURCE_SEED);
	const maxUltimateResourceAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.005;

	for (let attempt = 0; attempt < maxUltimateResourceAttempts; attempt++) {
		const x = CELL_EDGE + Math.floor(ultimateResourceRng() * (WIDTH - 2 * CELL_EDGE));
		const y = CELL_EDGE + Math.floor(ultimateResourceRng() * (HEIGHT - 2 * CELL_EDGE));
		
		const key = cellKey(x, y);
		
		if (occupiedCells.has(key)) continue;

		const defenders = getDefenderCoords(x, y);
		if (defenders.some(([dx, dy]) => occupiedCells.has((dx << 16) | dy))) continue;

		const tribeIndex = (x + y) % 4;
		cells.push({ x, y, type: EnumYardType.RESOURCE, tribe: tribeIndex, level: 120});
		occupiedCells.add(key);

		const defenderLevels = getDefenderLevels(EnumYardType.RESOURCE, 120);

		if (!defenderLevels) continue;

		for (let i = 0; i < defenders.length; i++) {
			const [fortX, fortY] = defenders[i];

			cells.push({
				x: fortX, 
				y: fortY, 
				type: EnumYardType.FORTIFICATION, 
				level: defenderLevels[i],
				tribe: tribeIndex
			});

			occupiedCells.add((fortX << 16) | fortY);
		}
	}

	// ============================================================================
	// PHASE 6: Moloch Outpost
	// ============================================================================
	const molochRng = alea(MOLOCH_TRIBE_OUTPOST_SEED);
	const maxMolochAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.05; // 5 %

	for (let attempt = 0; attempt < maxMolochAttempts; attempt++) {
		const x = CELL_EDGE + Math.floor(molochRng() * (WIDTH - 2 * CELL_EDGE));
		const y = CELL_EDGE + Math.floor(molochRng() * (HEIGHT - 2 * CELL_EDGE));

		const key = cellKey(x, y);
		
		if (!occupiedCells.has(key)) {
			const molochOutpostLevels = STRUCTURE_LEVELS[EnumYardType.MOLOCH_OUTPOST];
			const molochLevel = Math.floor(molochRng() * molochOutpostLevels.length);
			cells.push({
				x,
				y,
				type: molochOutpostLevels[molochLevel] >= 100 ? EnumYardType.MIRANDA_OUTPOST : EnumYardType.MOLOCH_OUTPOST,
				level: molochOutpostLevels[molochLevel],
				tribe: molochOutpostLevels[molochLevel] >= 100 ? 5 : 4,
			});
			occupiedCells.add(key);
		}
	}

	// // ============================================================================
	// // PHASE Event: Pumpkin Outpost
	// // ============================================================================
	// const pumpkinRng = alea(PUMPKIN_TRIBE_OUTPOST_SEED);
	// const maxPumpkinAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.10; // 10 %

	// for (let attempt = 0; attempt < maxPumpkinAttempts; attempt++) {
	// 	const x = CELL_EDGE + Math.floor(pumpkinRng() * (WIDTH - 2 * CELL_EDGE));
	// 	const y = CELL_EDGE + Math.floor(pumpkinRng() * (HEIGHT - 2 * CELL_EDGE));

	// 	const key = cellKey(x, y);
		
	// 	if (!occupiedCells.has(key)) {
	// 		const pumpkinOutpostLevels = STRUCTURE_LEVELS[EnumYardType.PUMPKIN_OUTPOST];
	// 		const pumpkinLevel = Math.floor(pumpkinRng() * pumpkinOutpostLevels.length);
	// 		cells.push({
	// 			x,
	// 			y,
	// 			type: EnumYardType.PUMPKIN_OUTPOST,
	// 			level: pumpkinOutpostLevels[pumpkinLevel],
	// 			tribe: 6,
	// 		});
	// 		occupiedCells.add(key);
	// 	}
	// }

	// // ============================================================================
	// // PHASE Event: Christmas Outpost
	// // ============================================================================
	// const christmasRng = alea(CHRISTMAS_TRIBE_OUTPOST_SEED);
	// const maxPumpkinAttempts = (WIDTH - 2 * CELL_EDGE) * (HEIGHT - 2 * CELL_EDGE) * 0.10; // 10 %

	// for (let attempt = 0; attempt < maxPumpkinAttempts; attempt++) {
	// 	const x = CELL_EDGE + Math.floor(christmasRng() * (WIDTH - 2 * CELL_EDGE));
	// 	const y = CELL_EDGE + Math.floor(christmasRng() * (HEIGHT - 2 * CELL_EDGE));

	// 	const key = cellKey(x, y);
		
	// 	if (!occupiedCells.has(key)) {
	// 		const christmasOutpostLevels = STRUCTURE_LEVELS[EnumYardType.CHRISTMAS_OUTPOST];
	// 		const christmasLevel = Math.floor(christmasRng() * christmasOutpostLevels.length);
	// 		cells.push({
	// 			x,
	// 			y,
	// 			type: EnumYardType.CHRISTMAS_OUTPOST,
	// 			level: christmasOutpostLevels[christmasLevel],
	// 			tribe: 6,
	// 		});
	// 		occupiedCells.add(key);
	// 	}
	// }

	cachedCells = new Map(cells.map(cell => [cellKey(cell.x, cell.y), cell]));
	return cachedCells;
};
