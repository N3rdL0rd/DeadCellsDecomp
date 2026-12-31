// This file has been completely decompiled.
package en.pet;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.LightTip;
import libs.data.GetText;

class PetMob extends en.Mob {
    public static function find(e: Entity, i: tool.InventItem): en.pet.PetMob {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var petMobs: Array<en.pet.PetMob> = cast e._level.entitiesByClass.get(35936);
        for (se in petMobs) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                return se;
            }
        }
        return null;
    }

    public static function findAll(e: Entity, i: tool.InventItem): Array<en.pet.PetMob> {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var array: Array<en.pet.PetMob> = ([] : Array<en.pet.PetMob>);
        var petMobs: Array<en.pet.PetMob> = cast e._level.entitiesByClass.get(35936);
        for (se in petMobs) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                array.push(se);
            }
        }
        return (array.length > 0 ? array : null);
    }

    @:s public var item: tool.InventItem;
    public var _baseInfCache: Rows.ItemRow2;
    public var _buffedInfCache: Rows.ItemRow2;
    @:s public var followDistance: Int;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: Rows.MobSkillRow;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    @:s public var canBePet: Bool;
    @:s public var maxDuplicates: Int = 0;
    public var tailUpdate: (Void -> Void);

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.parent = parent;
        this.item = item;
        this.maxDuplicates = maxDuplicates;
        var duplicates: Int = 0;
        for (e in (cast this._level.entitiesByClass.get(35936) : Array<en.pet.PetMob>)) {
            if (e != this && e.life > 0 && !e.destroyed && e.parent == parent && e.item.permanentId == item.permanentId) {
                duplicates++;
                if (maxDuplicates >= duplicates) {
                    continue;
                }
                e.destroy();
            }
        }
        super.setAffectS(73, 99999.0);
        this.followDistance = 3;
        this.canBePet = false;
        this.needsLongPress = true;
    }

    public static function tryToBuff(e: Entity, i: tool.InventItem): Null<Bool> {
        var petMobs: Array<en.pet.PetMob> = en.pet.PetMob.findAll(e, i);
        if (petMobs == null) {
            return null;
        }
        var hasBuffed: Bool = false;
        for (petMob in petMobs) {
            if (petMob.canBuff()) {
                petMob.buff();
                hasBuffed = true;
            }
        }
        return hasBuffed;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.pet.PetMob {
        var e: en.pet.PetMob = new en.pet.PetMob(lvl, x, y, kind, dmgTier, lifeTier, parent, item, maxDuplicates);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35936, 32068, 38538];

    public function getDepopSound(): hxd.res.Sound {
        return hxd.Res.sfx.enm.enm_sidekick_worm_die;
    }

    public function getUseSound(): hxd.res.Sound {
        return hxd.Res.sfx.active.active_mushroom_use;
    }

    public override function init(): Void {
        super.init();
        this.delayer.addS(null, function() {
        if ((cast this._level.entitiesByClass.get(48197) : Array<en.Pet>).length + (cast this._level.entitiesByClass.get(35936) : Array<en.pet.PetMob>).length >= 2) {
            Achievements.setAchievement(EAchievement.FEAT_TWO_PETS);
        }
    }, 0.5);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var self = this;
        if (this.parent.get_pf() != null) {
            var points: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            for (pt in this.parent.get_pf().getPoints()) {
                points.push({ x: pt.cx, y: pt.cy });
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>(points);
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var d: Float = Math.abs(self.parent.cx - dh.all[i].item.x);
                    if (!(cast(self.teleJumpInf.props.range, Int) >= d)) {
                        dh.all[i].out = true;
                    }
                }
            }
            dh.score(function(pt) {
                var viewport: Viewport = this._level.viewport;
                var pad: Int = 100;
                var dx: Float = pt.x * 24 - viewport.x;
                var onScreen: Bool;
                if ((dx < 0.0 ? -dx : dx) <= ((viewport.wid >> 1) + pad : Float)) {
                    var dy: Float = pt.y * 24 - viewport.y;
                    onScreen = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + pad : Float);
                } else {
                    onScreen = false;
                }
                return onScreen ? 2.0 : 0.0;
            });
            dh.score(function(pt) {
                return Math.random();
            });
            return dh.getBest();
        }
        return null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.dynOnChargeStart = function() {
        var dist: Float;
        var distSq: Float;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            dist = 99999.0;
        } else {
            if (arg0Parent == null) {
                distSq = 99999.0;
            } else {
                var hk0: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var centerY: Float = this.cy + this.yr - hk0 * this.hei - (arg0Parent.cy + arg0Parent.yr - hk0 * arg0Parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (this.teleJumpInf.radius < dist) {
            this.tpTo(this.parent);
            return;
        }
        this.lockAiS(0.2);
        this.teleJump.defaultOnChargeStart();
    };
        this.teleJump.dynOnExecute = function(ratio: Float) {
        var dist: Float;
        var distSq: Float;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            dist = 99999.0;
        } else {
            if (arg0Parent == null) {
                distSq = 99999.0;
            } else {
                var hk1: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var centerY: Float = this.cy + this.yr - hk1 * this.hei - (arg0Parent.cy + arg0Parent.yr - hk1 * arg0Parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (this.teleJumpInf.radius < dist) {
            this.tpTo(this.parent);
        }
        var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
        if (pt != null && this.parent.get_pf() != this.get_pf()) {
            this.teleJump.defaultOnExecute(ratio);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var flesh: Int = cast(this._infos.flesh1, Int);
            this.cd.setS("tail", 99999.0, true);
            var arg0Cd2: tool.Cooldown = this.cd;
            arg0Cd2.unset("tailDelay");
            var self = this;
            this.tailUpdate = () -> {
        if (self.cd.has("tail") && !self.cd.has("tailDelay")) {
            var fx2: Fx = self._level.fx;
            var alpha: Float = 0.1 + 0.9 * self.cd._getRatio(self.cd.key("tail"));
            fx2.tailLine(self, flesh, alpha, 0.5, null);
            return;
        }
        return;
        };
        } else {
            this.teleJump.interrupt();
            this.teleJump.resetCoolDown();
        }
    };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        this.teleJump.onJumpEndCallback = this.onTeleJumpEnd;
    }

    public function moveSpeedDistMul(): Float {
        var distRatio: Float;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            var dist: Float;
            if (parent3 == null) {
                dist = 99999.0;
            } else {
                var xPx: Float;
                xPx = (this.cx + this.xr) * 24.0;
                var centerY: Float;
                centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var parentX: Float;
                parentX = (parent3.cx + parent3.xr) * 24.0;
                var parentCenterY: Float;
                parentCenterY = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
                dist = Math.sqrt((xPx - parentX) * (xPx - parentX) + (centerY - parentCenterY) * (centerY - parentCenterY));
            }
            distRatio = dist / 96.0;
        } else {
            distRatio = 1.0;
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var speedComboRun2: Float = parent2.speedComboRun;
        var spdComboKills: Float = parent2.spdComboKills;
        var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = parent2.get_infos().props;
        var value6: Float = (spdComboKills >= props.speedComboMaxMobs ? 1.0 : (parent2.spdComboKills >= parent2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        var value7: Float = 1.0 + speedComboRun2 * value6;
        var highestAffectValue: Float = (parent2.affects[116].length > 0 ? parent2.getHighestAffectValue(116) : 0.0);
        var value8: Float = value7 + highestAffectValue;
        var runSpeedOnTrap: Float = (parent2.affects[72].length > 0 ? parent2.runSpeedOnTrap : 0.0);
        var value9: Float = value8 + runSpeedOnTrap + (parent2.affects[69].length > 0 ? 0.4 : 0.0) + (parent2.affects[71].length > 0 ? 0.2 : 0.0) + (parent2.affects[70].length > 0 ? 0.2 : 0.0) + parent2.activeSkillsManager.getRunSpeedMul();
        var heroSpeedmul: Float = value9 - 1.0;
        return 1.0 + (heroSpeedmul + 0.2) * distRatio;
    }

    public function depop(): Void {
        if (this._level != null) {
            this._level.lAudio.playEventAt(this.getDepopSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        var fx2: Fx = this._level.fx;
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.dirtExplosion(xPx, centerY, 24.0, cast(flesh, Int), cast(this._infos.flesh2, Int));
        super.destroy();
        var flag: Bool;
        if ((cast this.parent : en.Hero) != null) {
            var parent: en.Hero = (cast this.parent : en.Hero);
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        this.restoreItem();
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.has("teleJumping")) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function restoreItem(): Void {
        var heroParent: en.Hero = cast this.parent;
        for (i in (cast heroParent.inventory.items : Array<tool.InventItem>)) {
            if (i.hasTag("PetBuff") && i.permanentId == this.item.permanentId) {
                var oldCD: Float;
                if ((cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i) != null) {
                    var oldSkill: OldSkill;
                    oldSkill = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i);
                    oldCD = oldSkill.framesToSec(oldSkill.coolDownF);
                } else {
                    oldCD = 0.0;
                }
                var rep: tool.InventItem;
                rep = (cast this.parent : en.Hero).transformInventoryItem(i, null);
                if (rep != null) {
                    var s: OldSkill;
                    s = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(rep);
                    if (s != null && oldCD < s.framesToSec(s.coolDownMaxF)) {
                        (cast this.parent : en.Hero).startCooldownForItem(rep, null);
                    }
                }
            }
        }
    }

    public function canBuff(): Bool {
        return true;
    }

    public function buff(): Void {
        var itemData: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var buffedInfCache: Rows.ItemRow2;
        if (this._buffedInfCache != null) {
            buffedInfCache = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var commonProps2: Rows.ItemRowCommonProps = itemData.commonProps;
            var item4: Rows.ItemRow2 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    itemData2 = (cast item5.getItemData());
                    this._baseInfCache = itemData2;
                    buffedInfCache = itemData2;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    itemData3 = (cast item6.getItemData());
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps3 = itemData3.commonProps;
                item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                this._buffedInfCache = item7;
                buffedInfCache = item7;
            }
        }
        cd2.setF("buffed", cast(buffedInfCache.props.duration, Float) * cd3.baseFps, false);
        this.onBuff();
    }

    public function onBuff(): Void {
    }

    public function onDebuff(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast 15;
        var flag: Bool;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= d;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var hasColl: Bool;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var eCx: Int;
                eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var eCenterCy: Int;
                eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = cx;
                    var n6: Int;
                    n6 = centerCy;
                    var n7: Int;
                    n7 = eCx;
                    var n8: Int;
                    n8 = eCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if ((this : Entity)._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = (this : Entity)._level.map;
                        }
                        if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                            if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(cx, centerCy + 1)) {
                                    var rtIndex = centerCy - 1;
                                    flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag3 = true;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                            if ((this : Entity)._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = (this : Entity)._level.map;
                            }
                            if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                        var rtIndex = eCenterCy - 1;
                                        flag6 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = eCx + eCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = eCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = eCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag8: Bool;
                        flag8 = absDiff > absDiff2;
                        if (flag8) {
                            n5 = centerCy;
                            n6 = cx;
                            n7 = eCenterCy;
                            n8 = eCx;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int;
                        diff3 = n7 - n5;
                        var diff4: Int;
                        diff4 = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int;
                        n21 = Math.floor(diff3 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap9 = null;
                                    } else {
                                        levelMap9 = rtOwner._level.map;
                                    }
                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                        if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var cellIdx: Int;
                                    cellIdx = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            var n27: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtOwner._level == null) {
                                        levelMap12 = null;
                                    } else {
                                        levelMap12 = rtOwner._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                        if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                var rtIndex = n22 - 1;
                                                flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var cellIdx: Int;
                                    cellIdx = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n21 - absDiff4;
                                n21 = diff;
                                if (diff < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag2 = flag9;
                    }
                } else {
                    var n30: Int;
                    n30 = cx;
                    var n31: Int;
                    n31 = centerCy;
                    var n32: Int;
                    n32 = eCx;
                    var n33: Int;
                    n33 = eCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int;
                        diff = eCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = eCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag14: Bool;
                        flag14 = absDiff > absDiff2;
                        if (flag14) {
                            n30 = centerCy;
                            n31 = cx;
                            n32 = eCenterCy;
                            n33 = eCx;
                        }
                        if (n32 < n30) {
                            var n38: Int;
                            n38 = n30;
                            n30 = n32;
                            n32 = n38;
                            var n39: Int;
                            n39 = n31;
                            n31 = n33;
                            n33 = n39;
                        }
                        var diff3: Int;
                        diff3 = n32 - n30;
                        var diff4: Int;
                        diff4 = n33 - n31;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n44: Int;
                        n44 = Math.floor(diff3 / 2.0);
                        var n45: Int;
                        n45 = n31;
                        var n46: Int;
                        n46 = (n31 < n33 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            var n47: Int;
                            for (i3 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n44 - absDiff4;
                                n44 = diff;
                                if (diff < 0) {
                                    n45 += n46;
                                    n44 += diff3;
                                }
                            }
                        }
                        flag2 = flag15;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        var levelMap14: LevelMap;
        if (flag2) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(levelMap14.hasColl(eCx2, eCy2));
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "buffed") {
            this.onDebuff();
        }
    }

    public override function postUpdate(): Void {
        if (this.tailUpdate != null) {
            this.tailUpdate();
        }
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public function onHeroTeleport(): Void {
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
    }

    public function playIdleAnim(): Void {
        var hasIdle = this.spr != null && this.spr.get_anim() != null && this.spr.lib.groups.get("idle") != null;
        if (hasIdle) {
            this.spr.get_anim().play("idle", null, null).setPlayRatio(0.0);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                var aSource: Entity;
                aSource = a.source;
                var fx2: Fx;
                fx2 = this._level.fx;
                fx2.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 16777215, null);
            }
            super.lockAiS(0.5);
        }
    }

    public function shouldFollowParent(): Bool {
        var parent: Entity = this.parent;
        var dist: Float;
        if (parent == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (parent == null) {
                distSq = 99999.0;
            } else {
                var dx: Float;
                dx = this.cx + this.xr - (parent.cx + parent.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent.cy + parent.yr - 0.020833333333333332 * parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        return dist > this.followDistance;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var itemInParentInventory: Bool = false;
        var heroParent: en.Hero = cast this.parent;
        for (i in (cast heroParent.inventory.items : Array<tool.InventItem>)) {
            if (this.item.permanentId == i.permanentId) {
                itemInParentInventory = true;
                break;
            }
        }
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (!(!flag && itemInParentInventory && this.item != null || this.cd.has("forceExistence"))) {
            this.depop();
            return;
        }
        var flag2: Bool;
        flag2 = this.item != null && Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) != this.parent.getRelevantTierFor(this.item);
        if (flag2) {
            var relevantTierFor: Int = this.parent.getRelevantTierFor(this.item);
            super.setBrutalityTier(relevantTierFor);
            super.setSurvivalTier(relevantTierFor);
            super.setTacticTier(relevantTierFor);
        }
    }

    public function onTeleJumpEnd(): Void {
        this.tailUpdate = null;
    }

    public function tpTo(target: Entity): Void {
        if (target != null && this._level != null && !this.cd.hasSetF("tpToHero", 0.5 * this.cd.baseFps, false)) {
            this.teleJump.interrupt();
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("teleJumping");
            super.setPosCase(target.cx, target.cy, null, null);
            this._level.fx.petSpawn(this, 14504226);
            this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        }
    }

    public override function outOfGameUpdate(): Void {
        if (this.parent != null && this.parent.get_pf() != null && !this.parent.isOutOfGame) {
            this.tpTo(this.parent);
        }
    }

    public override function onLeaveMap(): Void {
        if (this.parent != null && this._level != null) {
            this.tpTo(this.parent);
        } else {
            super.onLeaveMap();
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        this.tpTo(this.parent);
    }

    public override function onFatalFallDamage(): Void {
        this.tpTo(this.parent);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canBePet && this._level.map.infos.group == 1;
    }

    public override function onFocus(): Void {
        if (this.canBeActivated((cast this.parent : en.Hero))) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], Lang.t.get("U30_PAT_ACTION",null), true);
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.lockAiS(1.0);
        if (longPress) {
            this.petReaction();
        } else {
            this.noPetReaction();
        }
    }

    public function noPetReaction(): Void {
    }

    public function petReaction(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.PetMob.__eclids;
    }
}
