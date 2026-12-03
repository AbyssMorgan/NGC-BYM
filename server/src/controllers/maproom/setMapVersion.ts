import z from "zod";

import { User } from "../../models/user.model.js";
import type { KoaController } from "../../utils/KoaController.js";
import { postgres } from "../../server.js";
import { joinOrCreateWorld } from "../../services/maproom/v2/joinOrCreateWorld.js";
import { leaveWorld } from "../../services/maproom/v2/leaveWorld.js";
import { FilterFrontendKeys } from "../../utils/FrontendKey.js";
import { MapRoomVersion } from "../../enums/MapRoom.js";
import { Status } from "../../enums/StatusCodes.js";
import { joinNewWorldMap } from "../../services/maproom/v3/joinNewWorldMap.js";
import { Maproom } from "../../models/maproom.model.js";
import { EnumYardType } from "../../enums/EnumYardType.js";
import { Save } from "../../models/save.model.js";

const isInHealthyMapRoom3World = async (user: User, save: Save) => {
  if (save.mapversion !== MapRoomVersion.V3 || !save.worldid) return false;

  await postgres.em.populate(save, ["cell", "cell.world"]);

  const cell = save.cell;
  return Boolean(
    cell &&
      cell.map_version === MapRoomVersion.V3 &&
      cell.base_type === EnumYardType.PLAYER &&
      cell.uid === user.userid &&
      cell.baseid === save.baseid &&
      cell.world.uuid === save.worldid &&
      cell.world.map_version === MapRoomVersion.V3
  );
};

/**
 * Schema for validating the request body when setting the map version.
 */
const SetMapVersionSchema = z.object({
  version: z.string().transform((version) => parseInt(version)),
});

/**
 * Sets the player's Map Room version and performs the associated world transition.
 *
 * - NONE: Leaves the current MR2 world and resets mapversion to V1.
 * - V1:   Sets mapversion to 1, no world ops.
 * - V2:   Requires Town Hall level 6. Joins or creates an MR2 world and marks mr2upgraded.
 * - V3:   Requires Town Hall level 6. Joins the MR3 world map.
 *
 * @param {Context} ctx - The Koa context object
 * @returns {Promise<void>} - A promise that resolves when the controller is complete.
 */
export const setMapVersion: KoaController = async (ctx) => {
  const user: User = ctx.authUser;
  await postgres.em.populate(user, ["save"]);

  const save = user.save!;

  const { version } = SetMapVersionSchema.parse(ctx.request.body);
  const alreadyInHealthyV3World = await isInHealthyMapRoom3World(user, save);

  if (!alreadyInHealthyV3World) {
    switch (version) {
      case MapRoomVersion.NONE:
        await leaveWorld(user, save);
        save.mapversion = MapRoomVersion.V1;
        break;

      case MapRoomVersion.V1:
        save.mapversion = MapRoomVersion.V1;
        break;

      case MapRoomVersion.V2: {
        if (save.mapversion === MapRoomVersion.V3) break;
        await joinOrCreateWorld(user, save);
        save.mr2upgraded = true;
        save.mapversion = MapRoomVersion.V2;
        const maproom1 = await postgres.em.findOne(Maproom, { userid: user.userid });
        if (maproom1) postgres.em.remove(maproom1);
        break;
      }

      case MapRoomVersion.V3:
        await joinNewWorldMap(user, save);
        save.mr2upgraded = true;
        save.mapversion = MapRoomVersion.V3;
        const maproom1 = await postgres.em.findOne(Maproom, { userid: user.userid });
        if (maproom1) postgres.em.remove(maproom1);
        break;
    }
    postgres.em.persist(save);
    await postgres.em.flush();
  }

  const filteredSave = FilterFrontendKeys(save);

  const baseurl = `${process.env.BASE_URL}:${process.env.PORT}/base/`;
  
  ctx.status = Status.OK;
  ctx.body = {
    error: 0,
    id: filteredSave.basesaveid,
    baseurl,
    ...filteredSave,
  };
};
