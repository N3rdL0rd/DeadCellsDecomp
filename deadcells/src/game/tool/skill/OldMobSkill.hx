// This file has been completely decompiled.
package tool.skill;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
class OldMobSkill extends OldSkill {
    public var infos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var areas: Array<tool.Area>;
    public var chargeArea: tool.Area;
    public var manual: Bool;
    public var canTriggerThroughWall: Bool;
    public var ignoreGlobalCD: Bool;
    public var allowSameSkillNearby: Bool;
    public var allowInAir: Bool;
    public var canCancelOtherSkills: Bool;
    public var announced: Bool;
    public var hasAnnounceFx: Bool;
    public var interruptIfCannotUseAnymore: Bool;
    public var index: Int;

    public dynamic function canUse(): Bool {
        return true;
    }

    public dynamic function canUseOn(e: Entity): Bool {
        return true;
    }

    public dynamic function getSameSkillLockDuration(chargeF: Float, cooldownF: Float): Float {
        return (chargeF + cooldownF) * 0.6;
    }

    public var applyOnTouchOtherMobsMethod: Bool;

    public dynamic function dynOnBeforePrepare(): Void {
    }

    public dynamic function dynNeedFacing(): Bool {
        return true;
    }

    public dynamic function dynOnAnnounce(): Void {
    }

    public dynamic function dynOnChargingArea(area: tool.Area, ratio: Float): Void {
    }

    public dynamic function dynOnTouchEntity(e: Entity): Void {
    }

    public dynamic function dynOnTouchOtherMobs(e: Entity): Void {
    }

    public var interruptOnNoTarget: Bool;

    public function new(id: String, from: en.Mob) {
        this.interruptOnNoTarget = true;
        this.applyOnTouchOtherMobsMethod = false;
        this.interruptIfCannotUseAnymore = false;
        this.hasAnnounceFx = true;
        this.announced = false;
        this.canCancelOtherSkills = false;
        this.allowInAir = false;
        this.allowSameSkillNearby = false;
        this.ignoreGlobalCD = false;
        this.canTriggerThroughWall = false;
        this.manual = false;
        this.areas = ([] : Array<tool.Area>);
        super(id, from, null);
        this.owner = from;
        this.index = 0;
        while (true) {
            var index2: Int = this.index;
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (index2 >= from._infos.skill.length) {
                break;
            }
            if (from._infos == null) {
                from._infos = Data.mob.byId.get(from.type);
            }
            if (from._infos.skill[this.index].id == id) {
                break;
            }
            this.index++;
        }
    }

    public function _canUse(): Bool {
        return this.canUse();
    }

    public function _canUseOn(e: Entity): Bool {
        return this.canUseOn(e);
    }

    public function initWithInfo(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        this.infos = inf;
    }

    public override function useMobSkillInfos(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, speedMul: Float): Void {
        super.useMobSkillInfos(inf, speedMul);
        this.allowSameSkillNearby = inf.allowSameSkillNearby;
        this.ignoreGlobalCD = inf.ignoreGlobalCD;
        this.allowInAir = inf.allowInAir;
        var propsCanCancelOtherSkills: Null<Bool> = inf.props.canCancelOtherSkills;
        this.canCancelOtherSkills = cast(propsCanCancelOtherSkills, Bool);
        this.hasAnnounceFx = !inf.disableAnnounceFx;
        this.manual = inf.manual;
        if (inf.props.canTriggerThroughWall != null) {
            var propsCanTriggerThroughWall: Null<Bool> = inf.props.canTriggerThroughWall;
            this.canTriggerThroughWall = cast(propsCanTriggerThroughWall, Bool);
        }
        super.useSoundsFromMob(inf);
    }

