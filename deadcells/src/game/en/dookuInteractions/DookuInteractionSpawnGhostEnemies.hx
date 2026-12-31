// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GradientHiLo;

class DookuInteractionSpawnGhostEnemies extends en.dookuInteractions.DookuInteraction {
    public var possibleMobs: Array<en.Mob>;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "CreateGhostEnemies";
        this.ID = 7;
    }

    public override function initTexts(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_01", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_02", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_03", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_04", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var possibleMobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (item in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var active: Bool;
            if (item.isOnScreen) {
                if (item._infos == null) {
                    item._infos = Data.mob.byId.get(item.type);
                }
                active = item._infos.active;
            } else {
                active = false;
            }
            var flag: Bool;
            if (active) {
                if (item._infos == null) {
                    item._infos = Data.mob.byId.get(item.type);
                }
                flag = item._infos.group != 6;
            } else {
                flag = false;
            }
            if (flag && !item.cd.fastCheck.exists(1132462080)) {
                possibleMobs.push(item);
            }
        }
        this.possibleMobs = possibleMobs;
        var flag2: Bool;
        if (super.canTrigger() && this.possibleMobs.length >= cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.min, Float) && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            var roomAt: Room;
            if (parentHero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (parentHero._level == null ? null : parentHero._level.map);
                roomAt = levelMap.getRoomAt(parentHero.cx, parentHero.cy);
            }
            flag2 = roomAt != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return false;
        }
        var parentHero2: en.Hero = this.parent.hero;
        var roomAt2: Room;
        if (parentHero2._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (parentHero2._level == null ? null : parentHero2._level.map);
            roomAt2 = levelMap2.getRoomAt(parentHero2.cx, parentHero2.cy);
        }
        return roomAt2.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        var newMobSpr: HSprite;
                var dmgTier: Int = 0;
        var lifeTier: Int = 0;
        var shuffled: Array<en.Mob> = cast ArrayStd.shuffle((cast this.possibleMobs : Array<Dynamic>), null);
        var count: Int = 0;
        for (mob in this.possibleMobs) {
            if (count > cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.max, Float)) {
                break;
            }
            if (mob == null || mob.life <= 0) {
                continue;
            }
                count++;
                for (i in 0...cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.count, Int)) {
                    var newMob: en.Mob = en.Mob.create(mob.type, mob._level, mob.cx, mob.cy, 0, 0);
                    newMob.initLife(1.0, 1);
                    newMob.cd._setF(18874368, 99999.0 * newMob.cd.baseFps, false);
                    newMob.cd._setF(1132462080, 99999.0 * newMob.cd.baseFps, false);
                    newMob.set_sprAlpha(0.0);
                    var _tween: Tween = newMob.tw.create_(function(): Dynamic {
                        return newMob.sprAlpha;
                    }, function(_setV: Dynamic): Void {
                        newMob.set_sprAlpha(_setV);
                    }, null, 0.8, null, cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float) * 1000.0);
                    newMob.lockAiS(cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float));
                    newMob.disableRepellingForS(cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float), null);
                    newMobSpr = newMob.spr;
                    (cast newMob.spr.addShader(new GradientHiLo(1909043, 13696255, null)) : GradientHiLo);
                }
        }
    }
}
