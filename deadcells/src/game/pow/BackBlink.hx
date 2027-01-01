// This file has been completely decompiled.
package pow;

import level.LevelMap;

class BackBlink extends Power {
    @:s public var color: Int = 8859647;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var all: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob;
        var e: en.Mob;
        var kindId: String;
        var distance: Float;
        for (e2 in this.owner._level.getEntities(en.Mob)) {
            e = e2;
            var owner3: Entity = this.owner;
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var cx4: Int = owner3.cx;
                    var cx2: Float = owner3.cx;
                    var xr2: Float = owner3.xr;
                    var value3: Float = cx2 + owner3.xr;
                    var eCx: Int = e.cx;
                    var eCx2: Float = e.cx;
                    var eXr: Float = e.xr;
                    var value4: Float = value3 - (eCx2 + e.xr);
                    var cy2: Int = owner3.cy;
                    var cy3: Float = owner3.cy;
                    var yr2: Float = owner3.yr;
                    var value5: Float = cy3 + owner3.yr;
                    var hei2: Float = owner3.hei;
                    var value6: Float = value5 - 0.020833333333333332 * owner3.hei;
                    var eCy: Int = e.cy;
                    var eCy2: Float = e.cy;
                    var eYr: Float = e.yr;
                    var value7: Float = eCy2 + e.yr;
                    var eHei: Float = e.hei;
                    var value8: Float = value7 - 0.020833333333333332 * e.hei;
                    distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                }
                dist = Math.sqrt(distSq);
            }
            var itemData: Data.Item;
            if (this.item == null) {
                itemData = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item4.kind;
                    switch (kind2) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    var byId: haxe.ds.StringMap<Dynamic>;
                    byId = dataItem.byId;
                    item4._itemData = dataItem.byId.get(kindId);
                }
                itemData = (item4._itemData);
            }
            var props: Data.Item_props;
            props = itemData.props;
            distance = cast(itemData.props.distance, Float);
            if (distance >= dist && e._targetable && this.owner.isOpponent(e) && e.canBeDetected()) {
                all.push(e);
            }
        }
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast all : Array<en.Mob>));
        dh.remove(function(item3) {
            var owner4: Entity = this.owner;
            var levelMap: LevelMap = this.owner._level.map;
            var cx3: Int = item3.cx;
            var dir: Int;
            dir = item3.dir;
            var radius: Float;
            radius = item3.radius;
            var n: Int = Math.floor(item3.radius / 24.0);
            var n2: Int = cx3 - dir * n;
            var cy4: Int = item3.cy;
            var flag: Bool;
            if (n2 >= 0 && n2 < levelMap.wid && cy4 >= 0 && cy4 < levelMap.hei) {
                var wid: Int;
                wid = levelMap.wid;
                flag = levelMap.collisions[n2 + cy4 * levelMap.wid] & 1 != 0;
            } else {
                flag = true;
            }
            if (!flag) {
                var owner5: Entity = this.owner;
                var tr0_var361_2: Bool;
                tr0_var361_2 = owner5.sightCheck(item3);
                return !tr0_var361_2;
            } else {
                return true;
            }
        });
        dh.score(function(element1) {
            var trSelf = this.owner;
            return trSelf.dir == (element1 == null ? trSelf.dir : ((trSelf.cx + trSelf.xr) * 24.0 > (element1.cx + element1.xr) * 24.0 ? -1 : 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element2) {
            var trSelf = this.owner;
            return element2.dir == (trSelf == null ? element2.dir : ((element2.cx + element2.xr) * 24.0 > (trSelf.cx + trSelf.xr) * 24.0 ? -1 : 1)) ? 1.0 : 0.0;
        });
        dh.score(function(element3) {
            distance = element3.getLifeRatio();
            var value9: Float = 1.0 - distance;
            distance = 3.0;
            return value9 * 3.0;
        });
        dh.score(function(element4) return element4.isSideKick() ? -5.0 : 0.0);
        dh.score(function(item13) {
            var owner8: Entity = this.owner;
                var value10: Float;
                var trDistanceSq: Float;
                if (item13 == null) {
                    value10 = 99999.0;
                } else {
                    if (item13 == null) {
                        trDistanceSq = 99999.0;
                    } else {
                        var cx16: Int = owner8.cx;
                        var cx17: Float = owner8.cx;
                        var xr7: Float = owner8.xr;
                        var value11: Float = cx17 + owner8.xr;
                        var cx18: Int = item13.cx;
                        var cx19: Float = item13.cx;
                        var xr8: Float = item13.xr;
                        var value12: Float = value11 - (cx19 + item13.xr);
                        var cy11: Int = owner8.cy;
                        var cy12: Float = owner8.cy;
                        var yr4: Float = owner8.yr;
                        var value13: Float = cy12 + owner8.yr;
                        var hei5: Float = owner8.hei;
                        var value14: Float = value13 - 0.020833333333333332 * owner8.hei;
                        var cy13: Int = item13.cy;
                        var cy14: Float = item13.cy;
                        var yr5: Float = item13.yr;
                        var value15: Float = cy14 + item13.yr;
                        var hei3: Float = item13.hei;
                        var value16: Float = value15 - 0.020833333333333332 * item13.hei;
                        trDistanceSq = value12 * value12 + (value14 - value16) * (value14 - value16);
                    }
                    value10 = Math.sqrt(trDistanceSq);
                }
                return -value10 * 0.5;
        });
        e = dh.getBest();
        if (e != null) {
            (cast this.owner : en.Hero).cancelMainSkills(null);
            (cast this.owner : en.Hero).cancelVelocities();
            var posDir: Int = -e.dir;
            var owner9: Entity = this.owner;
            var from: tool.FPoint = new tool.FPoint((owner9.cx + owner9.xr) * 24.0, (owner9.cy + owner9.yr) * 24.0 - owner9.hei * 0.5);
            var tcx: Int = e.cx;
            this.owner.disableRepellingForS(0.4, null);
            (cast this.owner : en.Hero).safeTpTo(e.cx + posDir * Math.floor(e.radius / 24.0), e.cy, (posDir == 1 ? 0.95 : 0.05), e.yr, false);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, 1, 1);
            a.addTag(12);
            a.useItemAffixes(this.item);
            tool.atk.AttackUtils.hit(a, e);
            e.xr = (posDir == 1 ? 0.05 : 0.95);
            e.bump(-posDir * 0.3, 0.0, null);
            e.setAffectS(15, 0.5);
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item14: tool.InventItem = this.item;
                if (item14._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item14.kind;
                    switch (kind3) {
                        case Weapon(id):
                            kindId = id;
                        case Active(id):
                            kindId = id;
                        case Talisman(id):
                            kindId = id;
                        case BagItem(id):
                            kindId = id;
                        case __D_Passive:
                            kindId = null;
                        case Consumable(id):
                            kindId = id;
                        case PreciousLoot(id):
                            kindId = id;
                        case Meta(id):
                            kindId = id;
                        case Perk(id):
                            kindId = id;
                        case Skin(id):
                            kindId = id;
                        case Head(id):
                            kindId = id;
                        case Aspect(id):
                            kindId = id;
                        case BossRushStatueUnlock(id):
                            kindId = id;
                    }
                    item14._itemData = dataItem2.byId.get(kindId);
                }
                itemData2 = (item14._itemData);
            }
            var dmg: Float = Const.scaleHeroValueToTier(itemData2.props.power, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            e.setAffectS(111, 2.5, dmg, null);
            if (Std.is(e.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast e.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(111, cast this.item.affixes);
            }
            var owner10: Entity = this.owner;
            var owner2: Entity = this.owner;
            var dir3: Int = (e == null ? owner2.dir : ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1));
            owner10.dir = dir3;
            Boot.ME.slowMo(0.18, 0.1, null, null);
            var owner11: Entity = this.owner;
            var other: tool.Team.TeamIterator;
            if (owner11._team == null) {
                other = null;
            } else {
                var team: tool.Team = owner11._team;
                other = team.opponentsIterator.reset(team);
            }
            while (other.hasNext()) {
                var other2: Entity = other.next();
                var flag2: Bool;
                if (other2 != e) {
                    var distSq: Float;
                    if (other2 == null) {
                        distSq = 99999.0;
                    } else {
                        var eCx3: Int = e.cx;
                        var eCx4: Float = e.cx;
                        var eXr2: Float = e.xr;
                        var value18: Float = eCx4 + e.xr;
                        var other1Cx: Int = other2.cx;
                        var other1Cx2: Float = other2.cx;
                        var other1Xr: Float = other2.xr;
                        var value19: Float = value18 - (other1Cx2 + other2.xr);
                        var eCy3: Int = e.cy;
                        var eCy4: Float = e.cy;
                        var eYr2: Float = e.yr;
                        var value20: Float = eCy4 + e.yr;
                        var eHei2: Float = e.hei;
                        var value21: Float = value20 - 0.020833333333333332 * e.hei;
                        var other1Cy: Int = other2.cy;
                        var other1Cy2: Float = other2.cy;
                        var other1Yr: Float = other2.yr;
                        var value22: Float = other1Cy2 + other2.yr;
                        var other1Hei: Float = other2.hei;
                        var value23: Float = value22 - 0.020833333333333332 * other2.hei;
                        distSq = value19 * value19 + (value21 - value23) * (value21 - value23);
                    }
                    flag2 = distSq <= 64.0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    other2.setAffectS(25, 2.0);
                }
            }
            var owner12: Entity = this.owner;
            var owner13: Entity = this.owner;
            this.owner._level.fx.shadowStep(from.x, from.y, (owner12.cx + owner12.xr) * 24.0, (owner13.cy + owner13.yr) * 24.0 - owner13.hei * 0.5, 11258065);
            if (e._infos == null) {
                e._infos = Data.mob.byId.get(e.type);
            }
            if (!e._infos.genTags.has(Data.Mob_genTags.WorldBoss) && !Std.is(e, en.mob.AmazonBase)) {
                e.lockAiS(0.3);
            }
            (cast this.owner : en.Hero).lockControlsS(0.15);
        } else {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
            var oCd: tool.Cooldown = o.cd;
            var cdBaseFps: Float = o.cd.baseFps;
            var flag3: Bool;
            if (oCd.has("failedBlink")) {
                flag3 = true;
            } else {
                oCd.setF("failedBlink", cdBaseFps, false);
                flag3 = false;
            }
            if (!flag3) {
                var owner14: Entity = this.owner;
                var owner15: Entity = this.owner;
                this.owner._level.fx.smokeBomb((owner14.cx + owner14.xr) * 24.0, (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5, 48.0, 13319224, null, null);
            }
            var oCd2: tool.Cooldown = o.cd;
            oCd2.setF("activeSkillFailed", 0.2 * o.cd.baseFps, false);
        }
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_phaser, (o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5, 0.8, null, null);
    }
}
