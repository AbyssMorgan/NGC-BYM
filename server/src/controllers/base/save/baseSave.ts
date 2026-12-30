import type { KoaController } from "../../../utils/KoaController.js";
import { Save } from "../../../models/save.model.js";
import { User } from "../../../models/user.model.js";
import { postgres, redis } from "../../../server.js";
import { FilterFrontendKeys } from "../../../utils/FrontendKey.js";
import { getCurrentDateTime } from "../../../utils/getCurrentDateTime.js";
import { logger } from "../../../utils/logger.js";
import { Status } from "../../../enums/StatusCodes.js";
import { SaveKeys } from "../../../enums/SaveKeys.js";
import { BaseSaveSchema } from "../../../schemas/BaseSaveSchema.js";
import { resourcesHandler } from "./handlers/resourceHandler.js";
import { purchaseHandler } from "./handlers/purchaseHandler.js";
import { academyHandler } from "./handlers/academyHandler.js";
import { mapUserSaveData } from "../mapUserSaveData.js";
import { BaseType } from "../../../enums/Base.js";
import { permissionErr, saveFailureErr } from "../../../errors/errors.js";
import { attackLootHandler } from "./handlers/attackLootHandler.js";
import { monsterUpdateHandler } from "./handlers/monsterUpdateHandler.js";
import { validateSave } from "../../../scripts/anticheat/anticheat.js";
import { updateResources } from "../../../services/base/updateResources.js";
import { championHandler } from "./handlers/championHandler.js";
import { buildingDataHandler } from "./handlers/buildingDataHandler.js";
import { takeoverCellMR3, type TakeoverData } from "../../../services/maproom/v3/takeoverCellMR3.js";
import { damageProtection } from "../../../services/maproom/v2/damageProtection.js";
import { isMR3Structure } from "../../../services/maproom/v3/utils/isMR3Structure.js";
import { WorldMapCell } from "../../../models/worldmapcell.model.js";
import { MapRoomVersion } from "../../../enums/MapRoom.js";
import { MR1_TRIBE_IDS } from "../../../game-data/tribes/v1/index.js";
import { scaledMR1Tribes } from "../../../services/maproom/v1/scaledMR1Tribes.js";
import { getConquerorPointsByLevel } from "../../../utils/getConquerorPointsByLevel.js";
// import { getShinyPointsByLevel } from "../../../utils/getShinyPointsByLevel.js";
import { isProbable } from "../../../utils/isProbable.js";
import { getPlayerConquerorPointsByLevel } from "../../../utils/getPlayerConquerorPointsByLevel.js";
import { EnumYardType } from "../../../enums/EnumYardType.js";

/**
 * Controller responsible for saving the user's base data.
 *
 * @param {Context} ctx - The Koa context object.
 * @returns {Promise<void>} A promise that resolves when the base save process is complete.
 * @throws Will throw an error if the save operation fails.
 */