    public function addFrontCircle(radiusCase: Float, symetrical: Null<Bool> = true, distCase: Null<Float> = 0.0): Void {
        var r: Float = radiusCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(r, null);
        a.setRelativePos(this.owner, r + dist, 0.0);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(r, null);
            a.setRelativePos(this.owner, -r - dist, 0.0);
            this.areas.push(a);
        }
    }

    public function addSurroundingCircle(radiusCase: Float, rx: Float = 0.0, ry: Float = 0.0): Void {
        var a: tool.Area = new tool.Area(radiusCase * 24.0, null);
        a.setRelativePos(this.owner, rx, ry);
        this.areas.push(a);
    }

    public function addFrontRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, heightDistCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var heightDist: Float = cast(heightDistCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, w * 0.5 + dist, heightDist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, -w * 0.5 - dist, heightDist);
            this.areas.push(a);
        }
    }

    public function addAboveRect(widCase: Float, heiCase: Float, distCase: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var dist: Float = cast(distCase, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, 0.0, -h * 0.5 + dist);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, 0.0, h * 0.5 - dist);
            this.areas.push(a);
        }
    }

    public function addBelowRect(widCase: Float, heiCase: Float, distCaseX: Null<Float> = 0.0, distCaseY: Null<Float> = 0.0, symetrical: Null<Bool> = false): Void {
        var w: Float = widCase * 24.0;
        var h: Float = heiCase * 24.0;
        var distY: Float = cast(distCaseY, Float) * 24.0;
        var distX: Float = cast(distCaseX, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this.owner, distX, h * 0.5 + distY);
        this.areas.push(a);
        if (cast(symetrical, Bool)) {
            a = new tool.Area(w, h);
            a.setRelativePos(this.owner, distX, -h * 0.5 - distY);
            this.areas.push(a);
        }
    }

    public function removeAllAreas(): Void {
        this.areas = ([] : Array<tool.Area>);
    }

    public function getArea(index: Int): tool.Area {
        return this.areas[index];
    }

    public function getTouchingAreaFor(e: Entity): tool.Area {
        var var75: Bool;
        if (this.owner != null) {
            var owner3: Entity = this.owner;
            var75 = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            var75 = true;
        }
        if (var75 || e == null || e.life <= 0 || e.destroyed) {
            return null;
        }
        var var669: Bool;
        if (!this.canTriggerThroughWall) {
            var owner4: Entity = this.owner;
            var var15: Bool;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var15 = false;
            } else {
                var var13: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var15 = var13.hasColl(eCx, eCy);
            }
            var var109: Bool;
            if (var15) {
                var109 = owner4.sightCheckCase(e.cx - 1, e.cy, false, null) || owner4.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var var116: Int;
                var116 = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var var127: Int;
                var127 = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var var136: Int;
                var136 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var147: Int;
                var147 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var var148: Int;
                    var148 = var116;
                    var var31: Int;
                    var31 = var127;
                    var var32: Int;
                    var32 = var136;
                    var var33: Int;
                    var33 = var147;
                    var var150: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var var18: LevelMap;
                    var var39: Bool;
                    if (var116 >= 0 && var116 < var150.wid && var127 >= 0 && var127 < var150.hei) {
                        if (var150.hasColl(var116, var127) && var150.collisions[var116 + var127 * var150.wid] & 4 == 0) {
                            if (false) {
                                if (owner4._level == null) {
                                    var18 = null;
                                } else {
                                    var18 = owner4._level.map;
                                }
                                if (var116 >= 0 && var116 < var18.wid && var127 >= 0 && var127 < var18.hei) {
                                    if (var18.collisions[var116 + var127 * var18.wid] & 8 != 0) {
                                        if (var18.hasColl(var116, var127 + 1)) {
                                            var39 = var116 >= 0 && var116 < var18.wid && var127 - 1 >= 0 && var127 - 1 < var18.hei && var18.collisions[var116 + (var127 - 1) * var18.wid] & 512 != 0;
                                        } else {
                                            var39 = true;
                                        }
                                    } else {
                                        var39 = false;
                                    }
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = true;
                        }
                    } else {
                        if (false) {
                            if (owner4._level == null) {
                                var18 = null;
                            } else {
                                var18 = owner4._level.map;
                            }
                            if (var116 >= 0 && var116 < var18.wid && var127 >= 0 && var127 < var18.hei) {
                                if (var18.collisions[var116 + var127 * var18.wid] & 8 != 0) {
                                    if (var18.hasColl(var116, var127 + 1)) {
                                        var39 = var116 >= 0 && var116 < var18.wid && var127 - 1 >= 0 && var127 - 1 < var18.hei && var18.collisions[var116 + (var127 - 1) * var18.wid] & 512 != 0;
                                    } else {
                                        var39 = true;
                                    }
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = false;
                        }
                    }
                    var var42: Bool;
                    if (!var39) {
                        var var236: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var var238: Int;
                        var238 = cast(null, Int);
                        var var241: Int;
                        var241 = var116 + var127 * var236.wid;
                        if (var241 >= var236.fastSpots.length) {
                            var42 = false;
                        } else {
                            var var43: SpotFlags;
                            var43 = var236.fastSpots[var241];
                            if (var43 != null && (var238 > 31 ? var43.high : var43.low) & 1 << var238 != 0) { var42 = true; } else { var42 = false; }
                        }
                    } else {
                        var42 = true;
                    }
                    var var362: Bool;
                    if (var42) {
                        var var252: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var var37: LevelMap;
                        var var45: Bool;
                        if (var136 >= 0 && var136 < var252.wid && var147 >= 0 && var147 < var252.hei) {
                            if (var252.hasColl(var136, var147) && var252.collisions[var136 + var147 * var252.wid] & 4 == 0) {
                                if (false) {
                                    if (owner4._level == null) {
                                        var37 = null;
                                    } else {
                                        var37 = owner4._level.map;
                                    }
                                    if (var136 >= 0 && var136 < var37.wid && var147 >= 0 && var147 < var37.hei) {
                                        if (var37.collisions[var136 + var147 * var37.wid] & 8 != 0) {
                                            if (var37.hasColl(var136, var147 + 1)) {
                                                var45 = var136 >= 0 && var136 < var37.wid && var147 - 1 >= 0 && var147 - 1 < var37.hei && var37.collisions[var136 + (var147 - 1) * var37.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var37 = null;
                                } else {
                                    var37 = owner4._level.map;
                                }
                                if (var136 >= 0 && var136 < var37.wid && var147 >= 0 && var147 < var37.hei) {
                                    if (var37.collisions[var136 + var147 * var37.wid] & 8 != 0) {
                                        if (var37.hasColl(var136, var147 + 1)) {
                                            var45 = var136 >= 0 && var136 < var37.wid && var147 - 1 >= 0 && var147 - 1 < var37.hei && var37.collisions[var136 + (var147 - 1) * var37.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        var var46: Bool;
                        if (!var45) {
                            var var343: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var var345: Int;
                            var345 = cast(null, Int);
                            var var348: Int;
                            var348 = var136 + var147 * var343.wid;
                            if (var348 >= var343.fastSpots.length) {
                                var46 = false;
                            } else {
                                var var353: SpotFlags;
                                var353 = var343.fastSpots[var348];
                                if (var353 != null && (var345 > 31 ? var353.high : var353.low) & 1 << var345 != 0) { var46 = true; } else { var46 = false; }
                            }
                        } else {
                            var46 = true;
                        }
                        var362 = !var46;
                    } else {
                        var362 = true;
                    }
                    if (var362) {
                        var109 = false;
                    } else {
                        var var365: Int;
                        var365 = var147 - var127;
                        var var366: Int;
                        var366 = var136 - var116;
                        var var368: Int;
                        var368 = (var365 < 0 ? -var365 : var365);
                        var var370: Int;
                        var370 = (var366 < 0 ? -var366 : var366);
                        var var371: Bool;
                        var371 = var368 > var370;
                        if (var368 > var370) {
                            var148 = var127;
                            var31 = var116;
                            var32 = var147;
                            var33 = var136;
                        }
                        if (var32 < var148) {
                            var var372: Int;
                            var372 = var148;
                            var148 = var32;
                            var32 = var372;
                            var var373: Int;
                            var373 = var31;
                            var31 = var33;
                            var33 = var373;
                        }
                        var var374: Int;
                        var374 = var32 - var148;
                        var var375: Int;
                        var375 = var33 - var31;
                        var var377: Int;
                        var var377T: Int = (var375 < 0 ? -var375 : var375);
                        var377 = Math.floor(var377T);
                        var var381: Int;
                        var381 = Math.floor(var374 / 2.0);
                        var var50: Int;
                        var50 = var31;
                        var var51: Int;
                        var51 = (var31 < var33 ? 1 : -1);
                        var var382: Bool;
                        var382 = true;
                        if (var371) {
                            var var53: Int;
                            var53 = var32 + 1;
                            for (var383 in var148...var53) {
                                var var385: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var var418: LevelMap;
                                var var424: Array<Int>;
                                var var425: Int;
                                var var427: Int;
                                var var429: Int;
                                var var59: Bool;
                                if (var50 >= 0 && var50 < var385.wid && var383 >= 0 && var383 < var385.hei) {
                                    var var404: Bool;
                                    if (var50 >= 0 && var50 < var385.wid && var383 >= 0 && var383 < var385.hei) {
                                        var wid2: Int;
                                        wid2 = var385.wid;
                                        var404 = var385.collisions[var50 + var383 * var385.wid] & 1 != 0;
                                    } else {
                                        var404 = true;
                                    }
                                    if (var404) {
                                        var wid3: Int;
                                        wid3 = var385.wid;
                                        if (var385.collisions[var50 + var383 * var385.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var418 = null;
                                                } else {
                                                    var418 = owner4._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var418.wid && var383 >= 0 && var383 < var418.hei) {
                                                    var424 = var418.collisions;
                                                    var425 = var418.wid;
                                                    var427 = var50 + var383 * var425;
                                                    var429 = var424[var427];
                                                    if (var429 & 8 != 0) {
                                                        if (var418.hasColl(var50, var383 + 1)) {
                                                            var59 = var50 >= 0 && var50 < var418.wid && var383 - 1 >= 0 && var383 - 1 < var418.hei && var418.collisions[var50 + (var383 - 1) * var418.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var418 = null;
                                        } else {
                                            var418 = owner4._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var418.wid && var383 >= 0 && var383 < var418.hei) {
                                            var424 = var418.collisions;
                                            var425 = var418.wid;
                                            var427 = var50 + var383 * var425;
                                            var429 = var424[var427];
                                            if (var429 & 8 != 0) {
                                                if (var418.hasColl(var50, var383 + 1)) {
                                                    var59 = var50 >= 0 && var50 < var418.wid && var383 - 1 >= 0 && var383 - 1 < var418.hei && var418.collisions[var50 + (var383 - 1) * var418.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                var var61: Bool;
                                if (!var59) {
                                    var var472: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var var474: Int;
                                    var474 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var472.wid;
                                    var var477: Int;
                                    var477 = var50 + var383 * var472.wid;
                                    if (var477 >= var472.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var472.fastSpots;
                                        var var482: SpotFlags;
                                        var482 = var472.fastSpots[var477];
                                        if (var482 != null && (var474 > 31 ? var482.high : var482.low) & 1 << var474 != 0) { var61 = true; } else { var61 = false; }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var382 = false;
                                    break;
                                }
                                var var492: Int;
                                var492 = var381 - var377;
                                var381 = var492;
                                if (var492 < 0) {
                                    var50 += var51;
                                    var381 += var374;
                                }
                            }
                        } else {
                            var var498: Int;
                            var498 = var32 + 1;
                            for (var499 in var148...var498) {
                                var var501: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var var537: LevelMap;
                                var var543: Array<Int>;
                                var var544: Int;
                                var var546: Int;
                                var var548: Int;
                                var var592: Bool;
                                if (var499 >= 0 && var499 < var501.wid && var50 >= 0 && var50 < var501.hei) {
                                    var var523: Bool;
                                    if (var499 >= 0 && var499 < var501.wid && var50 >= 0 && var50 < var501.hei) {
                                        var wid5: Int;
                                        wid5 = var501.wid;
                                        var523 = var501.collisions[var499 + var50 * var501.wid] & 1 != 0;
                                    } else {
                                        var523 = true;
                                    }
                                    if (var523) {
                                        var wid6: Int;
                                        wid6 = var501.wid;
                                        if (var501.collisions[var499 + var50 * var501.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var537 = null;
                                                } else {
                                                    var537 = owner4._level.map;
                                                }
                                                if (var499 >= 0 && var499 < var537.wid && var50 >= 0 && var50 < var537.hei) {
                                                    var543 = var537.collisions;
                                                    var544 = var537.wid;
                                                    var546 = var499 + var50 * var544;
                                                    var548 = var543[var546];
                                                    if (var548 & 8 != 0) {
                                                        if (var537.hasColl(var499, var50 + 1)) {
                                                            var592 = var499 >= 0 && var499 < var537.wid && var50 - 1 >= 0 && var50 - 1 < var537.hei && var537.collisions[var499 + (var50 - 1) * var537.wid] & 512 != 0;
                                                        } else {
                                                            var592 = true;
                                                        }
                                                    } else {
                                                        var592 = false;
                                                    }
                                                } else {
                                                    var592 = false;
                                                }
                                            } else {
                                                var592 = false;
                                            }
                                        } else {
                                            var592 = true;
                                        }
                                    } else {
                                        var592 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var537 = null;
                                        } else {
                                            var537 = owner4._level.map;
                                        }
                                        if (var499 >= 0 && var499 < var537.wid && var50 >= 0 && var50 < var537.hei) {
                                            var543 = var537.collisions;
                                            var544 = var537.wid;
                                            var546 = var499 + var50 * var544;
                                            var548 = var543[var546];
                                            if (var548 & 8 != 0) {
                                                if (var537.hasColl(var499, var50 + 1)) {
                                                    var592 = var499 >= 0 && var499 < var537.wid && var50 - 1 >= 0 && var50 - 1 < var537.hei && var537.collisions[var499 + (var50 - 1) * var537.wid] & 512 != 0;
                                                } else {
                                                    var592 = true;
                                                }
                                            } else {
                                                var592 = false;
                                            }
                                        } else {
                                            var592 = false;
                                        }
                                    } else {
                                        var592 = false;
                                    }
                                }
                                var var602: Bool;
                                if (!var592) {
                                    var var594: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var var596: Int;
                                    var596 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var594.wid;
                                    var var599: Int;
                                    var599 = var499 + var50 * var594.wid;
                                    if (var599 >= var594.fastSpots.length) {
                                        var602 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var594.fastSpots;
                                        var var605: SpotFlags;
                                        var605 = var594.fastSpots[var599];
                                        if (var605 != null && (var596 > 31 ? var605.high : var605.low) & 1 << var596 != 0) { var602 = true; } else { var602 = false; }
                                    }
                                } else {
                                    var602 = true;
                                }
                                if (!var602) {
                                    var382 = false;
                                    break;
                                }
                                var var615: Int;
                                var615 = var381 - var377;
                                var381 = var615;
                                if (var615 < 0) {
                                    var50 += var51;
                                    var381 += var374;
                                }
                            }
                        }
                        var109 = var382;
                    }
                } else {
                    var var619: Int;
                    var619 = var116;
                    var var620: Int;
                    var620 = var127;
                    var var621: Int;
                    var621 = var136;
                    var var622: Int;
                    var622 = var147;
                    var var62: ((Int, Int) -> Bool) = (false ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (var62(var116, var127) && var62(var136, var147)) {
                        var var626: Int;
                        var626 = var147 - var127;
                        var var627: Int;
                        var627 = var136 - var116;
                        var var629: Int;
                        var629 = (var626 < 0 ? -var626 : var626);
                        var var631: Int;
                        var631 = (var627 < 0 ? -var627 : var627);
                        var var632: Bool;
                        var632 = var629 > var631;
                        if (var629 > var631) {
                            var619 = var127;
                            var620 = var116;
                            var621 = var147;
                            var622 = var136;
                        }
                        if (var621 < var619) {
                            var var633: Int;
                            var633 = var619;
                            var619 = var621;
                            var621 = var633;
                            var var634: Int;
                            var634 = var620;
                            var620 = var622;
                            var622 = var634;
                        }
                        var var635: Int;
                        var635 = var621 - var619;
                        var var636: Int;
                        var636 = var622 - var620;
                        var var640: Int;
                        var var640T: Int = (var636 < 0 ? -var636 : var636);
                        var640 = Math.floor(var640T);
                        var var644: Int;
                        var644 = Math.floor(var635 / 2.0);
                        var var645: Int;
                        var645 = var620;
                        var var646: Int;
                        var646 = (var620 < var622 ? 1 : -1);
                        var var647: Bool;
                        var647 = true;
                        if (var632) {
                            var var650: Int;
                            var650 = var621 + 1;
                            for (var651 in var619...var650) {
                                var var652: Bool;
                                var652 = var62(var645, var651);
                                if (!var652) {
                                    var647 = false;
                                    break;
                                }
                                var var654: Int;
                                var654 = var644 - var640;
                                var644 = var654;
                                if (var654 < 0) {
                                    var645 += var646;
                                    var644 += var635;
                                }
                            }
                        } else {
                            var var660: Int;
                            var660 = var621 + 1;
                            for (var661 in var619...var660) {
                                var var662: Bool;
                                var662 = var62(var661, var645);
                                if (!var662) {
                                    var647 = false;
                                    break;
                                }
                                var var664: Int;
                                var664 = var644 - var640;
                                var644 = var664;
                                if (var664 < 0) {
                                    var645 += var646;
                                    var644 += var635;
                                }
                            }
                        }
                        var109 = var647;
                    } else {
                        var109 = false;
                    }
                }
            }
            var669 = !var109;
        } else {
            var669 = false;
        }
        if (var669) {
            return null;
        }
        for (a in this.areas) {
            var var682: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var var686: Float;
                        if (a.relativeTo == null) {
                            var686 = a.x;
                        } else {
                            var aRelativeTo: Entity;
                            aRelativeTo = a.relativeTo;
                            var cx2: Int;
                            cx2 = aRelativeTo.cx;
                            var cx3: Float;
                            cx3 = aRelativeTo.cx;
                            var xr2: Float;
                            xr2 = aRelativeTo.xr;
                            var var693: Float;
                            var693 = (cx3 + aRelativeTo.xr) * 24.0;
                            var aRelativeTo2: Entity;
                            aRelativeTo2 = a.relativeTo;
                            var686 = var693 + a.x * a.relativeTo.dir;
                        }
                        var eCx2: Int;
                        eCx2 = e.cx;
                        var eCx3: Float;
                        eCx3 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var704: Float;
                        var704 = (eCx3 + e.xr) * 24.0;
                        var eRadius: Float;
                        eRadius = e.radius;
                        var var706: Float;
                        var706 = var704 - e.radius;
                        var aWidPx: Float;
                        aWidPx = a.widPx;
                        var var749: Bool;
                        if (var686 >= var706 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var718: Float;
                            if (a.relativeTo == null) {
                                var718 = a.x;
                            } else {
                                var aRelativeTo3: Entity;
                                aRelativeTo3 = a.relativeTo;
                                var cx4: Int;
                                cx4 = aRelativeTo3.cx;
                                var cx5: Float;
                                cx5 = aRelativeTo3.cx;
                                var xr3: Float;
                                xr3 = aRelativeTo3.xr;
                                var var725: Float;
                                var725 = (cx5 + aRelativeTo3.xr) * 24.0;
                                var aRelativeTo4: Entity;
                                aRelativeTo4 = a.relativeTo;
                                var718 = var725 + a.x * a.relativeTo.dir;
                            }
                            var eCx4: Int;
                            eCx4 = e.cx;
                            var eCx5: Float;
                            eCx5 = e.cx;
                            var eXr2: Float;
                            eXr2 = e.xr;
                            var var736: Float;
                            var736 = (eCx5 + e.xr) * 24.0;
                            var eRadius2: Float;
                            eRadius2 = e.radius;
                            var var738: Float;
                            var738 = var736 + e.radius;
                            var aWidPx2: Float;
                            aWidPx2 = a.widPx;
                            var749 = var718 < var738 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var749 = false;
                        }
                        var var809: Bool;
                        if (var749) {
                            var var751: Float;
                            if (a.relativeTo == null) {
                                var751 = a.y;
                            } else {
                                var aRelativeTo5: Entity;
                                aRelativeTo5 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo6: Entity;
                                    aRelativeTo6 = a.relativeTo;
                                    var cy2: Int;
                                    cy2 = aRelativeTo6.cy;
                                    var cy3: Float;
                                    cy3 = aRelativeTo6.cy;
                                    var yr2: Float;
                                    yr2 = aRelativeTo6.yr;
                                    var var766: Float;
                                    var766 = (cy3 + aRelativeTo6.yr) * 24.0;
                                    var aRelativeTo7: Entity;
                                    aRelativeTo7 = a.relativeTo;
                                    var751 = var766 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    var cy4: Int;
                                    cy4 = aRelativeTo8.cy;
                                    var cy5: Float;
                                    cy5 = aRelativeTo8.cy;
                                    var yr3: Float;
                                    yr3 = aRelativeTo8.yr;
                                    var var779: Float;
                                    var779 = (cy5 + aRelativeTo8.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = aRelativeTo8.hei;
                                    var751 = var779 - aRelativeTo8.hei * 0.5 + a.y;
                                }
                            }
                            var eCy2: Int;
                            eCy2 = e.cy;
                            var eCy3: Float;
                            eCy3 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var var790: Float;
                            var790 = (eCy3 + e.yr) * 24.0;
                            var eHei: Float;
                            eHei = e.hei;
                            var var794: Float;
                            var794 = var790 - e.hei * 0.5;
                            var eHei2: Float;
                            eHei2 = e.hei;
                            var var798: Float;
                            var798 = var794 - e.hei * 0.5;
                            var aWidPx3: Float;
                            aWidPx3 = a.widPx;
                            var809 = var751 >= var798 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var809 = false;
                        }
                        if (var809) {
                            var var811: Float;
                            if (a.relativeTo == null) {
                                var811 = a.y;
                            } else {
                                var aRelativeTo9: Entity;
                                aRelativeTo9 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo10: Entity;
                                    aRelativeTo10 = a.relativeTo;
                                    var cy6: Int;
                                    cy6 = aRelativeTo10.cy;
                                    var cy7: Float;
                                    cy7 = aRelativeTo10.cy;
                                    var yr4: Float;
                                    yr4 = aRelativeTo10.yr;
                                    var var827: Float;
                                    var827 = (cy7 + aRelativeTo10.yr) * 24.0;
                                    var aRelativeTo11: Entity;
                                    aRelativeTo11 = a.relativeTo;
                                    var811 = var827 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo12: Entity;
                                    aRelativeTo12 = a.relativeTo;
                                    var cy8: Int;
                                    cy8 = aRelativeTo12.cy;
                                    var cy9: Float;
                                    cy9 = aRelativeTo12.cy;
                                    var yr5: Float;
                                    yr5 = aRelativeTo12.yr;
                                    var var840: Float;
                                    var840 = (cy9 + aRelativeTo12.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = aRelativeTo12.hei;
                                    var811 = var840 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            var eCy4: Int;
                            eCy4 = e.cy;
                            var eCy5: Float;
                            eCy5 = e.cy;
                            var eYr2: Float;
                            eYr2 = e.yr;
                            var var851: Float;
                            var851 = (eCy5 + e.yr) * 24.0;
                            var eHei3: Float;
                            eHei3 = e.hei;
                            var var855: Float;
                            var855 = var851 - e.hei * 0.5;
                            var eHei4: Float;
                            eHei4 = e.hei;
                            var var859: Float;
                            var859 = var855 + e.hei * 0.5;
                            var aWidPx4: Float;
                            aWidPx4 = a.widPx;
                            var682 = var811 < var859 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var682 = false;
                        }
                    } else {
                        var var873: Float;
                        if (a.relativeTo == null) {
                            var873 = a.x;
                        } else {
                            var aRelativeTo13: Entity;
                            aRelativeTo13 = a.relativeTo;
                            var cx6: Int;
                            cx6 = aRelativeTo13.cx;
                            var cx7: Float;
                            cx7 = aRelativeTo13.cx;
                            var xr4: Float;
                            xr4 = aRelativeTo13.xr;
                            var var880: Float;
                            var880 = (cx7 + aRelativeTo13.xr) * 24.0;
                            var aRelativeTo14: Entity;
                            aRelativeTo14 = a.relativeTo;
                            var873 = var880 + a.x * a.relativeTo.dir;
                        }
                        var eCx6: Int;
                        eCx6 = e.cx;
                        var eCx7: Float;
                        eCx7 = e.cx;
                        var eXr3: Float;
                        eXr3 = e.xr;
                        var var891: Float;
                        var891 = (eCx7 + e.xr) * 24.0;
                        var eRadius3: Float;
                        eRadius3 = e.radius;
                        var var893: Float;
                        var893 = var891 - e.radius;
                        var aWidPx5: Float;
                        aWidPx5 = a.widPx;
                        var var924: Bool;
                        if (var873 >= var893 - a.widPx * 0.5) {
                            var var899: Float;
                            if (a.relativeTo == null) {
                                var899 = a.x;
                            } else {
                                var aRelativeTo15: Entity;
                                aRelativeTo15 = a.relativeTo;
                                var cx8: Int;
                                cx8 = aRelativeTo15.cx;
                                var cx9: Float;
                                cx9 = aRelativeTo15.cx;
                                var xr5: Float;
                                xr5 = aRelativeTo15.xr;
                                var var906: Float;
                                var906 = (cx9 + aRelativeTo15.xr) * 24.0;
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                var899 = var906 + a.x * a.relativeTo.dir;
                            }
                            var eCx8: Int;
                            eCx8 = e.cx;
                            var eCx9: Float;
                            eCx9 = e.cx;
                            var eXr4: Float;
                            eXr4 = e.xr;
                            var var917: Float;
                            var917 = (eCx9 + e.xr) * 24.0;
                            var eRadius4: Float;
                            eRadius4 = e.radius;
                            var var919: Float;
                            var919 = var917 + e.radius;
                            var aWidPx6: Float;
                            aWidPx6 = a.widPx;
                            var924 = var899 < var919 + a.widPx * 0.5;
                        } else {
                            var924 = false;
                        }
                        var var979: Bool;
                        if (var924) {
                            var var926: Float;
                            if (a.relativeTo == null) {
                                var926 = a.y;
                            } else {
                                var aRelativeTo17: Entity;
                                aRelativeTo17 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo18: Entity;
                                    aRelativeTo18 = a.relativeTo;
                                    var cy10: Int;
                                    cy10 = aRelativeTo18.cy;
                                    var cy11: Float;
                                    cy11 = aRelativeTo18.cy;
                                    var yr6: Float;
                                    yr6 = aRelativeTo18.yr;
                                    var var942: Float;
                                    var942 = (cy11 + aRelativeTo18.yr) * 24.0;
                                    var aRelativeTo19: Entity;
                                    aRelativeTo19 = a.relativeTo;
                                    var926 = var942 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo20: Entity;
                                    aRelativeTo20 = a.relativeTo;
                                    var cy12: Int;
                                    cy12 = aRelativeTo20.cy;
                                    var cy13: Float;
                                    cy13 = aRelativeTo20.cy;
                                    var yr7: Float;
                                    yr7 = aRelativeTo20.yr;
                                    var var955: Float;
                                    var955 = (cy13 + aRelativeTo20.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = aRelativeTo20.hei;
                                    var926 = var955 - aRelativeTo20.hei * 0.5 + a.y;
                                }
                            }
                            var eCy6: Int;
                            eCy6 = e.cy;
                            var eCy7: Float;
                            eCy7 = e.cy;
                            var eYr3: Float;
                            eYr3 = e.yr;
                            var var966: Float;
                            var966 = (eCy7 + e.yr) * 24.0;
                            var eHei5: Float;
                            eHei5 = e.hei;
                            var var970: Float;
                            var970 = var966 - e.hei * 0.5;
                            var eHei6: Float;
                            eHei6 = e.hei;
                            var var974: Float;
                            var974 = var970 - e.hei * 0.5;
                            var aHeiPx: Float;
                            aHeiPx = a.heiPx;
                            var979 = var926 >= var974 - a.heiPx * 0.5;
                        } else {
                            var979 = false;
                        }
                        if (var979) {
                            var var981: Float;
                            if (a.relativeTo == null) {
                                var981 = a.y;
                            } else {
                                var aRelativeTo21: Entity;
                                aRelativeTo21 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo22: Entity;
                                    aRelativeTo22 = a.relativeTo;
                                    var cy14: Int;
                                    cy14 = aRelativeTo22.cy;
                                    var cy15: Float;
                                    cy15 = aRelativeTo22.cy;
                                    var yr8: Float;
                                    yr8 = aRelativeTo22.yr;
                                    var var997: Float;
                                    var997 = (cy15 + aRelativeTo22.yr) * 24.0;
                                    var aRelativeTo23: Entity;
                                    aRelativeTo23 = a.relativeTo;
                                    var981 = var997 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo24: Entity;
                                    aRelativeTo24 = a.relativeTo;
                                    var cy16: Int;
                                    cy16 = aRelativeTo24.cy;
                                    var cy17: Float;
                                    cy17 = aRelativeTo24.cy;
                                    var yr9: Float;
                                    yr9 = aRelativeTo24.yr;
                                    var var1010: Float;
                                    var1010 = (cy17 + aRelativeTo24.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = aRelativeTo24.hei;
                                    var981 = var1010 - aRelativeTo24.hei * 0.5 + a.y;
                                }
                            }
                            var eCy8: Int;
                            eCy8 = e.cy;
                            var eCy9: Float;
                            eCy9 = e.cy;
                            var eYr4: Float;
                            eYr4 = e.yr;
                            var var1021: Float;
                            var1021 = (eCy9 + e.yr) * 24.0;
                            var eHei7: Float;
                            eHei7 = e.hei;
                            var var1025: Float;
                            var1025 = var1021 - e.hei * 0.5;
                            var eHei8: Float;
                            eHei8 = e.hei;
                            var var1029: Float;
                            var1029 = var1025 + e.hei * 0.5;
                            var aHeiPx2: Float;
                            aHeiPx2 = a.heiPx;
                            var682 = var981 < var1029 + a.heiPx * 0.5;
                        } else {
                            var682 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var var1039: Float;
                        if (a.relativeTo == null) {
                            var1039 = a.x;
                        } else {
                            var aRelativeTo25: Entity;
                            aRelativeTo25 = a.relativeTo;
                            var cx10: Int;
                            cx10 = aRelativeTo25.cx;
                            var cx11: Float;
                            cx11 = aRelativeTo25.cx;
                            var xr6: Float;
                            xr6 = aRelativeTo25.xr;
                            var var1044: Float;
                            var1044 = cx11 + aRelativeTo25.xr;
                            var aRelativeTo26: Entity;
                            aRelativeTo26 = a.relativeTo;
                            var1039 = var1044 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var var1055: Float;
                        if (a.relativeTo == null) {
                            var1055 = a.y;
                        } else {
                            var aRelativeTo27: Entity;
                            aRelativeTo27 = a.relativeTo;
                            if (a.relativeTo.affects[0].length > 0) {
                                var aRelativeTo28: Entity;
                                aRelativeTo28 = a.relativeTo;
                                var cy18: Int;
                                cy18 = aRelativeTo28.cy;
                                var cy19: Float;
                                cy19 = aRelativeTo28.cy;
                                var yr10: Float;
                                yr10 = aRelativeTo28.yr;
                                var var1069: Float;
                                var1069 = cy19 + aRelativeTo28.yr;
                                var aRelativeTo29: Entity;
                                aRelativeTo29 = a.relativeTo;
                                var1055 = var1069 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var aRelativeTo30: Entity;
                                aRelativeTo30 = a.relativeTo;
                                var cy20: Int;
                                cy20 = aRelativeTo30.cy;
                                var cy21: Float;
                                cy21 = aRelativeTo30.cy;
                                var yr11: Float;
                                yr11 = aRelativeTo30.yr;
                                var var1083: Float;
                                var1083 = cy21 + aRelativeTo30.yr;
                                var hei6: Float;
                                hei6 = aRelativeTo30.hei;
                                var1055 = var1083 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                            }
                        }
                        var eCx10: Int;
                        eCx10 = e.cx;
                        var eCx11: Float;
                        eCx11 = e.cx;
                        var eXr5: Float;
                        eXr5 = e.xr;
                        var var1097: Float;
                        var1097 = (eCx11 + e.xr) * 24.0;
                        var eCy10: Int;
                        eCy10 = e.cy;
                        var eCy11: Float;
                        eCy11 = e.cy;
                        var eYr5: Float;
                        eYr5 = e.yr;
                        var var1103: Float;
                        var1103 = (eCy11 + e.yr) * 24.0;
                        var eHei9: Float;
                        eHei9 = e.hei;
                        var var1107: Float;
                        var1107 = var1103 - e.hei * 0.5;
                        var aWidPx7: Float;
                        aWidPx7 = a.widPx;
                        var var1120: Float;
                        var1120 = a.widPx / 24.0 * 24.0 * 0.5;
                        var eRadius5: Float;
                        eRadius5 = e.radius;
                        var var1122: Float;
                        var1122 = var1120 + e.radius;
                        var aWidPx8: Float;
                        aWidPx8 = a.widPx;
                        var var1124: Float;
                        var1124 = a.widPx / 24.0;
                        var eRadius6: Float;
                        eRadius6 = e.radius;
                        var682 = (var1039 - var1097) * (var1039 - var1097) + (var1055 - var1107) * (var1055 - var1107) <= var1122 * (var1124 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var1135: Float;
                        if (a.relativeTo == null) {
                            var1135 = a.x;
                        } else {
                            var aRelativeTo31: Entity;
                            aRelativeTo31 = a.relativeTo;
                            var cx12: Int;
                            cx12 = aRelativeTo31.cx;
                            var cx13: Float;
                            cx13 = aRelativeTo31.cx;
                            var xr7: Float;
                            xr7 = aRelativeTo31.xr;
                            var var1140: Float;
                            var1140 = cx13 + aRelativeTo31.xr;
                            var aRelativeTo32: Entity;
                            aRelativeTo32 = a.relativeTo;
                            var1135 = var1140 * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var eCx12: Int;
                        eCx12 = e.cx;
                        var eCx13: Float;
                        eCx13 = e.cx;
                        var eXr6: Float;
                        eXr6 = e.xr;
                        var var1154: Float;
                        var1154 = (eCx13 + e.xr) * 24.0;
                        var aWidPx9: Float;
                        aWidPx9 = a.widPx;
                        var var1158: Float;
                        var1158 = var1135 - a.widPx * 0.5;
                        var eRadius7: Float;
                        eRadius7 = e.radius;
                        var var1193: Bool;
                        if (var1154 >= var1158 - e.radius * 0.75) {
                            var var1165: Float;
                            if (a.relativeTo == null) {
                                var1165 = a.x;
                            } else {
                                var aRelativeTo33: Entity;
                                aRelativeTo33 = a.relativeTo;
                                var cx14: Int;
                                cx14 = aRelativeTo33.cx;
                                var cx15: Float;
                                cx15 = aRelativeTo33.cx;
                                var xr8: Float;
                                xr8 = aRelativeTo33.xr;
                                var var1170: Float;
                                var1170 = cx15 + aRelativeTo33.xr;
                                var aRelativeTo34: Entity;
                                aRelativeTo34 = a.relativeTo;
                                var1165 = var1170 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var eCx14: Int;
                            eCx14 = e.cx;
                            var eCx15: Float;
                            eCx15 = e.cx;
                            var eXr7: Float;
                            eXr7 = e.xr;
                            var var1182: Float;
                            var1182 = eCx15 + e.xr;
                            var aWidPx10: Float;
                            aWidPx10 = a.widPx;
                            var var1188: Float;
                            var1188 = var1165 + a.widPx * 0.5;
                            var eRadius8: Float;
                            eRadius8 = e.radius;
                            var1193 = var1182 * 24.0 < var1188 + e.radius * 0.75;
                        } else {
                            var1193 = false;
                        }
                        var var1251: Bool;
                        if (var1193) {
                            var var1196: Float;
                            if (a.relativeTo == null) {
                                var1196 = a.y;
                            } else {
                                var aRelativeTo35: Entity;
                                aRelativeTo35 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo36: Entity;
                                    aRelativeTo36 = a.relativeTo;
                                    var cy22: Int;
                                    cy22 = aRelativeTo36.cy;
                                    var cy23: Float;
                                    cy23 = aRelativeTo36.cy;
                                    var yr12: Float;
                                    yr12 = aRelativeTo36.yr;
                                    var var1210: Float;
                                    var1210 = cy23 + aRelativeTo36.yr;
                                    var aRelativeTo37: Entity;
                                    aRelativeTo37 = a.relativeTo;
                                    var1196 = var1210 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo38: Entity;
                                    aRelativeTo38 = a.relativeTo;
                                    var cy24: Int;
                                    cy24 = aRelativeTo38.cy;
                                    var cy25: Float;
                                    cy25 = aRelativeTo38.cy;
                                    var yr13: Float;
                                    yr13 = aRelativeTo38.yr;
                                    var var1224: Float;
                                    var1224 = cy25 + aRelativeTo38.yr;
                                    var hei7: Float;
                                    hei7 = aRelativeTo38.hei;
                                    var1196 = var1224 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                }
                            }
                            var eCy12: Int;
                            eCy12 = e.cy;
                            var eCy13: Float;
                            eCy13 = e.cy;
                            var eYr6: Float;
                            eYr6 = e.yr;
                            var var1238: Float;
                            var1238 = (eCy13 + e.yr) * 24.0;
                            var eHei10: Float;
                            eHei10 = e.hei;
                            var var1242: Float;
                            var1242 = var1238 - e.hei * 0.5;
                            var aHeiPx3: Float;
                            aHeiPx3 = a.heiPx;
                            var var1246: Float;
                            var1246 = var1196 - a.heiPx * 0.5;
                            var eRadius9: Float;
                            eRadius9 = e.radius;
                            var1251 = var1242 >= var1246 - e.radius * 0.75;
                        } else {
                            var1251 = false;
                        }
                        if (var1251) {
                            var var1254: Float;
                            if (a.relativeTo == null) {
                                var1254 = a.y;
                            } else {
                                var aRelativeTo39: Entity;
                                aRelativeTo39 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo40: Entity;
                                    aRelativeTo40 = a.relativeTo;
                                    var cy26: Int;
                                    cy26 = aRelativeTo40.cy;
                                    var cy27: Float;
                                    cy27 = aRelativeTo40.cy;
                                    var yr14: Float;
                                    yr14 = aRelativeTo40.yr;
                                    var var1268: Float;
                                    var1268 = cy27 + aRelativeTo40.yr;
                                    var aRelativeTo41: Entity;
                                    aRelativeTo41 = a.relativeTo;
                                    var1254 = var1268 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo42: Entity;
                                    aRelativeTo42 = a.relativeTo;
                                    var cy28: Int;
                                    cy28 = aRelativeTo42.cy;
                                    var cy29: Float;
                                    cy29 = aRelativeTo42.cy;
                                    var yr15: Float;
                                    yr15 = aRelativeTo42.yr;
                                    var var1282: Float;
                                    var1282 = cy29 + aRelativeTo42.yr;
                                    var hei8: Float;
                                    hei8 = aRelativeTo42.hei;
                                    var1254 = var1282 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                }
                            }
                            var eCy14: Int;
                            eCy14 = e.cy;
                            var eCy15: Float;
                            eCy15 = e.cy;
                            var eYr7: Float;
                            eYr7 = e.yr;
                            var var1296: Float;
                            var1296 = (eCy15 + e.yr) * 24.0;
                            var eHei11: Float;
                            eHei11 = e.hei;
                            var var1300: Float;
                            var1300 = var1296 - e.hei * 0.5;
                            var aHeiPx4: Float;
                            aHeiPx4 = a.heiPx;
                            var var1304: Float;
                            var1304 = var1254 + a.heiPx * 0.5;
                            var eRadius10: Float;
                            eRadius10 = e.radius;
                            var682 = var1300 < var1304 + e.radius * 0.75;
                        } else {
                            var682 = false;
                        }
                    }
                }
            } else {
                var682 = false;
            }
            var var1332: Bool;
            if (var682) {
                var eAffects: Array<Dynamic>;
                eAffects = e.affects;
                if (e.affects[48].length > 0 && !e.invisibilitySuspended()) {
                    var owner5: Entity;
                    owner5 = this.owner;
                    if (Std.is(this.owner, en.Mob)) {
                        var owner6: Entity;
                        owner6 = this.owner;
                        var owner2: en.Mob;
                        owner2 = (cast this.owner : en.Mob);
                        if (owner2._infos == null) {
                            var mobById: haxe.ds.StringMap<Dynamic>;
                            mobById = Data.mob.byId;
                            var type2: String;
                            type2 = owner2.type;
                            owner2._infos = mobById.get(owner2.type);
                        }
                        var var1325: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                        var1325 = owner2._infos;
                        var1332 = owner2._infos.genTags & 1 << 2 != 0;
                    } else {
                        var1332 = false;
                    }
                } else {
                    var1332 = true;
                }
            } else {
                var1332 = false;
            }
            if (var1332) {
                return a;
            }
        }
        return null;
    }

    public override function prepare(d: Null<Int>): Bool {
        this.announced = false;
        return super.prepare(d);
    }

    public function prepareOnOwnerTarget(forceArea: Null<Bool> = false, data: Null<Int>): Bool {
        var var50: Bool;
        if ((cast this.owner : en.Mob) != null) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            var50 = !(owner2.life > 0 && !owner2.destroyed);
        } else {
            var50 = true;
        }
        if (var50 || (cast this.owner : en.Mob).aTarget == null) {
            return false;
        }
        this.onBeforePrepare();
        if (this.canCancelOtherSkills && (cast this.owner : en.Mob).hasSkillCharging()) {
            (cast this.owner : en.Mob).interruptSkills();
        }
        if (!this.allowSameSkillNearby) {
            for (e in this.owner._team.asMobs) {
                var var27: Bool;
                if (e != this.owner && e.type == (cast this.owner : en.Mob).type && e.life > 0) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    var var19: Float;
                    if (e == null) {
                        var19 = 99999.0;
                    } else {
                        var var76: Float;
                        var76 = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var var89: Float;
                        var89 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var19 = var76 * var76 + var89 * var89;
                    }
                    var27 = var19 <= 25.0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    for (a in (cast e.oldSkills : Array<OldSkill>)) {
                        if (a.id == this.id && !(0.0 < a.chargeF)) {
                            a.coolDownF = this.getSameSkillLockDuration(a.chargeMaxF, a.coolDownMaxF);
                        }
                    }
                }
            }
        }
        var owner4: en.Mob = (cast this.owner : en.Mob);
        if (owner4.delayedVolte != null) {
            owner4.onDelayedVolteCancel();
            owner4.delayedVolte = null;
        }
        this.chargeArea = this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget);
        if (this.chargeArea == null && cast(forceArea, Bool)) {
            this.chargeArea = this.areas[0];
        }
        if (ui.Console.ME.flags.exists("area")) {
            for (a1 in this.areas) {
                var var134: Bool;
                if (a1 != this.chargeArea) {
                    var aTarget2: Entity;
                    aTarget2 = (cast this.owner : en.Mob).aTarget;
                    if (aTarget2.life > 0 && !aTarget2.destroyed) {
                        if (aTarget2.useRectHitbox) {
                            if (a1.isCircle) {
                                var var137: Float;
                                if (a1.relativeTo == null) {
                                    var137 = a1.x;
                                } else {
                                    var a1RelativeTo: Entity;
                                    a1RelativeTo = a1.relativeTo;
                                    var137 = (a1RelativeTo.cx + a1RelativeTo.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                var var38: Bool;
                                if (var137 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - a1.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var168: Float;
                                    if (a1.relativeTo == null) {
                                        var168 = a1.x;
                                    } else {
                                        var a1RelativeTo2: Entity;
                                        a1RelativeTo2 = a1.relativeTo;
                                        var168 = (a1RelativeTo2.cx + a1RelativeTo2.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var38 = var168 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var38 = false;
                                }
                                var var39: Bool;
                                if (var38) {
                                    var var200: Float;
                                    if (a1.relativeTo == null) {
                                        var200 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo3: Entity;
                                            a1RelativeTo3 = a1.relativeTo;
                                            var200 = (a1RelativeTo3.cy + a1RelativeTo3.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo4: Entity;
                                            a1RelativeTo4 = a1.relativeTo;
                                            var200 = (a1RelativeTo4.cy + a1RelativeTo4.yr) * 24.0 - a1RelativeTo4.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var39 = var200 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var39 = false;
                                }
                                if (var39) {
                                    var var260: Float;
                                    if (a1.relativeTo == null) {
                                        var260 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo5: Entity;
                                            a1RelativeTo5 = a1.relativeTo;
                                            var260 = (a1RelativeTo5.cy + a1RelativeTo5.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo6: Entity;
                                            a1RelativeTo6 = a1.relativeTo;
                                            var260 = (a1RelativeTo6.cy + a1RelativeTo6.yr) * 24.0 - a1RelativeTo6.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = var260 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + a1.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var134 = false;
                                }
                            } else {
                                var var322: Float;
                                if (a1.relativeTo == null) {
                                    var322 = a1.x;
                                } else {
                                    var a1RelativeTo7: Entity;
                                    a1RelativeTo7 = a1.relativeTo;
                                    var322 = (a1RelativeTo7.cx + a1RelativeTo7.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                var var373: Bool;
                                if (var322 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - a1.widPx * 0.5) {
                                    var var348: Float;
                                    if (a1.relativeTo == null) {
                                        var348 = a1.x;
                                    } else {
                                        var a1RelativeTo8: Entity;
                                        a1RelativeTo8 = a1.relativeTo;
                                        var348 = (a1RelativeTo8.cx + a1RelativeTo8.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var373 = var348 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + a1.widPx * 0.5;
                                } else {
                                    var373 = false;
                                }
                                var var428: Bool;
                                if (var373) {
                                    var var375: Float;
                                    if (a1.relativeTo == null) {
                                        var375 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo9: Entity;
                                            a1RelativeTo9 = a1.relativeTo;
                                            var375 = (a1RelativeTo9.cy + a1RelativeTo9.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo10: Entity;
                                            a1RelativeTo10 = a1.relativeTo;
                                            var375 = (a1RelativeTo10.cy + a1RelativeTo10.yr) * 24.0 - a1RelativeTo10.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var428 = var375 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - a1.heiPx * 0.5;
                                } else {
                                    var428 = false;
                                }
                                if (var428) {
                                    var var430: Float;
                                    if (a1.relativeTo == null) {
                                        var430 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo11: Entity;
                                            a1RelativeTo11 = a1.relativeTo;
                                            var430 = (a1RelativeTo11.cy + a1RelativeTo11.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo12: Entity;
                                            a1RelativeTo12 = a1.relativeTo;
                                            var430 = (a1RelativeTo12.cy + a1RelativeTo12.yr) * 24.0 - a1RelativeTo12.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = var430 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + a1.heiPx * 0.5;
                                } else {
                                    var134 = false;
                                }
                            }
                        } else {
                            if (a1.isCircle) {
                                var var488: Float;
                                if (a1.relativeTo == null) {
                                    var488 = a1.x;
                                } else {
                                    var a1RelativeTo13: Entity;
                                    a1RelativeTo13 = a1.relativeTo;
                                    var488 = (a1RelativeTo13.cx + a1RelativeTo13.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                var var504: Float;
                                if (a1.relativeTo == null) {
                                    var504 = a1.y;
                                } else {
                                    if (a1.relativeTo.affects[0].length > 0) {
                                        var a1RelativeTo14: Entity;
                                        a1RelativeTo14 = a1.relativeTo;
                                        var504 = (a1RelativeTo14.cy + a1RelativeTo14.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                    } else {
                                        var a1RelativeTo15: Entity;
                                        a1RelativeTo15 = a1.relativeTo;
                                        var504 = (a1RelativeTo15.cy + a1RelativeTo15.yr) * 24.0 - a1RelativeTo15.hei * 0.5 + a1.y;
                                    }
                                }
                                var var546: Float;
                                var546 = (aTarget2.cx + aTarget2.xr) * 24.0;
                                var var556: Float;
                                var556 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                                var134 = (var488 - var546) * (var488 - var546) + (var504 - var556) * (var504 - var556) <= (a1.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (a1.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                            } else {
                                var var585: Float;
                                if (a1.relativeTo == null) {
                                    var585 = a1.x;
                                } else {
                                    var a1RelativeTo16: Entity;
                                    a1RelativeTo16 = a1.relativeTo;
                                    var585 = (a1RelativeTo16.cx + a1RelativeTo16.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                }
                                var var643: Bool;
                                if ((aTarget2.cx + aTarget2.xr) * 24.0 >= var585 - a1.widPx * 0.5 - aTarget2.radius * 0.75) {
                                    var var615: Float;
                                    if (a1.relativeTo == null) {
                                        var615 = a1.x;
                                    } else {
                                        var a1RelativeTo17: Entity;
                                        a1RelativeTo17 = a1.relativeTo;
                                        var615 = (a1RelativeTo17.cx + a1RelativeTo17.xr) * 24.0 + a1.x * a1.relativeTo.dir;
                                    }
                                    var643 = (aTarget2.cx + aTarget2.xr) * 24.0 < var615 + a1.widPx * 0.5 + aTarget2.radius * 0.75;
                                } else {
                                    var643 = false;
                                }
                                var var701: Bool;
                                if (var643) {
                                    var var646: Float;
                                    if (a1.relativeTo == null) {
                                        var646 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo18: Entity;
                                            a1RelativeTo18 = a1.relativeTo;
                                            var646 = (a1RelativeTo18.cy + a1RelativeTo18.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo19: Entity;
                                            a1RelativeTo19 = a1.relativeTo;
                                            var646 = (a1RelativeTo19.cy + a1RelativeTo19.yr) * 24.0 - a1RelativeTo19.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var701 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= var646 - a1.heiPx * 0.5 - aTarget2.radius * 0.75;
                                } else {
                                    var701 = false;
                                }
                                if (var701) {
                                    var var704: Float;
                                    if (a1.relativeTo == null) {
                                        var704 = a1.y;
                                    } else {
                                        if (a1.relativeTo.affects[0].length > 0) {
                                            var a1RelativeTo20: Entity;
                                            a1RelativeTo20 = a1.relativeTo;
                                            var704 = (a1RelativeTo20.cy + a1RelativeTo20.yr) * 24.0 - a1.relativeTo.hei * 0.5 + a1.y;
                                        } else {
                                            var a1RelativeTo21: Entity;
                                            a1RelativeTo21 = a1.relativeTo;
                                            var704 = (a1RelativeTo21.cy + a1RelativeTo21.yr) * 24.0 - a1RelativeTo21.hei * 0.5 + a1.y;
                                        }
                                    }
                                    var134 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < var704 + a1.heiPx * 0.5 + aTarget2.radius * 0.75;
                                } else {
                                    var134 = false;
                                }
                            }
                        }
                    } else {
                        var134 = false;
                    }
                } else {
                    var134 = true;
                }
                var var43: pr.Game;
                var43 = pr.Game.ME;
                var curLevel2: pr.Level;
                curLevel2 = var43.curLevel;
                var curLevelFx: Fx;
                curLevelFx = var43.curLevel.fx;
                var var45: Null<Int> = (var134 ? 65280 : 16711680);
                curLevelFx.debugArea(a1, var45);
            }
        }
        if (this.chargeMaxF <= 0.0) {
            if (data != null) {
                this.data = data;
            }
        } else {
            return this.prepare(data);
        }
        this.execute(null);
        return true;
    }

    public override function resetCharge(): Void {
        super.resetCharge();
        this.chargeArea = null;
    }

    public function executeOnArea(a: tool.Area): Void {
        if (!this.attackAnimDone) {
            this.attackAnimDone = true;
            this.dynOnAttackAnim();
        }
        this.resetCharge();
        if (ui.Console.ME.flags.exists("area") && pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            pr.Game.ME.curLevel.fx.debugArea(a, 16742656);
        }
        var owner2: en.Mob = (cast this.owner : en.Mob);
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var53: tool.Team = owner2._team;
            e = var53.opponentsIterator.reset(var53);
        }
        var e1: Entity;
        while (e.hasNext()) {
            e1 = e.next();
            var var61: Bool;
            if (e1 != this.owner && e1.life > 0 && a != null) {
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a.isCircle) {
                            var var25: Float;
                            if (a.relativeTo == null) {
                                var25 = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                var cx2: Int;
                                cx2 = aRelativeTo.cx;
                                var cx3: Float;
                                cx3 = aRelativeTo.cx;
                                var xr2: Float;
                                xr2 = aRelativeTo.xr;
                                var var69: Float;
                                var69 = (cx3 + aRelativeTo.xr) * 24.0;
                                var aRelativeTo2: Entity;
                                aRelativeTo2 = a.relativeTo;
                                var25 = var69 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e1.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e1.cx;
                            var e1Xr: Float;
                            e1Xr = e1.xr;
                            var var79: Float;
                            var79 = (e1Cx2 + e1.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e1.radius;
                            var var81: Float;
                            var81 = var79 - e1.radius;
                            var aWidPx: Float;
                            aWidPx = a.widPx;
                            var var29: Bool;
                            if (var25 >= var81 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var92: Float;
                                if (a.relativeTo == null) {
                                    var92 = a.x;
                                } else {
                                    var aRelativeTo3: Entity;
                                    aRelativeTo3 = a.relativeTo;
                                    var cx4: Int;
                                    cx4 = aRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = aRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = aRelativeTo3.xr;
                                    var var99: Float;
                                    var99 = (cx5 + aRelativeTo3.xr) * 24.0;
                                    var aRelativeTo4: Entity;
                                    aRelativeTo4 = a.relativeTo;
                                    var92 = var99 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e1.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var var110: Float;
                                var110 = (e1Cx4 + e1.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e1.radius;
                                var var112: Float;
                                var112 = var110 + e1.radius;
                                var aWidPx2: Float;
                                aWidPx2 = a.widPx;
                                var29 = var92 < var112 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            var var34: Bool;
                            if (var29) {
                                var var123: Float;
                                if (a.relativeTo == null) {
                                    var123 = a.y;
                                } else {
                                    var aRelativeTo5: Entity;
                                    aRelativeTo5 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        var cy2: Int;
                                        cy2 = aRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = aRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = aRelativeTo6.yr;
                                        var var136: Float;
                                        var136 = (cy3 + aRelativeTo6.yr) * 24.0;
                                        var aRelativeTo7: Entity;
                                        aRelativeTo7 = a.relativeTo;
                                        var123 = var136 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo8: Entity;
                                        aRelativeTo8 = a.relativeTo;
                                        var cy4: Int;
                                        cy4 = aRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = aRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = aRelativeTo8.yr;
                                        var var149: Float;
                                        var149 = (cy5 + aRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = aRelativeTo8.hei;
                                        var123 = var149 - aRelativeTo8.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var160: Float;
                                var160 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var164: Float;
                                var164 = var160 - e1.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e1.hei;
                                var var168: Float;
                                var168 = var164 - e1.hei * 0.5;
                                var aWidPx3: Float;
                                aWidPx3 = a.widPx;
                                var34 = var123 >= var168 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                            if (var34) {
                                var var180: Float;
                                if (a.relativeTo == null) {
                                    var180 = a.y;
                                } else {
                                    var aRelativeTo9: Entity;
                                    aRelativeTo9 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        var cy6: Int;
                                        cy6 = aRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = aRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = aRelativeTo10.yr;
                                        var var196: Float;
                                        var196 = (cy7 + aRelativeTo10.yr) * 24.0;
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        var180 = var196 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        var cy8: Int;
                                        cy8 = aRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = aRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = aRelativeTo12.yr;
                                        var var209: Float;
                                        var209 = (cy9 + aRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = aRelativeTo12.hei;
                                        var180 = var209 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e1.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var var220: Float;
                                var220 = (e1Cy4 + e1.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e1.hei;
                                var var224: Float;
                                var224 = var220 - e1.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e1.hei;
                                var var228: Float;
                                var228 = var224 + e1.hei * 0.5;
                                var aWidPx4: Float;
                                aWidPx4 = a.widPx;
                                var61 = var180 < var228 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var61 = false;
                            }
                        } else {
                            var var242: Float;
                            if (a.relativeTo == null) {
                                var242 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                var cx6: Int;
                                cx6 = aRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = aRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = aRelativeTo13.xr;
                                var var249: Float;
                                var249 = (cx7 + aRelativeTo13.xr) * 24.0;
                                var aRelativeTo14: Entity;
                                aRelativeTo14 = a.relativeTo;
                                var242 = var249 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var260: Float;
                            var260 = (e1Cx6 + e1.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e1.radius;
                            var var262: Float;
                            var262 = var260 - e1.radius;
                            var aWidPx5: Float;
                            aWidPx5 = a.widPx;
                            var var293: Bool;
                            if (var242 >= var262 - a.widPx * 0.5) {
                                var var268: Float;
                                if (a.relativeTo == null) {
                                    var268 = a.x;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    var cx8: Int;
                                    cx8 = aRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = aRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = aRelativeTo15.xr;
                                    var var275: Float;
                                    var275 = (cx9 + aRelativeTo15.xr) * 24.0;
                                    var aRelativeTo16: Entity;
                                    aRelativeTo16 = a.relativeTo;
                                    var268 = var275 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e1.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e1.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e1.xr;
                                var var286: Float;
                                var286 = (e1Cx8 + e1.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e1.radius;
                                var var288: Float;
                                var288 = var286 + e1.radius;
                                var aWidPx6: Float;
                                aWidPx6 = a.widPx;
                                var293 = var268 < var288 + a.widPx * 0.5;
                            } else {
                                var293 = false;
                            }
                            var var348: Bool;
                            if (var293) {
                                var var295: Float;
                                if (a.relativeTo == null) {
                                    var295 = a.y;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        var cy10: Int;
                                        cy10 = aRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = aRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = aRelativeTo18.yr;
                                        var var311: Float;
                                        var311 = (cy11 + aRelativeTo18.yr) * 24.0;
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        var295 = var311 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        var cy12: Int;
                                        cy12 = aRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = aRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = aRelativeTo20.yr;
                                        var var324: Float;
                                        var324 = (cy13 + aRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = aRelativeTo20.hei;
                                        var295 = var324 - aRelativeTo20.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e1.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e1.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e1.yr;
                                var var335: Float;
                                var335 = (e1Cy6 + e1.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e1.hei;
                                var var339: Float;
                                var339 = var335 - e1.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e1.hei;
                                var var343: Float;
                                var343 = var339 - e1.hei * 0.5;
                                var aHeiPx: Float;
                                aHeiPx = a.heiPx;
                                var348 = var295 >= var343 - a.heiPx * 0.5;
                            } else {
                                var348 = false;
                            }
                            if (var348) {
                                var var350: Float;
                                if (a.relativeTo == null) {
                                    var350 = a.y;
                                } else {
                                    var aRelativeTo21: Entity;
                                    aRelativeTo21 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo22: Entity;
                                        aRelativeTo22 = a.relativeTo;
                                        var cy14: Int;
                                        cy14 = aRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = aRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = aRelativeTo22.yr;
                                        var var366: Float;
                                        var366 = (cy15 + aRelativeTo22.yr) * 24.0;
                                        var aRelativeTo23: Entity;
                                        aRelativeTo23 = a.relativeTo;
                                        var350 = var366 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo24: Entity;
                                        aRelativeTo24 = a.relativeTo;
                                        var cy16: Int;
                                        cy16 = aRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = aRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = aRelativeTo24.yr;
                                        var var379: Float;
                                        var379 = (cy17 + aRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = aRelativeTo24.hei;
                                        var350 = var379 - aRelativeTo24.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e1.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e1.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e1.yr;
                                var var390: Float;
                                var390 = (e1Cy8 + e1.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e1.hei;
                                var var394: Float;
                                var394 = var390 - e1.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e1.hei;
                                var var398: Float;
                                var398 = var394 + e1.hei * 0.5;
                                var aHeiPx2: Float;
                                aHeiPx2 = a.heiPx;
                                var61 = var350 < var398 + a.heiPx * 0.5;
                            } else {
                                var61 = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var var24: Float;
                            if (a.relativeTo == null) {
                                var24 = a.x;
                            } else {
                                var aRelativeTo25: Entity;
                                aRelativeTo25 = a.relativeTo;
                                var cx10: Int;
                                cx10 = aRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = aRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = aRelativeTo25.xr;
                                var var412: Float;
                                var412 = cx11 + aRelativeTo25.xr;
                                var aRelativeTo26: Entity;
                                aRelativeTo26 = a.relativeTo;
                                var24 = var412 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var423: Float;
                            if (a.relativeTo == null) {
                                var423 = a.y;
                            } else {
                                var aRelativeTo27: Entity;
                                aRelativeTo27 = a.relativeTo;
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo28: Entity;
                                    aRelativeTo28 = a.relativeTo;
                                    var cy18: Int;
                                    cy18 = aRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = aRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = aRelativeTo28.yr;
                                    var var437: Float;
                                    var437 = cy19 + aRelativeTo28.yr;
                                    var aRelativeTo29: Entity;
                                    aRelativeTo29 = a.relativeTo;
                                    var423 = var437 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo30: Entity;
                                    aRelativeTo30 = a.relativeTo;
                                    var cy20: Int;
                                    cy20 = aRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = aRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = aRelativeTo30.yr;
                                    var var451: Float;
                                    var451 = cy21 + aRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = aRelativeTo30.hei;
                                    var423 = var451 * 24.0 - aRelativeTo30.hei * 0.5 + a.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e1.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e1.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e1.xr;
                            var var465: Float;
                            var465 = (e1Cx10 + e1.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e1.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e1.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e1.yr;
                            var var471: Float;
                            var471 = (e1Cy10 + e1.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e1.hei;
                            var var475: Float;
                            var475 = var471 - e1.hei * 0.5;
                            var aWidPx7: Float;
                            aWidPx7 = a.widPx;
                            var var488: Float;
                            var488 = a.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e1.radius;
                            var var490: Float;
                            var490 = var488 + e1.radius;
                            var aWidPx8: Float;
                            aWidPx8 = a.widPx;
                            var var492: Float;
                            var492 = a.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e1.radius;
                            var61 = (var24 - var465) * (var24 - var465) + (var423 - var475) * (var423 - var475) <= var490 * (var492 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var503: Float;
                            if (a.relativeTo == null) {
                                var503 = a.x;
                            } else {
                                var aRelativeTo31: Entity;
                                aRelativeTo31 = a.relativeTo;
                                var cx12: Int;
                                cx12 = aRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = aRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = aRelativeTo31.xr;
                                var var508: Float;
                                var508 = cx13 + aRelativeTo31.xr;
                                var aRelativeTo32: Entity;
                                aRelativeTo32 = a.relativeTo;
                                var503 = var508 * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e1.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e1.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e1.xr;
                            var var522: Float;
                            var522 = (e1Cx12 + e1.xr) * 24.0;
                            var aWidPx9: Float;
                            aWidPx9 = a.widPx;
                            var var526: Float;
                            var526 = var503 - a.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e1.radius;
                            var var561: Bool;
                            if (var522 >= var526 - e1.radius * 0.75) {
                                var var533: Float;
                                if (a.relativeTo == null) {
                                    var533 = a.x;
                                } else {
                                    var aRelativeTo33: Entity;
                                    aRelativeTo33 = a.relativeTo;
                                    var cx14: Int;
                                    cx14 = aRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = aRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = aRelativeTo33.xr;
                                    var var538: Float;
                                    var538 = cx15 + aRelativeTo33.xr;
                                    var aRelativeTo34: Entity;
                                    aRelativeTo34 = a.relativeTo;
                                    var533 = var538 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e1.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e1.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e1.xr;
                                var var550: Float;
                                var550 = e1Cx14 + e1.xr;
                                var aWidPx10: Float;
                                aWidPx10 = a.widPx;
                                var var556: Float;
                                var556 = var533 + a.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e1.radius;
                                var561 = var550 * 24.0 < var556 + e1.radius * 0.75;
                            } else {
                                var561 = false;
                            }
                            var var619: Bool;
                            if (var561) {
                                var var564: Float;
                                if (a.relativeTo == null) {
                                    var564 = a.y;
                                } else {
                                    var aRelativeTo35: Entity;
                                    aRelativeTo35 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo36: Entity;
                                        aRelativeTo36 = a.relativeTo;
                                        var cy22: Int;
                                        cy22 = aRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = aRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = aRelativeTo36.yr;
                                        var var578: Float;
                                        var578 = cy23 + aRelativeTo36.yr;
                                        var aRelativeTo37: Entity;
                                        aRelativeTo37 = a.relativeTo;
                                        var564 = var578 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo38: Entity;
                                        aRelativeTo38 = a.relativeTo;
                                        var cy24: Int;
                                        cy24 = aRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = aRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = aRelativeTo38.yr;
                                        var var592: Float;
                                        var592 = cy25 + aRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = aRelativeTo38.hei;
                                        var564 = var592 * 24.0 - aRelativeTo38.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e1.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e1.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e1.yr;
                                var var606: Float;
                                var606 = (e1Cy12 + e1.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e1.hei;
                                var var610: Float;
                                var610 = var606 - e1.hei * 0.5;
                                var aHeiPx3: Float;
                                aHeiPx3 = a.heiPx;
                                var var614: Float;
                                var614 = var564 - a.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e1.radius;
                                var619 = var610 >= var614 - e1.radius * 0.75;
                            } else {
                                var619 = false;
                            }
                            if (var619) {
                                var var622: Float;
                                if (a.relativeTo == null) {
                                    var622 = a.y;
                                } else {
                                    var aRelativeTo39: Entity;
                                    aRelativeTo39 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo40: Entity;
                                        aRelativeTo40 = a.relativeTo;
                                        var cy26: Int;
                                        cy26 = aRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = aRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = aRelativeTo40.yr;
                                        var var636: Float;
                                        var636 = cy27 + aRelativeTo40.yr;
                                        var aRelativeTo41: Entity;
                                        aRelativeTo41 = a.relativeTo;
                                        var622 = var636 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo42: Entity;
                                        aRelativeTo42 = a.relativeTo;
                                        var cy28: Int;
                                        cy28 = aRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = aRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = aRelativeTo42.yr;
                                        var var650: Float;
                                        var650 = cy29 + aRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = aRelativeTo42.hei;
                                        var622 = var650 * 24.0 - aRelativeTo42.hei * 0.5 + a.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e1.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e1.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e1.yr;
                                var var664: Float;
                                var664 = (e1Cy14 + e1.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e1.hei;
                                var var668: Float;
                                var668 = var664 - e1.hei * 0.5;
                                var aHeiPx4: Float;
                                aHeiPx4 = a.heiPx;
                                var var672: Float;
                                var672 = var622 + a.heiPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e1.radius;
                                var61 = var668 < var672 + e1.radius * 0.75;
                            } else {
                                var61 = false;
                            }
                        }
                    }
                } else {
                    var61 = false;
                }
            } else {
                var61 = false;
            }
            if (var61) {
                this.onTouchEntity(e1);
            }
        }
        var var38: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var var689: Bool;
        if (null != null) {
            var689 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var689 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var38 != null) {
                    var689 = infosFlagsProps.gameplayFlags & 1 << cast(var38, Int) != 0;
                } else {
                    if (null != null) {
                        var689 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var689 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var689) {
            for (entity in (cast (cast this.owner : en.Mob)._level.listCurrentQuadElements : Array<Entity>)) {
                var var730: Bool;
                if (entity != this.owner && entity.life > 0 && a != null) {
                    if (entity.life > 0 && !entity.destroyed) {
                        if (entity.useRectHitbox) {
                            if (a.isCircle) {
                                var var734: Float;
                                if (a.relativeTo == null) {
                                    var734 = a.x;
                                } else {
                                    var aRelativeTo43: Entity;
                                    aRelativeTo43 = a.relativeTo;
                                    var cx16: Int;
                                    cx16 = aRelativeTo43.cx;
                                    var cx17: Float;
                                    cx17 = aRelativeTo43.cx;
                                    var xr9: Float;
                                    xr9 = aRelativeTo43.xr;
                                    var var741: Float;
                                    var741 = (cx17 + aRelativeTo43.xr) * 24.0;
                                    var aRelativeTo44: Entity;
                                    aRelativeTo44 = a.relativeTo;
                                    var734 = var741 + a.x * a.relativeTo.dir;
                                }
                                var entityCx: Int;
                                entityCx = entity.cx;
                                var entityCx2: Float;
                                entityCx2 = entity.cx;
                                var entityXr: Float;
                                entityXr = entity.xr;
                                var var752: Float;
                                var752 = (entityCx2 + entity.xr) * 24.0;
                                var entityRadius: Float;
                                entityRadius = entity.radius;
                                var var754: Float;
                                var754 = var752 - entity.radius;
                                var aWidPx11: Float;
                                aWidPx11 = a.widPx;
                                var var797: Bool;
                                if (var734 >= var754 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var766: Float;
                                    if (a.relativeTo == null) {
                                        var766 = a.x;
                                    } else {
                                        var aRelativeTo45: Entity;
                                        aRelativeTo45 = a.relativeTo;
                                        var cx18: Int;
                                        cx18 = aRelativeTo45.cx;
                                        var cx19: Float;
                                        cx19 = aRelativeTo45.cx;
                                        var xr10: Float;
                                        xr10 = aRelativeTo45.xr;
                                        var var773: Float;
                                        var773 = (cx19 + aRelativeTo45.xr) * 24.0;
                                        var aRelativeTo46: Entity;
                                        aRelativeTo46 = a.relativeTo;
                                        var766 = var773 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx3: Int;
                                    entityCx3 = entity.cx;
                                    var entityCx4: Float;
                                    entityCx4 = entity.cx;
                                    var entityXr2: Float;
                                    entityXr2 = entity.xr;
                                    var var784: Float;
                                    var784 = (entityCx4 + entity.xr) * 24.0;
                                    var entityRadius2: Float;
                                    entityRadius2 = entity.radius;
                                    var var786: Float;
                                    var786 = var784 + entity.radius;
                                    var aWidPx12: Float;
                                    aWidPx12 = a.widPx;
                                    var797 = var766 < var786 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var797 = false;
                                }
                                var var857: Bool;
                                if (var797) {
                                    var var799: Float;
                                    if (a.relativeTo == null) {
                                        var799 = a.y;
                                    } else {
                                        var aRelativeTo47: Entity;
                                        aRelativeTo47 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo48: Entity;
                                            aRelativeTo48 = a.relativeTo;
                                            var cy30: Int;
                                            cy30 = aRelativeTo48.cy;
                                            var cy31: Float;
                                            cy31 = aRelativeTo48.cy;
                                            var yr16: Float;
                                            yr16 = aRelativeTo48.yr;
                                            var var814: Float;
                                            var814 = (cy31 + aRelativeTo48.yr) * 24.0;
                                            var aRelativeTo49: Entity;
                                            aRelativeTo49 = a.relativeTo;
                                            var799 = var814 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo50: Entity;
                                            aRelativeTo50 = a.relativeTo;
                                            var cy32: Int;
                                            cy32 = aRelativeTo50.cy;
                                            var cy33: Float;
                                            cy33 = aRelativeTo50.cy;
                                            var yr17: Float;
                                            yr17 = aRelativeTo50.yr;
                                            var var827: Float;
                                            var827 = (cy33 + aRelativeTo50.yr) * 24.0;
                                            var hei9: Float;
                                            hei9 = aRelativeTo50.hei;
                                            var799 = var827 - aRelativeTo50.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy: Int;
                                    entityCy = entity.cy;
                                    var entityCy2: Float;
                                    entityCy2 = entity.cy;
                                    var entityYr: Float;
                                    entityYr = entity.yr;
                                    var var838: Float;
                                    var838 = (entityCy2 + entity.yr) * 24.0;
                                    var entityHei: Float;
                                    entityHei = entity.hei;
                                    var var842: Float;
                                    var842 = var838 - entity.hei * 0.5;
                                    var entityHei2: Float;
                                    entityHei2 = entity.hei;
                                    var var846: Float;
                                    var846 = var842 - entity.hei * 0.5;
                                    var aWidPx13: Float;
                                    aWidPx13 = a.widPx;
                                    var857 = var799 >= var846 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var857 = false;
                                }
                                if (var857) {
                                    var var859: Float;
                                    if (a.relativeTo == null) {
                                        var859 = a.y;
                                    } else {
                                        var aRelativeTo51: Entity;
                                        aRelativeTo51 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo52: Entity;
                                            aRelativeTo52 = a.relativeTo;
                                            var cy34: Int;
                                            cy34 = aRelativeTo52.cy;
                                            var cy35: Float;
                                            cy35 = aRelativeTo52.cy;
                                            var yr18: Float;
                                            yr18 = aRelativeTo52.yr;
                                            var var875: Float;
                                            var875 = (cy35 + aRelativeTo52.yr) * 24.0;
                                            var aRelativeTo53: Entity;
                                            aRelativeTo53 = a.relativeTo;
                                            var859 = var875 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo54: Entity;
                                            aRelativeTo54 = a.relativeTo;
                                            var cy36: Int;
                                            cy36 = aRelativeTo54.cy;
                                            var cy37: Float;
                                            cy37 = aRelativeTo54.cy;
                                            var yr19: Float;
                                            yr19 = aRelativeTo54.yr;
                                            var var888: Float;
                                            var888 = (cy37 + aRelativeTo54.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = aRelativeTo54.hei;
                                            var859 = var888 - aRelativeTo54.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy3: Int;
                                    entityCy3 = entity.cy;
                                    var entityCy4: Float;
                                    entityCy4 = entity.cy;
                                    var entityYr2: Float;
                                    entityYr2 = entity.yr;
                                    var var899: Float;
                                    var899 = (entityCy4 + entity.yr) * 24.0;
                                    var entityHei3: Float;
                                    entityHei3 = entity.hei;
                                    var var903: Float;
                                    var903 = var899 - entity.hei * 0.5;
                                    var entityHei4: Float;
                                    entityHei4 = entity.hei;
                                    var var907: Float;
                                    var907 = var903 + entity.hei * 0.5;
                                    var aWidPx14: Float;
                                    aWidPx14 = a.widPx;
                                    var730 = var859 < var907 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var730 = false;
                                }
                            } else {
                                var var921: Float;
                                if (a.relativeTo == null) {
                                    var921 = a.x;
                                } else {
                                    var aRelativeTo55: Entity;
                                    aRelativeTo55 = a.relativeTo;
                                    var cx20: Int;
                                    cx20 = aRelativeTo55.cx;
                                    var cx21: Float;
                                    cx21 = aRelativeTo55.cx;
                                    var xr11: Float;
                                    xr11 = aRelativeTo55.xr;
                                    var var928: Float;
                                    var928 = (cx21 + aRelativeTo55.xr) * 24.0;
                                    var aRelativeTo56: Entity;
                                    aRelativeTo56 = a.relativeTo;
                                    var921 = var928 + a.x * a.relativeTo.dir;
                                }
                                var entityCx5: Int;
                                entityCx5 = entity.cx;
                                var entityCx6: Float;
                                entityCx6 = entity.cx;
                                var entityXr3: Float;
                                entityXr3 = entity.xr;
                                var var939: Float;
                                var939 = (entityCx6 + entity.xr) * 24.0;
                                var entityRadius3: Float;
                                entityRadius3 = entity.radius;
                                var var941: Float;
                                var941 = var939 - entity.radius;
                                var aWidPx15: Float;
                                aWidPx15 = a.widPx;
                                var var972: Bool;
                                if (var921 >= var941 - a.widPx * 0.5) {
                                    var var947: Float;
                                    if (a.relativeTo == null) {
                                        var947 = a.x;
                                    } else {
                                        var aRelativeTo57: Entity;
                                        aRelativeTo57 = a.relativeTo;
                                        var cx22: Int;
                                        cx22 = aRelativeTo57.cx;
                                        var cx23: Float;
                                        cx23 = aRelativeTo57.cx;
                                        var xr12: Float;
                                        xr12 = aRelativeTo57.xr;
                                        var var954: Float;
                                        var954 = (cx23 + aRelativeTo57.xr) * 24.0;
                                        var aRelativeTo58: Entity;
                                        aRelativeTo58 = a.relativeTo;
                                        var947 = var954 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx7: Int;
                                    entityCx7 = entity.cx;
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var entityXr4: Float;
                                    entityXr4 = entity.xr;
                                    var var965: Float;
                                    var965 = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius4: Float;
                                    entityRadius4 = entity.radius;
                                    var var967: Float;
                                    var967 = var965 + entity.radius;
                                    var aWidPx16: Float;
                                    aWidPx16 = a.widPx;
                                    var972 = var947 < var967 + a.widPx * 0.5;
                                } else {
                                    var972 = false;
                                }
                                var var1027: Bool;
                                if (var972) {
                                    var var974: Float;
                                    if (a.relativeTo == null) {
                                        var974 = a.y;
                                    } else {
                                        var aRelativeTo59: Entity;
                                        aRelativeTo59 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo60: Entity;
                                            aRelativeTo60 = a.relativeTo;
                                            var cy38: Int;
                                            cy38 = aRelativeTo60.cy;
                                            var cy39: Float;
                                            cy39 = aRelativeTo60.cy;
                                            var yr20: Float;
                                            yr20 = aRelativeTo60.yr;
                                            var var990: Float;
                                            var990 = (cy39 + aRelativeTo60.yr) * 24.0;
                                            var aRelativeTo61: Entity;
                                            aRelativeTo61 = a.relativeTo;
                                            var974 = var990 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo62: Entity;
                                            aRelativeTo62 = a.relativeTo;
                                            var cy40: Int;
                                            cy40 = aRelativeTo62.cy;
                                            var cy41: Float;
                                            cy41 = aRelativeTo62.cy;
                                            var yr21: Float;
                                            yr21 = aRelativeTo62.yr;
                                            var var1003: Float;
                                            var1003 = (cy41 + aRelativeTo62.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = aRelativeTo62.hei;
                                            var974 = var1003 - aRelativeTo62.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy5: Int;
                                    entityCy5 = entity.cy;
                                    var entityCy6: Float;
                                    entityCy6 = entity.cy;
                                    var entityYr3: Float;
                                    entityYr3 = entity.yr;
                                    var var1014: Float;
                                    var1014 = (entityCy6 + entity.yr) * 24.0;
                                    var entityHei5: Float;
                                    entityHei5 = entity.hei;
                                    var var1018: Float;
                                    var1018 = var1014 - entity.hei * 0.5;
                                    var entityHei6: Float;
                                    entityHei6 = entity.hei;
                                    var var1022: Float;
                                    var1022 = var1018 - entity.hei * 0.5;
                                    var aHeiPx5: Float;
                                    aHeiPx5 = a.heiPx;
                                    var1027 = var974 >= var1022 - a.heiPx * 0.5;
                                } else {
                                    var1027 = false;
                                }
                                if (var1027) {
                                    var var1029: Float;
                                    if (a.relativeTo == null) {
                                        var1029 = a.y;
                                    } else {
                                        var aRelativeTo63: Entity;
                                        aRelativeTo63 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo64: Entity;
                                            aRelativeTo64 = a.relativeTo;
                                            var cy42: Int;
                                            cy42 = aRelativeTo64.cy;
                                            var cy43: Float;
                                            cy43 = aRelativeTo64.cy;
                                            var yr22: Float;
                                            yr22 = aRelativeTo64.yr;
                                            var var1045: Float;
                                            var1045 = (cy43 + aRelativeTo64.yr) * 24.0;
                                            var aRelativeTo65: Entity;
                                            aRelativeTo65 = a.relativeTo;
                                            var1029 = var1045 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo66: Entity;
                                            aRelativeTo66 = a.relativeTo;
                                            var cy44: Int;
                                            cy44 = aRelativeTo66.cy;
                                            var cy45: Float;
                                            cy45 = aRelativeTo66.cy;
                                            var yr23: Float;
                                            yr23 = aRelativeTo66.yr;
                                            var var1058: Float;
                                            var1058 = (cy45 + aRelativeTo66.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = aRelativeTo66.hei;
                                            var1029 = var1058 - aRelativeTo66.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy7: Int;
                                    entityCy7 = entity.cy;
                                    var entityCy8: Float;
                                    entityCy8 = entity.cy;
                                    var entityYr4: Float;
                                    entityYr4 = entity.yr;
                                    var var1069: Float;
                                    var1069 = (entityCy8 + entity.yr) * 24.0;
                                    var entityHei7: Float;
                                    entityHei7 = entity.hei;
                                    var var1073: Float;
                                    var1073 = var1069 - entity.hei * 0.5;
                                    var entityHei8: Float;
                                    entityHei8 = entity.hei;
                                    var var1077: Float;
                                    var1077 = var1073 + entity.hei * 0.5;
                                    var aHeiPx6: Float;
                                    aHeiPx6 = a.heiPx;
                                    var730 = var1029 < var1077 + a.heiPx * 0.5;
                                } else {
                                    var730 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                var var1087: Float;
                                if (a.relativeTo == null) {
                                    var1087 = a.x;
                                } else {
                                    var aRelativeTo67: Entity;
                                    aRelativeTo67 = a.relativeTo;
                                    var cx24: Int;
                                    cx24 = aRelativeTo67.cx;
                                    var cx25: Float;
                                    cx25 = aRelativeTo67.cx;
                                    var xr13: Float;
                                    xr13 = aRelativeTo67.xr;
                                    var var1092: Float;
                                    var1092 = cx25 + aRelativeTo67.xr;
                                    var aRelativeTo68: Entity;
                                    aRelativeTo68 = a.relativeTo;
                                    var1087 = var1092 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var var1103: Float;
                                if (a.relativeTo == null) {
                                    var1103 = a.y;
                                } else {
                                    var aRelativeTo69: Entity;
                                    aRelativeTo69 = a.relativeTo;
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo70: Entity;
                                        aRelativeTo70 = a.relativeTo;
                                        var cy46: Int;
                                        cy46 = aRelativeTo70.cy;
                                        var cy47: Float;
                                        cy47 = aRelativeTo70.cy;
                                        var yr24: Float;
                                        yr24 = aRelativeTo70.yr;
                                        var var1117: Float;
                                        var1117 = cy47 + aRelativeTo70.yr;
                                        var aRelativeTo71: Entity;
                                        aRelativeTo71 = a.relativeTo;
                                        var1103 = var1117 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo72: Entity;
                                        aRelativeTo72 = a.relativeTo;
                                        var cy48: Int;
                                        cy48 = aRelativeTo72.cy;
                                        var cy49: Float;
                                        cy49 = aRelativeTo72.cy;
                                        var yr25: Float;
                                        yr25 = aRelativeTo72.yr;
                                        var var1131: Float;
                                        var1131 = cy49 + aRelativeTo72.yr;
                                        var hei13: Float;
                                        hei13 = aRelativeTo72.hei;
                                        var1103 = var1131 * 24.0 - aRelativeTo72.hei * 0.5 + a.y;
                                    }
                                }
                                var entityCx9: Int;
                                entityCx9 = entity.cx;
                                var entityCx10: Float;
                                entityCx10 = entity.cx;
                                var entityXr5: Float;
                                entityXr5 = entity.xr;
                                var var1145: Float;
                                var1145 = (entityCx10 + entity.xr) * 24.0;
                                var entityCy9: Int;
                                entityCy9 = entity.cy;
                                var entityCy10: Float;
                                entityCy10 = entity.cy;
                                var entityYr5: Float;
                                entityYr5 = entity.yr;
                                var var1151: Float;
                                var1151 = (entityCy10 + entity.yr) * 24.0;
                                var entityHei9: Float;
                                entityHei9 = entity.hei;
                                var var1155: Float;
                                var1155 = var1151 - entity.hei * 0.5;
                                var aWidPx17: Float;
                                aWidPx17 = a.widPx;
                                var var1169: Float;
                                var1169 = a.widPx / 24.0 * 24.0 * 0.5;
                                var entityRadius5: Float;
                                entityRadius5 = entity.radius;
                                var var1171: Float;
                                var1171 = var1169 + entity.radius;
                                var aWidPx18: Float;
                                aWidPx18 = a.widPx;
                                var var1174: Float;
                                var1174 = a.widPx / 24.0;
                                var entityRadius6: Float;
                                entityRadius6 = entity.radius;
                                var730 = (var1087 - var1145) * (var1087 - var1145) + (var1103 - var1155) * (var1103 - var1155) <= var1171 * (var1174 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var var1185: Float;
                                if (a.relativeTo == null) {
                                    var1185 = a.x;
                                } else {
                                    var aRelativeTo73: Entity;
                                    aRelativeTo73 = a.relativeTo;
                                    var cx26: Int;
                                    cx26 = aRelativeTo73.cx;
                                    var cx27: Float;
                                    cx27 = aRelativeTo73.cx;
                                    var xr14: Float;
                                    xr14 = aRelativeTo73.xr;
                                    var var1190: Float;
                                    var1190 = cx27 + aRelativeTo73.xr;
                                    var aRelativeTo74: Entity;
                                    aRelativeTo74 = a.relativeTo;
                                    var1185 = var1190 * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var entityCx11: Int;
                                entityCx11 = entity.cx;
                                var entityCx12: Float;
                                entityCx12 = entity.cx;
                                var entityXr6: Float;
                                entityXr6 = entity.xr;
                                var var1204: Float;
                                var1204 = (entityCx12 + entity.xr) * 24.0;
                                var aWidPx19: Float;
                                aWidPx19 = a.widPx;
                                var var1208: Float;
                                var1208 = var1185 - a.widPx * 0.5;
                                var entityRadius7: Float;
                                entityRadius7 = entity.radius;
                                var var1243: Bool;
                                if (var1204 >= var1208 - entity.radius * 0.75) {
                                    var var1215: Float;
                                    if (a.relativeTo == null) {
                                        var1215 = a.x;
                                    } else {
                                        var aRelativeTo75: Entity;
                                        aRelativeTo75 = a.relativeTo;
                                        var cx28: Int;
                                        cx28 = aRelativeTo75.cx;
                                        var cx29: Float;
                                        cx29 = aRelativeTo75.cx;
                                        var xr15: Float;
                                        xr15 = aRelativeTo75.xr;
                                        var var1220: Float;
                                        var1220 = cx29 + aRelativeTo75.xr;
                                        var aRelativeTo76: Entity;
                                        aRelativeTo76 = a.relativeTo;
                                        var1215 = var1220 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var entityCx13: Int;
                                    entityCx13 = entity.cx;
                                    var entityCx14: Float;
                                    entityCx14 = entity.cx;
                                    var entityXr7: Float;
                                    entityXr7 = entity.xr;
                                    var var1232: Float;
                                    var1232 = entityCx14 + entity.xr;
                                    var aWidPx20: Float;
                                    aWidPx20 = a.widPx;
                                    var var1238: Float;
                                    var1238 = var1215 + a.widPx * 0.5;
                                    var entityRadius8: Float;
                                    entityRadius8 = entity.radius;
                                    var1243 = var1232 * 24.0 < var1238 + entity.radius * 0.75;
                                } else {
                                    var1243 = false;
                                }
                                var var1301: Bool;
                                if (var1243) {
                                    var var1246: Float;
                                    if (a.relativeTo == null) {
                                        var1246 = a.y;
                                    } else {
                                        var aRelativeTo77: Entity;
                                        aRelativeTo77 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo78: Entity;
                                            aRelativeTo78 = a.relativeTo;
                                            var cy50: Int;
                                            cy50 = aRelativeTo78.cy;
                                            var cy51: Float;
                                            cy51 = aRelativeTo78.cy;
                                            var yr26: Float;
                                            yr26 = aRelativeTo78.yr;
                                            var var1260: Float;
                                            var1260 = cy51 + aRelativeTo78.yr;
                                            var aRelativeTo79: Entity;
                                            aRelativeTo79 = a.relativeTo;
                                            var1246 = var1260 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo80: Entity;
                                            aRelativeTo80 = a.relativeTo;
                                            var cy52: Int;
                                            cy52 = aRelativeTo80.cy;
                                            var cy53: Float;
                                            cy53 = aRelativeTo80.cy;
                                            var yr27: Float;
                                            yr27 = aRelativeTo80.yr;
                                            var var1274: Float;
                                            var1274 = cy53 + aRelativeTo80.yr;
                                            var hei14: Float;
                                            hei14 = aRelativeTo80.hei;
                                            var1246 = var1274 * 24.0 - aRelativeTo80.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy11: Int;
                                    entityCy11 = entity.cy;
                                    var entityCy12: Float;
                                    entityCy12 = entity.cy;
                                    var entityYr6: Float;
                                    entityYr6 = entity.yr;
                                    var var1288: Float;
                                    var1288 = (entityCy12 + entity.yr) * 24.0;
                                    var entityHei10: Float;
                                    entityHei10 = entity.hei;
                                    var var1292: Float;
                                    var1292 = var1288 - entity.hei * 0.5;
                                    var aHeiPx7: Float;
                                    aHeiPx7 = a.heiPx;
                                    var var1296: Float;
                                    var1296 = var1246 - a.heiPx * 0.5;
                                    var entityRadius9: Float;
                                    entityRadius9 = entity.radius;
                                    var1301 = var1292 >= var1296 - entity.radius * 0.75;
                                } else {
                                    var1301 = false;
                                }
                                if (var1301) {
                                    var var1304: Float;
                                    if (a.relativeTo == null) {
                                        var1304 = a.y;
                                    } else {
                                        var aRelativeTo81: Entity;
                                        aRelativeTo81 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo82: Entity;
                                            aRelativeTo82 = a.relativeTo;
                                            var cy54: Int;
                                            cy54 = aRelativeTo82.cy;
                                            var cy55: Float;
                                            cy55 = aRelativeTo82.cy;
                                            var yr28: Float;
                                            yr28 = aRelativeTo82.yr;
                                            var var1318: Float;
                                            var1318 = cy55 + aRelativeTo82.yr;
                                            var aRelativeTo83: Entity;
                                            aRelativeTo83 = a.relativeTo;
                                            var1304 = var1318 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo84: Entity;
                                            aRelativeTo84 = a.relativeTo;
                                            var cy56: Int;
                                            cy56 = aRelativeTo84.cy;
                                            var cy57: Float;
                                            cy57 = aRelativeTo84.cy;
                                            var yr29: Float;
                                            yr29 = aRelativeTo84.yr;
                                            var var1332: Float;
                                            var1332 = cy57 + aRelativeTo84.yr;
                                            var hei15: Float;
                                            hei15 = aRelativeTo84.hei;
                                            var1304 = var1332 * 24.0 - aRelativeTo84.hei * 0.5 + a.y;
                                        }
                                    }
                                    var entityCy13: Int;
                                    entityCy13 = entity.cy;
                                    var entityCy14: Float;
                                    entityCy14 = entity.cy;
                                    var entityYr7: Float;
                                    entityYr7 = entity.yr;
                                    var var1346: Float;
                                    var1346 = (entityCy14 + entity.yr) * 24.0;
                                    var entityHei11: Float;
                                    entityHei11 = entity.hei;
                                    var var1350: Float;
                                    var1350 = var1346 - entity.hei * 0.5;
                                    var aHeiPx8: Float;
                                    aHeiPx8 = a.heiPx;
                                    var var1354: Float;
                                    var1354 = var1304 + a.heiPx * 0.5;
                                    var entityRadius10: Float;
                                    entityRadius10 = entity.radius;
                                    var730 = var1350 < var1354 + entity.radius * 0.75;
                                } else {
                                    var730 = false;
                                }
                            }
                        }
                    } else {
                        var730 = false;
                    }
                } else {
                    var730 = false;
                }
                if (var730) {
                    this.onTouchEntity(entity);
                }
            }
        }
        if (this.applyOnTouchOtherMobsMethod) {
            for (e1 in pr.Game.ME.curLevel.teamMob.members) {
                var owner3: Entity;
                owner3 = this.owner;
                if (e1 != (cast this.owner : en.Mob)) {
                    var var1382: Bool;
                    if (e1 != this.owner && e1.life > 0 && a != null) {
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (a.isCircle) {
                                    var var1386: Float;
                                    if (a.relativeTo == null) {
                                        var1386 = a.x;
                                    } else {
                                        var aRelativeTo85: Entity;
                                        aRelativeTo85 = a.relativeTo;
                                        var cx30: Int;
                                        cx30 = aRelativeTo85.cx;
                                        var cx31: Float;
                                        cx31 = aRelativeTo85.cx;
                                        var xr16: Float;
                                        xr16 = aRelativeTo85.xr;
                                        var var1393: Float;
                                        var1393 = (cx31 + aRelativeTo85.xr) * 24.0;
                                        var aRelativeTo86: Entity;
                                        aRelativeTo86 = a.relativeTo;
                                        var1386 = var1393 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx15: Int;
                                    e1Cx15 = e1.cx;
                                    var e1Cx16: Float;
                                    e1Cx16 = e1.cx;
                                    var e1Xr8: Float;
                                    e1Xr8 = e1.xr;
                                    var var1404: Float;
                                    var1404 = (e1Cx16 + e1.xr) * 24.0;
                                    var e1Radius11: Float;
                                    e1Radius11 = e1.radius;
                                    var var1406: Float;
                                    var1406 = var1404 - e1.radius;
                                    var aWidPx21: Float;
                                    aWidPx21 = a.widPx;
                                    var var1449: Bool;
                                    if (var1386 >= var1406 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var var1418: Float;
                                        if (a.relativeTo == null) {
                                            var1418 = a.x;
                                        } else {
                                            var aRelativeTo87: Entity;
                                            aRelativeTo87 = a.relativeTo;
                                            var cx32: Int;
                                            cx32 = aRelativeTo87.cx;
                                            var cx33: Float;
                                            cx33 = aRelativeTo87.cx;
                                            var xr17: Float;
                                            xr17 = aRelativeTo87.xr;
                                            var var1425: Float;
                                            var1425 = (cx33 + aRelativeTo87.xr) * 24.0;
                                            var aRelativeTo88: Entity;
                                            aRelativeTo88 = a.relativeTo;
                                            var1418 = var1425 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx17: Int;
                                        e1Cx17 = e1.cx;
                                        var e1Cx18: Float;
                                        e1Cx18 = e1.cx;
                                        var e1Xr9: Float;
                                        e1Xr9 = e1.xr;
                                        var var1436: Float;
                                        var1436 = (e1Cx18 + e1.xr) * 24.0;
                                        var e1Radius12: Float;
                                        e1Radius12 = e1.radius;
                                        var var1438: Float;
                                        var1438 = var1436 + e1.radius;
                                        var aWidPx22: Float;
                                        aWidPx22 = a.widPx;
                                        var1449 = var1418 < var1438 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1449 = false;
                                    }
                                    var var1510: Bool;
                                    if (var1449) {
                                        var var1451: Float;
                                        if (a.relativeTo == null) {
                                            var1451 = a.y;
                                        } else {
                                            var aRelativeTo89: Entity;
                                            aRelativeTo89 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo90: Entity;
                                                aRelativeTo90 = a.relativeTo;
                                                var cy58: Int;
                                                cy58 = aRelativeTo90.cy;
                                                var cy59: Float;
                                                cy59 = aRelativeTo90.cy;
                                                var yr30: Float;
                                                yr30 = aRelativeTo90.yr;
                                                var var1467: Float;
                                                var1467 = (cy59 + aRelativeTo90.yr) * 24.0;
                                                var aRelativeTo91: Entity;
                                                aRelativeTo91 = a.relativeTo;
                                                var1451 = var1467 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo92: Entity;
                                                aRelativeTo92 = a.relativeTo;
                                                var cy60: Int;
                                                cy60 = aRelativeTo92.cy;
                                                var cy61: Float;
                                                cy61 = aRelativeTo92.cy;
                                                var yr31: Float;
                                                yr31 = aRelativeTo92.yr;
                                                var var1480: Float;
                                                var1480 = (cy61 + aRelativeTo92.yr) * 24.0;
                                                var hei16: Float;
                                                hei16 = aRelativeTo92.hei;
                                                var1451 = var1480 - aRelativeTo92.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy15: Int;
                                        e1Cy15 = e1.cy;
                                        var e1Cy16: Float;
                                        e1Cy16 = e1.cy;
                                        var e1Yr8: Float;
                                        e1Yr8 = e1.yr;
                                        var var1491: Float;
                                        var1491 = (e1Cy16 + e1.yr) * 24.0;
                                        var e1Hei12: Float;
                                        e1Hei12 = e1.hei;
                                        var var1495: Float;
                                        var1495 = var1491 - e1.hei * 0.5;
                                        var e1Hei13: Float;
                                        e1Hei13 = e1.hei;
                                        var var1499: Float;
                                        var1499 = var1495 - e1.hei * 0.5;
                                        var aWidPx23: Float;
                                        aWidPx23 = a.widPx;
                                        var1510 = var1451 >= var1499 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1510 = false;
                                    }
                                    if (var1510) {
                                        var var1512: Float;
                                        if (a.relativeTo == null) {
                                            var1512 = a.y;
                                        } else {
                                            var aRelativeTo93: Entity;
                                            aRelativeTo93 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo94: Entity;
                                                aRelativeTo94 = a.relativeTo;
                                                var cy62: Int;
                                                cy62 = aRelativeTo94.cy;
                                                var cy63: Float;
                                                cy63 = aRelativeTo94.cy;
                                                var yr32: Float;
                                                yr32 = aRelativeTo94.yr;
                                                var var1528: Float;
                                                var1528 = (cy63 + aRelativeTo94.yr) * 24.0;
                                                var aRelativeTo95: Entity;
                                                aRelativeTo95 = a.relativeTo;
                                                var1512 = var1528 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo96: Entity;
                                                aRelativeTo96 = a.relativeTo;
                                                var cy64: Int;
                                                cy64 = aRelativeTo96.cy;
                                                var cy65: Float;
                                                cy65 = aRelativeTo96.cy;
                                                var yr33: Float;
                                                yr33 = aRelativeTo96.yr;
                                                var var1541: Float;
                                                var1541 = (cy65 + aRelativeTo96.yr) * 24.0;
                                                var hei17: Float;
                                                hei17 = aRelativeTo96.hei;
                                                var1512 = var1541 - aRelativeTo96.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy17: Int;
                                        e1Cy17 = e1.cy;
                                        var e1Cy18: Float;
                                        e1Cy18 = e1.cy;
                                        var e1Yr9: Float;
                                        e1Yr9 = e1.yr;
                                        var var1552: Float;
                                        var1552 = (e1Cy18 + e1.yr) * 24.0;
                                        var e1Hei14: Float;
                                        e1Hei14 = e1.hei;
                                        var var1556: Float;
                                        var1556 = var1552 - e1.hei * 0.5;
                                        var e1Hei15: Float;
                                        e1Hei15 = e1.hei;
                                        var var1560: Float;
                                        var1560 = var1556 + e1.hei * 0.5;
                                        var aWidPx24: Float;
                                        aWidPx24 = a.widPx;
                                        var1382 = var1512 < var1560 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1382 = false;
                                    }
                                } else {
                                    var var1574: Float;
                                    if (a.relativeTo == null) {
                                        var1574 = a.x;
                                    } else {
                                        var aRelativeTo97: Entity;
                                        aRelativeTo97 = a.relativeTo;
                                        var cx34: Int;
                                        cx34 = aRelativeTo97.cx;
                                        var cx35: Float;
                                        cx35 = aRelativeTo97.cx;
                                        var xr18: Float;
                                        xr18 = aRelativeTo97.xr;
                                        var var1581: Float;
                                        var1581 = (cx35 + aRelativeTo97.xr) * 24.0;
                                        var aRelativeTo98: Entity;
                                        aRelativeTo98 = a.relativeTo;
                                        var1574 = var1581 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx19: Int;
                                    e1Cx19 = e1.cx;
                                    var e1Cx20: Float;
                                    e1Cx20 = e1.cx;
                                    var e1Xr10: Float;
                                    e1Xr10 = e1.xr;
                                    var var1592: Float;
                                    var1592 = (e1Cx20 + e1.xr) * 24.0;
                                    var e1Radius13: Float;
                                    e1Radius13 = e1.radius;
                                    var var1594: Float;
                                    var1594 = var1592 - e1.radius;
                                    var aWidPx25: Float;
                                    aWidPx25 = a.widPx;
                                    var var1625: Bool;
                                    if (var1574 >= var1594 - a.widPx * 0.5) {
                                        var var1600: Float;
                                        if (a.relativeTo == null) {
                                            var1600 = a.x;
                                        } else {
                                            var aRelativeTo99: Entity;
                                            aRelativeTo99 = a.relativeTo;
                                            var cx36: Int;
                                            cx36 = aRelativeTo99.cx;
                                            var cx37: Float;
                                            cx37 = aRelativeTo99.cx;
                                            var xr19: Float;
                                            xr19 = aRelativeTo99.xr;
                                            var var1607: Float;
                                            var1607 = (cx37 + aRelativeTo99.xr) * 24.0;
                                            var aRelativeTo100: Entity;
                                            aRelativeTo100 = a.relativeTo;
                                            var1600 = var1607 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx21: Int;
                                        e1Cx21 = e1.cx;
                                        var e1Cx22: Float;
                                        e1Cx22 = e1.cx;
                                        var e1Xr11: Float;
                                        e1Xr11 = e1.xr;
                                        var var1618: Float;
                                        var1618 = (e1Cx22 + e1.xr) * 24.0;
                                        var e1Radius14: Float;
                                        e1Radius14 = e1.radius;
                                        var var1620: Float;
                                        var1620 = var1618 + e1.radius;
                                        var aWidPx26: Float;
                                        aWidPx26 = a.widPx;
                                        var1625 = var1600 < var1620 + a.widPx * 0.5;
                                    } else {
                                        var1625 = false;
                                    }
                                    var var1680: Bool;
                                    if (var1625) {
                                        var var1627: Float;
                                        if (a.relativeTo == null) {
                                            var1627 = a.y;
                                        } else {
                                            var aRelativeTo101: Entity;
                                            aRelativeTo101 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo102: Entity;
                                                aRelativeTo102 = a.relativeTo;
                                                var cy66: Int;
                                                cy66 = aRelativeTo102.cy;
                                                var cy67: Float;
                                                cy67 = aRelativeTo102.cy;
                                                var yr34: Float;
                                                yr34 = aRelativeTo102.yr;
                                                var var1643: Float;
                                                var1643 = (cy67 + aRelativeTo102.yr) * 24.0;
                                                var aRelativeTo103: Entity;
                                                aRelativeTo103 = a.relativeTo;
                                                var1627 = var1643 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo104: Entity;
                                                aRelativeTo104 = a.relativeTo;
                                                var cy68: Int;
                                                cy68 = aRelativeTo104.cy;
                                                var cy69: Float;
                                                cy69 = aRelativeTo104.cy;
                                                var yr35: Float;
                                                yr35 = aRelativeTo104.yr;
                                                var var1656: Float;
                                                var1656 = (cy69 + aRelativeTo104.yr) * 24.0;
                                                var hei18: Float;
                                                hei18 = aRelativeTo104.hei;
                                                var1627 = var1656 - aRelativeTo104.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy19: Int;
                                        e1Cy19 = e1.cy;
                                        var e1Cy20: Float;
                                        e1Cy20 = e1.cy;
                                        var e1Yr10: Float;
                                        e1Yr10 = e1.yr;
                                        var var1667: Float;
                                        var1667 = (e1Cy20 + e1.yr) * 24.0;
                                        var e1Hei16: Float;
                                        e1Hei16 = e1.hei;
                                        var var1671: Float;
                                        var1671 = var1667 - e1.hei * 0.5;
                                        var e1Hei17: Float;
                                        e1Hei17 = e1.hei;
                                        var var1675: Float;
                                        var1675 = var1671 - e1.hei * 0.5;
                                        var aHeiPx9: Float;
                                        aHeiPx9 = a.heiPx;
                                        var1680 = var1627 >= var1675 - a.heiPx * 0.5;
                                    } else {
                                        var1680 = false;
                                    }
                                    if (var1680) {
                                        var var1682: Float;
                                        if (a.relativeTo == null) {
                                            var1682 = a.y;
                                        } else {
                                            var aRelativeTo105: Entity;
                                            aRelativeTo105 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo106: Entity;
                                                aRelativeTo106 = a.relativeTo;
                                                var cy70: Int;
                                                cy70 = aRelativeTo106.cy;
                                                var cy71: Float;
                                                cy71 = aRelativeTo106.cy;
                                                var yr36: Float;
                                                yr36 = aRelativeTo106.yr;
                                                var var1698: Float;
                                                var1698 = (cy71 + aRelativeTo106.yr) * 24.0;
                                                var aRelativeTo107: Entity;
                                                aRelativeTo107 = a.relativeTo;
                                                var1682 = var1698 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo108: Entity;
                                                aRelativeTo108 = a.relativeTo;
                                                var cy72: Int;
                                                cy72 = aRelativeTo108.cy;
                                                var cy73: Float;
                                                cy73 = aRelativeTo108.cy;
                                                var yr37: Float;
                                                yr37 = aRelativeTo108.yr;
                                                var var1711: Float;
                                                var1711 = (cy73 + aRelativeTo108.yr) * 24.0;
                                                var hei19: Float;
                                                hei19 = aRelativeTo108.hei;
                                                var1682 = var1711 - aRelativeTo108.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy21: Int;
                                        e1Cy21 = e1.cy;
                                        var e1Cy22: Float;
                                        e1Cy22 = e1.cy;
                                        var e1Yr11: Float;
                                        e1Yr11 = e1.yr;
                                        var var1722: Float;
                                        var1722 = (e1Cy22 + e1.yr) * 24.0;
                                        var e1Hei18: Float;
                                        e1Hei18 = e1.hei;
                                        var var1726: Float;
                                        var1726 = var1722 - e1.hei * 0.5;
                                        var e1Hei19: Float;
                                        e1Hei19 = e1.hei;
                                        var var1730: Float;
                                        var1730 = var1726 + e1.hei * 0.5;
                                        var aHeiPx10: Float;
                                        aHeiPx10 = a.heiPx;
                                        var1382 = var1682 < var1730 + a.heiPx * 0.5;
                                    } else {
                                        var1382 = false;
                                    }
                                }
                            } else {
                                if (a.isCircle) {
                                    var var1740: Float;
                                    if (a.relativeTo == null) {
                                        var1740 = a.x;
                                    } else {
                                        var aRelativeTo109: Entity;
                                        aRelativeTo109 = a.relativeTo;
                                        var cx38: Int;
                                        cx38 = aRelativeTo109.cx;
                                        var cx39: Float;
                                        cx39 = aRelativeTo109.cx;
                                        var xr20: Float;
                                        xr20 = aRelativeTo109.xr;
                                        var var1745: Float;
                                        var1745 = cx39 + aRelativeTo109.xr;
                                        var aRelativeTo110: Entity;
                                        aRelativeTo110 = a.relativeTo;
                                        var1740 = var1745 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var var1756: Float;
                                    if (a.relativeTo == null) {
                                        var1756 = a.y;
                                    } else {
                                        var aRelativeTo111: Entity;
                                        aRelativeTo111 = a.relativeTo;
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo112: Entity;
                                            aRelativeTo112 = a.relativeTo;
                                            var cy74: Int;
                                            cy74 = aRelativeTo112.cy;
                                            var cy75: Float;
                                            cy75 = aRelativeTo112.cy;
                                            var yr38: Float;
                                            yr38 = aRelativeTo112.yr;
                                            var var1770: Float;
                                            var1770 = cy75 + aRelativeTo112.yr;
                                            var aRelativeTo113: Entity;
                                            aRelativeTo113 = a.relativeTo;
                                            var1756 = var1770 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo114: Entity;
                                            aRelativeTo114 = a.relativeTo;
                                            var cy76: Int;
                                            cy76 = aRelativeTo114.cy;
                                            var cy77: Float;
                                            cy77 = aRelativeTo114.cy;
                                            var yr39: Float;
                                            yr39 = aRelativeTo114.yr;
                                            var var1784: Float;
                                            var1784 = cy77 + aRelativeTo114.yr;
                                            var hei20: Float;
                                            hei20 = aRelativeTo114.hei;
                                            var1756 = var1784 * 24.0 - aRelativeTo114.hei * 0.5 + a.y;
                                        }
                                    }
                                    var e1Cx23: Int;
                                    e1Cx23 = e1.cx;
                                    var e1Cx24: Float;
                                    e1Cx24 = e1.cx;
                                    var e1Xr12: Float;
                                    e1Xr12 = e1.xr;
                                    var var1798: Float;
                                    var1798 = (e1Cx24 + e1.xr) * 24.0;
                                    var e1Cy23: Int;
                                    e1Cy23 = e1.cy;
                                    var e1Cy24: Float;
                                    e1Cy24 = e1.cy;
                                    var e1Yr12: Float;
                                    e1Yr12 = e1.yr;
                                    var var1804: Float;
                                    var1804 = (e1Cy24 + e1.yr) * 24.0;
                                    var e1Hei20: Float;
                                    e1Hei20 = e1.hei;
                                    var var1808: Float;
                                    var1808 = var1804 - e1.hei * 0.5;
                                    var aWidPx27: Float;
                                    aWidPx27 = a.widPx;
                                    var var1822: Float;
                                    var1822 = a.widPx / 24.0 * 24.0 * 0.5;
                                    var e1Radius15: Float;
                                    e1Radius15 = e1.radius;
                                    var var1824: Float;
                                    var1824 = var1822 + e1.radius;
                                    var aWidPx28: Float;
                                    aWidPx28 = a.widPx;
                                    var var1827: Float;
                                    var1827 = a.widPx / 24.0;
                                    var e1Radius16: Float;
                                    e1Radius16 = e1.radius;
                                    var1382 = (var1740 - var1798) * (var1740 - var1798) + (var1756 - var1808) * (var1756 - var1808) <= var1824 * (var1827 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    var var1838: Float;
                                    if (a.relativeTo == null) {
                                        var1838 = a.x;
                                    } else {
                                        var aRelativeTo115: Entity;
                                        aRelativeTo115 = a.relativeTo;
                                        var cx40: Int;
                                        cx40 = aRelativeTo115.cx;
                                        var cx41: Float;
                                        cx41 = aRelativeTo115.cx;
                                        var xr21: Float;
                                        xr21 = aRelativeTo115.xr;
                                        var var1843: Float;
                                        var1843 = cx41 + aRelativeTo115.xr;
                                        var aRelativeTo116: Entity;
                                        aRelativeTo116 = a.relativeTo;
                                        var1838 = var1843 * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var e1Cx25: Int;
                                    e1Cx25 = e1.cx;
                                    var e1Cx26: Float;
                                    e1Cx26 = e1.cx;
                                    var e1Xr13: Float;
                                    e1Xr13 = e1.xr;
                                    var var1857: Float;
                                    var1857 = (e1Cx26 + e1.xr) * 24.0;
                                    var aWidPx29: Float;
                                    aWidPx29 = a.widPx;
                                    var var1861: Float;
                                    var1861 = var1838 - a.widPx * 0.5;
                                    var e1Radius17: Float;
                                    e1Radius17 = e1.radius;
                                    var var1896: Bool;
                                    if (var1857 >= var1861 - e1.radius * 0.75) {
                                        var var1868: Float;
                                        if (a.relativeTo == null) {
                                            var1868 = a.x;
                                        } else {
                                            var aRelativeTo117: Entity;
                                            aRelativeTo117 = a.relativeTo;
                                            var cx42: Int;
                                            cx42 = aRelativeTo117.cx;
                                            var cx43: Float;
                                            cx43 = aRelativeTo117.cx;
                                            var xr22: Float;
                                            xr22 = aRelativeTo117.xr;
                                            var var1873: Float;
                                            var1873 = cx43 + aRelativeTo117.xr;
                                            var aRelativeTo118: Entity;
                                            aRelativeTo118 = a.relativeTo;
                                            var1868 = var1873 * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        var e1Cx27: Int;
                                        e1Cx27 = e1.cx;
                                        var e1Cx28: Float;
                                        e1Cx28 = e1.cx;
                                        var e1Xr14: Float;
                                        e1Xr14 = e1.xr;
                                        var var1885: Float;
                                        var1885 = e1Cx28 + e1.xr;
                                        var aWidPx30: Float;
                                        aWidPx30 = a.widPx;
                                        var var1891: Float;
                                        var1891 = var1868 + a.widPx * 0.5;
                                        var e1Radius18: Float;
                                        e1Radius18 = e1.radius;
                                        var1896 = var1885 * 24.0 < var1891 + e1.radius * 0.75;
                                    } else {
                                        var1896 = false;
                                    }
                                    var var1954: Bool;
                                    if (var1896) {
                                        var var1899: Float;
                                        if (a.relativeTo == null) {
                                            var1899 = a.y;
                                        } else {
                                            var aRelativeTo119: Entity;
                                            aRelativeTo119 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo120: Entity;
                                                aRelativeTo120 = a.relativeTo;
                                                var cy78: Int;
                                                cy78 = aRelativeTo120.cy;
                                                var cy79: Float;
                                                cy79 = aRelativeTo120.cy;
                                                var yr40: Float;
                                                yr40 = aRelativeTo120.yr;
                                                var var1913: Float;
                                                var1913 = cy79 + aRelativeTo120.yr;
                                                var aRelativeTo121: Entity;
                                                aRelativeTo121 = a.relativeTo;
                                                var1899 = var1913 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo122: Entity;
                                                aRelativeTo122 = a.relativeTo;
                                                var cy80: Int;
                                                cy80 = aRelativeTo122.cy;
                                                var cy81: Float;
                                                cy81 = aRelativeTo122.cy;
                                                var yr41: Float;
                                                yr41 = aRelativeTo122.yr;
                                                var var1927: Float;
                                                var1927 = cy81 + aRelativeTo122.yr;
                                                var hei21: Float;
                                                hei21 = aRelativeTo122.hei;
                                                var1899 = var1927 * 24.0 - aRelativeTo122.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy25: Int;
                                        e1Cy25 = e1.cy;
                                        var e1Cy26: Float;
                                        e1Cy26 = e1.cy;
                                        var e1Yr13: Float;
                                        e1Yr13 = e1.yr;
                                        var var1941: Float;
                                        var1941 = (e1Cy26 + e1.yr) * 24.0;
                                        var e1Hei21: Float;
                                        e1Hei21 = e1.hei;
                                        var var1945: Float;
                                        var1945 = var1941 - e1.hei * 0.5;
                                        var aHeiPx11: Float;
                                        aHeiPx11 = a.heiPx;
                                        var var1949: Float;
                                        var1949 = var1899 - a.heiPx * 0.5;
                                        var e1Radius19: Float;
                                        e1Radius19 = e1.radius;
                                        var1954 = var1945 >= var1949 - e1.radius * 0.75;
                                    } else {
                                        var1954 = false;
                                    }
                                    if (var1954) {
                                        var var1957: Float;
                                        if (a.relativeTo == null) {
                                            var1957 = a.y;
                                        } else {
                                            var aRelativeTo123: Entity;
                                            aRelativeTo123 = a.relativeTo;
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var aRelativeTo124: Entity;
                                                aRelativeTo124 = a.relativeTo;
                                                var cy82: Int;
                                                cy82 = aRelativeTo124.cy;
                                                var cy83: Float;
                                                cy83 = aRelativeTo124.cy;
                                                var yr42: Float;
                                                yr42 = aRelativeTo124.yr;
                                                var var1971: Float;
                                                var1971 = cy83 + aRelativeTo124.yr;
                                                var aRelativeTo125: Entity;
                                                aRelativeTo125 = a.relativeTo;
                                                var1957 = var1971 * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var aRelativeTo126: Entity;
                                                aRelativeTo126 = a.relativeTo;
                                                var cy84: Int;
                                                cy84 = aRelativeTo126.cy;
                                                var cy85: Float;
                                                cy85 = aRelativeTo126.cy;
                                                var yr43: Float;
                                                yr43 = aRelativeTo126.yr;
                                                var var1985: Float;
                                                var1985 = cy85 + aRelativeTo126.yr;
                                                var hei22: Float;
                                                hei22 = aRelativeTo126.hei;
                                                var1957 = var1985 * 24.0 - aRelativeTo126.hei * 0.5 + a.y;
                                            }
                                        }
                                        var e1Cy27: Int;
                                        e1Cy27 = e1.cy;
                                        var e1Cy28: Float;
                                        e1Cy28 = e1.cy;
                                        var e1Yr14: Float;
                                        e1Yr14 = e1.yr;
                                        var var1999: Float;
                                        var1999 = (e1Cy28 + e1.yr) * 24.0;
                                        var e1Hei22: Float;
                                        e1Hei22 = e1.hei;
                                        var var2003: Float;
                                        var2003 = var1999 - e1.hei * 0.5;
                                        var aHeiPx12: Float;
                                        aHeiPx12 = a.heiPx;
                                        var var2007: Float;
                                        var2007 = var1957 + a.heiPx * 0.5;
                                        var e1Radius20: Float;
                                        e1Radius20 = e1.radius;
                                        var1382 = var2003 < var2007 + e1.radius * 0.75;
                                    } else {
                                        var1382 = false;
                                    }
                                }
                            }
                        } else {
                            var1382 = false;
                        }
                    } else {
                        var1382 = false;
                    }
                    if (var1382) {
                        this.onTouchOtherMobs(e1);
                    }
                }
            }
        }
    }

    public override function execute(ratio: Null<Float> = 1.0): Void {
        if (this.interruptIfCannotUseAnymore && (!this._canUse() || !this._canUseOn((cast this.owner : en.Mob).aTarget))) {
            return;
        }
        var a: tool.Area = this.chargeArea;
        super.execute(ratio);
        this.announced = false;
        this.onChargingArea(a, 1.0);
        this.executeOnArea(a);
        if (!this.ignoreGlobalCD) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(329252864, (cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps, false);
        }
    }

    public function announce(): Void {
        this.announced = true;
        if (this.hasAnnounceFx) {
            var var13: Bool;
            if (this.owner._level.viewport != null) {
                var viewport2: Viewport;
                viewport2 = this.owner._level.viewport;
                var headX: Float;
                headX = this.owner.get_headX();
                var headY: Float;
                headY = this.owner.get_headY();
                var var8: Float;
                var8 = headX - viewport2.x;
                if (((viewport2.wid >> 1) + -25 : Float) >= (var8 < 0.0 ? -var8 : var8)) {
                    var var31: Float;
                    var31 = headY - viewport2.y;
                    var13 = (var31 < 0.0 ? -var31 : var31) <= ((viewport2.hei >> 1) + -25 : Float);
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (var13) {
                this.owner._level.fx.attackAnnounce(this.owner);
            } else {
                this.owner._level.fx.attackAnnounceOutOfScreen(this.owner, null, null, this.owner._level.viewport);
            }
        }
        this.onAnnounce();
    }

    public function onBeforePrepare(): Void {
        this.dynOnBeforePrepare();
    }

    public function needFacing(): Bool {
        return this.dynNeedFacing();
    }

    public function onAnnounce(): Void {
        this.dynOnAnnounce();
    }

    public function onChargingArea(area: tool.Area, ratio: Float): Void {
        this.dynOnChargingArea(area, ratio);
    }

    public function onTouchEntity(e: Entity): Void {
        this.dynOnTouchEntity(e);
    }

    public function onTouchOtherMobs(e: Entity): Void {
        this.dynOnTouchOtherMobs(e);
    }

    public override function update(): Void {
        if (this.owner.life <= 0) {
            return;
        }
        if (this.chargeF > 0.0 && this.interruptOnNoTarget && (cast this.owner : en.Mob).aTarget == null) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888)) {
            super.interrupt();
        }
        if (this.chargeF > 0.0 && !this.owner.canUpdate()) {
            super.interrupt();
        }
        super.update();
        if (super.isReady() && !this.manual && this.owner.canUpdate() && (this.allowInAir || this.owner.cd.fastCheck.exists(39845888)) && !this.owner.cd.fastCheck.exists(715128832) && (cast this.owner : en.Mob).aTarget != null && !(cast this.owner : en.Mob).aTarget.destroyed && (cast this.owner : en.Mob).queuedOldSkill == null && this._canUse() && (!(cast this.owner : en.Mob).hasSkillCharging() || this.canCancelOtherSkills) && (!(cast this.owner : en.Mob).aiLocked() || (cast this.owner : en.Mob).hasSkillCharging() && this.canCancelOtherSkills) && (!this.owner.cd.fastCheck.exists(329252864) || this.ignoreGlobalCD) && !this.owner.isUnconscious()) {
            if (this.owner.affects[23].length <= 0) {
                if (this.owner.affects[9].length <= 0 && this.getTouchingAreaFor((cast this.owner : en.Mob).aTarget) != null && this._canUseOn((cast this.owner : en.Mob).aTarget) && !this.hasSanctuaryProtection((cast this.owner : en.Mob).aTarget)) {
                    var var17: Bool;
                    if (this.needFacing()) {
                        var owner2: Entity;
                        owner2 = this.owner;
                        var aTarget2: Entity;
                        aTarget2 = (cast this.owner : en.Mob).aTarget;
                        var dir2: Int;
                        dir2 = owner2.dir;
                        var var114: Int = (aTarget2 == null ? owner2.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1));
                        var17 = dir2 != var114;
                    } else {
                        var17 = false;
                    }
                    if (var17) {
                        (cast this.owner : en.Mob).lookAtDelayed((cast this.owner : en.Mob).aTarget);
                    } else {
                        this.prepareOnOwnerTarget(null, null);
                    }
                }
            }
        }
        if (this.chargeF > 0.0) {
            if (!this.announced) {
                var var138: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
                if (0.32 * super.getCastSpeed() >= var138) {
                    this.announce();
                }
            }
            var var145: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
            if (0.32 + 0.2 >= var145) {
                var ownerCd2: tool.Cooldown;
                ownerCd2 = this.owner.cd;
                var ownerCd: tool.Cooldown;
                ownerCd = this.owner.cd;
                var var155: Float = (this.chargeF > 0.0 ? super.framesToSec(this.chargeF) : 0.0);
                ownerCd2._setF(580911104, (var155 + 0.2) * ownerCd.baseFps, false);
            }
            var var185: Float;
            if (this.chargeF <= 0.01) {
                var185 = 1.0;
            } else {
                var var190: Float;
                var190 = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
                var185 = (var190 < 0.0 ? 0.0 : (var190 > 1.0 ? 1.0 : var190));
            }
            this.onChargingArea(this.chargeArea, var185);
        }
    }

    public function hasSanctuaryProtection(e: Entity): Bool {
        var var6: Room;
        if (e.inSanctuaryRoom((cast this.owner : en.Mob))) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            if (owner2._level == null) {
                var6 = null;
            } else {
                var var8: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var6 = var8.getRoomAt(owner2.cx, owner2.cy);
            }
        } else {
            return false;
        }
        var var11: Room;
        if (e._level == null) {
            var11 = null;
        } else {
            var var17: LevelMap = (e._level == null ? null : e._level.map);
            var11 = var17.getRoomAt(e.cx, e.cy);
        }
        return var6 != var11;
    }

}