export const baseSave: KoaController = async (ctx) => {

	const user: User = ctx.authUser;
	await postgres.em.populate(user, ["save"]);

	const userSave = user.save!;

	const body = ctx.request.body as Record<string, unknown>;
	const saveData = BaseSaveSchema.parse(body);

	const { basesaveid } = saveData;
	const baseSave = await postgres.em.findOne(Save, { basesaveid });

	if (!baseSave && MR1_TRIBE_IDS.has(saveData.baseid)) {
		const tribeSave = await scaledMR1Tribes(user, saveData);
		const filteredSave = FilterFrontendKeys(tribeSave);

		ctx.status = Status.OK;
		ctx.body = { error: 0, ...filteredSave };
		return;
	}

	if (!baseSave) throw saveFailureErr();

	const firstRun = baseSave.damage == 0;
	const isOwner = baseSave.saveuserid === user.userid;
	const isOutpostOwner = isOwner && baseSave.type === BaseType.OUTPOST;
	const isAttack = !isOwner && baseSave.attackid !== 0;

	// Not the owner and not in an attack
	if (!isOwner && baseSave.attackid === 0) throw permissionErr();

	if(userSave.mapversion == MapRoomVersion.V3){
		baseSave.mapversion = MapRoomVersion.V3;
	}

	await validateSave(user, baseSave, body);

	// Standard save logic
	var isMainYardOrInfernoMainYard = isOwner && (baseSave.type == BaseType.MAIN || baseSave.type == BaseType.INFERNO);
	for (const key of isAttack ? Save.attackSaveKeys : (isMainYardOrInfernoMainYard ? Save.PlayerSaveKeys : Save.attackSaveKeys)) {
		const value = body[key] as string;
		switch (key) {
			case SaveKeys.RESOURCES: {
				resourcesHandler(baseSave, value);
				if (isOutpostOwner) {
					const resources = JSON.parse(value);
					userSave.resources = updateResources(resources, userSave.resources!);
				}
				break;
			}
			case SaveKeys.POINTS: {
				baseSave.points = value.toString();
				break;
			}
			case SaveKeys.CRYSTALS: {
				if(value){
					baseSave.crystals = Number(value);
				}
				break;
			}
			case SaveKeys.BASEVALUE: {
				baseSave.basevalue = value.toString();
				break;
			}
			case SaveKeys.IRESOURCES: {
				resourcesHandler(baseSave, value, SaveKeys.IRESOURCES);
				break;
			}
			case SaveKeys.ACADEMY: {
				academyHandler(ctx, baseSave);
				break;
			}
			case SaveKeys.BUILDINGDATA: {
				if (saveData.buildingdata == null) break;
				if (isAttack) {
					buildingDataHandler(saveData.buildingdata, baseSave);
				} else {
					baseSave[SaveKeys.BUILDINGDATA] = saveData.buildingdata;
				}
				break;
			}
			case SaveKeys.CHAMPION: {
				if (isAttack) {
					if (saveData.attackerchampion) {
						championHandler(saveData.attackerchampion, userSave);
					}
					if (saveData.champion) {
						championHandler(saveData.champion, baseSave);
					}
				} else {
					if (saveData.champion) {
						baseSave.champion = saveData.champion;
					}
				}
				break;
			}
			case SaveKeys.ATTACKERSIEGE: {
				if (isAttack) {
					userSave.siege = saveData.attackersiege;
				}
				break;
			}	
			default: {
				if (value) {
					const save = baseSave as unknown as Record<string, unknown>;
					try {
						save[key] = JSON.parse(value);
					} catch (_) {
						save[key] = value;
					}
				}
			}
		}
	}

	if (!isAttack && saveData.purchase) purchaseHandler(ctx, saveData.purchase, userSave);

	let takeoverData: TakeoverData | null = null;

	if (isAttack) {
		
		if (saveData.monsterupdate) {
			await monsterUpdateHandler(saveData.monsterupdate, userSave);
		}

		if (saveData.attackcreatures) {
			userSave.monsters = saveData.attackcreatures;
		}

		// if(userSave.mapversion == MapRoomVersion.V3 && baseSave.type == BaseType.TRIBE){
		// 	if(baseSave.wmid == 31 || baseSave.wmid == 21 || baseSave.wmid == 11 || baseSave.wmid == 1){
		// 		baseSave.monsters = saveData.monsters;
		// 	}
		// }

		if (saveData.attackloot) {
			attackLootHandler(saveData.attackloot, userSave, SaveKeys.RESOURCES, true);
		}

		if (saveData.attackiloot) {
			attackLootHandler(saveData.attackiloot, userSave, SaveKeys.IRESOURCES, true);
		}

		postgres.em.persist(userSave);
		await postgres.em.flush();

		// MR3 Takeover Logic:
		// If the attack is over and damage >= 98, trigger takeover or destroy logic.
		// MR3 capturable structures (RESOURCE, STRONGHOLD, FORTIFICATION) allow re-capture
		// from OUTPOST type (player-owned) in addition to first capture from TRIBE type.
		if (saveData.over && baseSave.damage >= 98) {
			if(userSave.mapversion == MapRoomVersion.V3){
				switch(baseSave.type){
					case BaseType.MAIN: {
						const points_take = Math.min(baseSave.empirevalue, getPlayerConquerorPointsByLevel(baseSave.level));
						const points_give = Math.round(points_take / 2);

						baseSave.empirevalue -= points_take;
						userSave.empirevalue += points_give;

						postgres.em.persist(userSave);
						await postgres.em.flush();

						postgres.em.persist(baseSave);
						await postgres.em.flush();
						break;
					}
					case BaseType.TRIBE: {
						if(baseSave.wmid == 1 || baseSave.wmid == 11 || baseSave.wmid == 21 || baseSave.wmid == 31){
							if(userSave.stats == null){
								userSave.stats = {};
							}
							switch(baseSave.wmid){
								case 1: {
									// Legionnaire
									baseSave.tribe = 0;
									break;
								}
								case 11: {
									// Kozu
									baseSave.tribe = 1;
									break;
								}
								case 21: {
									// Abunakki
									baseSave.tribe = 2;
									break;
								}
								case 31: {
									// Dreadnaught
									baseSave.tribe = 3;
									break;
								}
							}
							if(baseSave.level >= 50 && baseSave.level <= 65){
								switch(baseSave.wmid){
									case 1: {
										// Legionnaire
										userSave.stats.assault_to_1_0 ??= 0;
										userSave.stats.assault_to_1_0++;
										break;
									}
									case 11: {
										// Kozu
										userSave.stats.assault_to_1_1 ??= 0;
										userSave.stats.assault_to_1_1++;
										break;
									}
									case 21: {
										// Abunakki
										userSave.stats.assault_to_1_2 ??= 0;
										userSave.stats.assault_to_1_2++;
										break;
									}
									case 31: {
										// Dreadnaught
										userSave.stats.assault_to_1_3 ??= 0;
										userSave.stats.assault_to_1_3++;
										break;
									}
								}
							} else if(baseSave.level >= 70 && baseSave.level <= 80){
								userSave.stats.assault_to_2 ??= 0;
								userSave.stats.assault_to_2++;
							} else if(baseSave.level == 100){
								userSave.stats.assault_to_3 ??= 0;
								userSave.stats.assault_to_3++;
							} else if(baseSave.level == 120){
								userSave.stats.assault_to_4 ??= 0;
								userSave.stats.assault_to_4++;
							}

							// userSave.credits += getShinyPointsByLevel(baseSave.level);
							userSave.empirevalue += getConquerorPointsByLevel(baseSave.level);
							if(firstRun){
								userSave.empirevalue += isProbable(10) ? getConquerorPointsByLevel(baseSave.level) : 0;
							}
							postgres.em.persist(userSave);
							await postgres.em.flush();
						} else if(baseSave.wmid == EnumYardType.MOLOCH_OUTPOST){
							if(userSave.stats == null){
								userSave.stats = {};
							}
							if(baseSave.level >= 45 && baseSave.level <= 65){
								userSave.stats.assault_mo_1 ??= 0;
								userSave.stats.assault_mo_1++;
							} else if(baseSave.level >= 70 && baseSave.level <= 80){
								userSave.stats.assault_mo_2 ??= 0;
								userSave.stats.assault_mo_2++;
							}

							// userSave.credits += getShinyPointsByLevel(baseSave.level);
							userSave.empirevalue += getConquerorPointsByLevel(baseSave.level);
							if(firstRun){
								userSave.empirevalue += isProbable(10) ? getConquerorPointsByLevel(baseSave.level) : 0;
							}
							postgres.em.persist(userSave);
							await postgres.em.flush();
						} else if(baseSave.wmid == EnumYardType.MIRANDA_OUTPOST){
							if(userSave.stats == null){
								userSave.stats = {};
							}
							if(baseSave.level >= 100 && baseSave.level <= 110){
								userSave.stats.assault_mo_3 ??= 0;
								userSave.stats.assault_mo_3++;
							} else if(baseSave.level == 120){
								userSave.stats.assault_mo_4 ??= 0;
								userSave.stats.assault_mo_4++;
							}
							var bonus = firstRun ? 10 : 0;
							switch(baseSave.level){
								case 120: {
									userSave.crystals += (isProbable(60 + bonus) ? 1 : 0) + (isProbable(60 + bonus) ? 1 : 0) + (isProbable(60 + bonus) ? 1 : 0);
									break;
								}
								case 110: {
									userSave.crystals += (isProbable(40 + bonus) ? 1 : 0) + (isProbable(40 + bonus) ? 1 : 0);
									break;
								}
								case 100: {
									userSave.crystals += (isProbable(20 + bonus) ? 1 : 0);
									break;
								}
							}
							
							// userSave.credits += getShinyPointsByLevel(baseSave.level);
							userSave.empirevalue += getConquerorPointsByLevel(baseSave.level);
							if(firstRun){
								userSave.empirevalue += isProbable(10) ? getConquerorPointsByLevel(baseSave.level) : 0;
							}
							postgres.em.persist(userSave);
							await postgres.em.flush();
						} else if(baseSave.wmid == EnumYardType.PUMPKIN_OUTPOST){
							if(userSave.stats == null){
								userSave.stats = {};
							}
							userSave.stats.assault_pumpkin ??= 0;
							userSave.stats.assault_pumpkin++;
							userSave.credits += 1;
							userSave.empirevalue += 1;
							postgres.em.persist(userSave);
						} else if(baseSave.wmid == EnumYardType.CHRISTMAS_OUTPOST){
							if(userSave.stats == null){
								userSave.stats = {};
							}
							userSave.stats.assault_christmas ??= 0;
							userSave.stats.assault_christmas++;
							userSave.credits += 10;
							userSave.empirevalue += 10;
							postgres.em.persist(userSave);
						}
						break;
					}
				}
			}
			
			if (isMR3Structure(baseSave.wmid)) {
				if (baseSave.type === BaseType.TRIBE || baseSave.type === BaseType.OUTPOST) {
					takeoverData = await takeoverCellMR3(baseSave, user, userSave);
				}
			} else if (baseSave.type === BaseType.TRIBE) {
				const cell = await postgres.em.findOne(WorldMapCell, {
					baseid: baseSave.baseid,
					map_version: MapRoomVersion.V3,
				});

				if (cell && !cell.destroyed_at) cell.destroyed_at = new Date();
			}
		}
		// Grant damage protection to the defender main yard when the attack ends.
		const isProtectable = baseSave.type === BaseType.MAIN || baseSave.type === BaseType.OUTPOST;

		if (saveData.over && isProtectable && !isMR3Structure(baseSave.wmid)) {
			await damageProtection(baseSave);
		}
	}

	baseSave.attackid = saveData.over ? 0 : baseSave.attackid;

	baseSave.id = baseSave.savetime;
	baseSave.savetime = getCurrentDateTime();

	if (!isAttack) {
		await redis.setex(`last-seen:main:${user.userid}`, 120, getCurrentDateTime().toString());
	}

	postgres.em.persist(baseSave);
	await postgres.em.flush();

	const filteredSave = FilterFrontendKeys(baseSave);
	logger.info(`Saving ${user.username}'s base | IP: ${ctx.ip}`);

	const responseBody = {
		error: 0,
		basesaveid: baseSave.basesaveid,
		...filteredSave,
		...(takeoverData && { takeover: takeoverData }),
	};

	if (user.userid === filteredSave.userid) {
		Object.assign(responseBody, mapUserSaveData(user));
	}

	ctx.status = Status.OK;
	ctx.body = responseBody;
};