// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;

class AreaShield extends tool.weap.BaseShield {
    public var hasTriggeredBonusAreaThisFrame: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hasTriggeredBonusAreaThisFrame = false;
        super(o, i);
        this.holdAnimId = "blockPunishementShield";
        this.parryAnimId = "blockEndPunishementShield";
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hasTriggeredBonusAreaThisFrame) {
            this.hasTriggeredBonusAreaThisFrame = false;
        }
    }

    public function areaEffect(excluded: Entity, crit: Bool): Void {
        var e: tool.Team.TeamIterator;
        var var106: Float;
        var var108: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var112: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var116: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var120: Float;
        var hei2: Float;
        var var122: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr: Float;
        var var126: Float;
        var e1Hei: Float;
        var var128: Float;
        var var31: Bool;
        var var38: Bool;
        var var36: LevelMap;
        var e1Cx3: Int;
        var e1Cy: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var157: Int;
        var e1Cy4: Int;
        var var167: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var176: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var182: Float;
        var hei3: Float;
        var var189: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var198: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var204: Float;
        var e1Hei2: Float;
        var var211: Int;
        var var212: Int;
        var var48: Int;
        var var49: Int;
        var var50: Int;
        var var214: LevelMap;
        var wid3: Int;
        var var233: Bool;
        var wid5: Int;
        var var41: LevelMap;
        var var56: Bool;
        var var300: LevelMap;
        var var302: Int;
        var wid6: Int;
        var var305: Int;
        var var59: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var60: SpotFlags;
        var var310: Int;
        var var316: LevelMap;
        var wid7: Int;
        var var338: Bool;
        var wid8: Int;
        var var54: LevelMap;
        var var63: Bool;
        var var407: LevelMap;
        var var409: Int;
        var wid9: Int;
        var var412: Int;
        var var64: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var417: SpotFlags;
        var var421: Int;
        var var426: Bool;
        var var429: Int;
        var var430: Int;
        var var432: Int;
        var var434: Int;
        var var435: Bool;
        var var436: Int;
        var var437: Int;
        var var438: Int;
        var var439: Int;
        var var441: Int;
        var var445: Int;
        var var68: Int;
        var var69: Int;
        var var446: Bool;
        var var71: Int;
        var var449: LevelMap;
        var wid4: Int;
        var var468: Bool;
        var wid10: Int;
        var var482: LevelMap;
        var var77: Bool;
        var var536: LevelMap;
        var var538: Int;
        var wid11: Int;
        var var541: Int;
        var var79: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var546: SpotFlags;
        var var550: Int;
        var var556: Int;
        var var562: Int;
        var var565: LevelMap;
        var wid12: Int;
        var var587: Bool;
        var wid13: Int;
        var var601: LevelMap;
        var var656: Bool;
        var var658: LevelMap;
        var var660: Int;
        var wid14: Int;
        var var663: Int;
        var var666: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var669: SpotFlags;
        var var673: Int;
        var var679: Int;
        var var683: Int;
        var var684: Int;
        var var685: Int;
        var var686: Int;
        var var80: ((Int, Int) -> Bool);
        var var690: Int;
        var var691: Int;
        var var693: Int;
        var var695: Int;
        var var696: Bool;
        var var697: Int;
        var var698: Int;
        var var699: Int;
        var var700: Int;
        var var704: Int;
        var var708: Int;
        var var709: Int;
        var var710: Int;
        var var711: Bool;
        var var714: Int;
        var var718: Int;
        var var724: Int;
        var var728: Int;
        var owner7: en.Hero;
        var fx2: Fx;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr3: Float;
        var var745: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr3: Float;
        var var751: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr4: Float;
        var var760: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr4: Float;
        var owner8: en.Hero;
        var var782: Int;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var786: Float;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr5: Float;
        var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var806: Float;
        var random2: Float;
        var f: Float;
        var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.radiusExplosion((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float), 33023);
        var areaEffectHasKilled: Bool = false;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var var99: tool.Team = owner4._team;
            e = var99.opponentsIterator.reset(var99);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!Std.is(e1, en.Mob)) {
                continue;
            }
            if (e1 != excluded && e1.canBeHitBy(this.owner)) {
                var owner5: en.Hero = this.owner;
                if (e1 == null) {
                    var106 = 99999.0;
                } else {
                    if (e1 == null) {
                        var108 = 99999.0;
                    } else {
                        cx2 = owner5.cx;
                        cx3 = owner5.cx;
                        xr2 = owner5.xr;
                        var112 = cx3 + owner5.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var116 = var112 - (e1Cx2 + e1.xr);
                        cy2 = owner5.cy;
                        cy3 = owner5.cy;
                        yr2 = owner5.yr;
                        var120 = cy3 + owner5.yr;
                        hei2 = owner5.hei;
                        var122 = var120 - 0.020833333333333332 * owner5.hei;
                        e1Cy2 = e1.cy;
                        e1Cy3 = e1.cy;
                        e1Yr = e1.yr;
                        var126 = e1Cy3 + e1.yr;
                        e1Hei = e1.hei;
                        var128 = var126 - 0.020833333333333332 * e1.hei;
                        var108 = var116 * var116 + (var122 - var128) * (var122 - var128);
                    }
                    var106 = Math.sqrt(var108);
                }
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
                var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = curSkillInf.props;
                var31 = var106 <= cast(curSkillInf.props.range, Float);
            } else {
                var31 = false;
            }
            if (var31) {
                var owner6: en.Hero = this.owner;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var38 = false;
                } else {
                    if (owner6._level == null) {
                        var36 = null;
                    } else {
                        var36 = owner6._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var36.wid && e1Cy >= 0 && e1Cy < var36.hei) {
                        wid2 = var36.wid;
                        var38 = var36.collisions[e1Cx3 + e1Cy * var36.wid] & 1 != 0;
                    } else {
                        var38 = true;
                    }
                }
                if (var38) {
                    e1Cx4 = e1.cx;
                    var157 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var167 = owner6.sightCheckCase(var157, e1.cy, false, null) || owner6.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx4 = owner6.cx;
                    cx5 = owner6.cx;
                    xr3 = owner6.xr;
                    var176 = Std.int((cx5 + owner6.xr) * 24.0 / 24.0);
                    cy4 = owner6.cy;
                    cy5 = owner6.cy;
                    yr3 = owner6.yr;
                    var182 = (cy5 + owner6.yr) * 24.0;
                    hei3 = owner6.hei;
                    var189 = Std.int((var182 - owner6.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var198 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var204 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var211 = Std.int((var204 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var212 = var176;
                        var48 = var189;
                        var49 = var198;
                        var50 = var211;
                        if (owner6._level == null) {
                            var214 = null;
                        } else {
                            var214 = owner6._level.map;
                        }
                        if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                            if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                                wid3 = var214.wid;
                                var233 = var214.collisions[var176 + var189 * var214.wid] & 1 != 0;
                            } else {
                                var233 = true;
                            }
                            if (var233) {
                                wid5 = var214.wid;
                                if (var214.collisions[var176 + var189 * var214.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner6._level == null) {
                                            var41 = null;
                                        } else {
                                            var41 = owner6._level.map;
                                        }
                                        if (var176 >= 0 && var176 < var41.wid && var189 >= 0 && var189 < var41.hei) {
                                            if (var41.collisions[var176 + var189 * var41.wid] & 8 != 0) {
                                                if (var176 < 0 || var176 >= var41.wid || var189 + 1 < 0 || var189 + 1 >= var41.hei || var41.collisions[var176 + (var189 + 1) * var41.wid] & 1 != 0) {
                                                    var56 = var176 >= 0 && var176 < var41.wid && var189 - 1 >= 0 && var189 - 1 < var41.hei && var41.collisions[var176 + (var189 - 1) * var41.wid] & 512 != 0;
                                                } else {
                                                    var56 = true;
                                                }
                                            } else {
                                                var56 = false;
                                            }
                                        } else {
                                            var56 = false;
                                        }
                                    } else {
                                        var56 = false;
                                    }
                                } else {
                                    var56 = true;
                                }
                            } else {
                                var56 = true;
                            }
                        } else {
                            if (false) {
                                if (owner6._level == null) {
                                    var41 = null;
                                } else {
                                    var41 = owner6._level.map;
                                }
                                if (var176 >= 0 && var176 < var41.wid && var189 >= 0 && var189 < var41.hei) {
                                    if (var41.collisions[var176 + var189 * var41.wid] & 8 != 0) {
                                        if (var176 < 0 || var176 >= var41.wid || var189 + 1 < 0 || var189 + 1 >= var41.hei || var41.collisions[var176 + (var189 + 1) * var41.wid] & 1 != 0) {
                                            var56 = var176 >= 0 && var176 < var41.wid && var189 - 1 >= 0 && var189 - 1 < var41.hei && var41.collisions[var176 + (var189 - 1) * var41.wid] & 512 != 0;
                                        } else {
                                            var56 = true;
                                        }
                                    } else {
                                        var56 = false;
                                    }
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = false;
                            }
                        }
                        if (!var56) {
                            if (owner6._level == null) {
                                var300 = null;
                            } else {
                                var300 = owner6._level.map;
                            }
                            var302 = cast(null, Int);
                            wid6 = var300.wid;
                            var305 = var176 + var189 * var300.wid;
                            if (var305 >= var300.fastSpots.length) {
                                var59 = false;
                            } else {
                                fastSpots2 = cast var300.fastSpots;
                                var60 = var300.fastSpots[var305];
                                if (var60 != null) {
                                    if (var302 > 31) {
                                        var310 = var60.high;
                                    } else {
                                        var310 = var60.low;
                                    }
                                    var59 = var310 & 1 << var302 != 0;
                                } else {
                                    var59 = false;
                                }
                            }
                        } else {
                            var59 = true;
                        }
                        if (var59) {
                            if (owner6._level == null) {
                                var316 = null;
                            } else {
                                var316 = owner6._level.map;
                            }
                            if (var198 >= 0 && var198 < var316.wid && var211 >= 0 && var211 < var316.hei) {
                                if (var198 >= 0 && var198 < var316.wid && var211 >= 0 && var211 < var316.hei) {
                                    wid7 = var316.wid;
                                    var338 = var316.collisions[var198 + var211 * var316.wid] & 1 != 0;
                                } else {
                                    var338 = true;
                                }
                                if (var338) {
                                    wid8 = var316.wid;
                                    if (var316.collisions[var198 + var211 * var316.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var54 = null;
                                            } else {
                                                var54 = owner6._level.map;
                                            }
                                            if (var198 >= 0 && var198 < var54.wid && var211 >= 0 && var211 < var54.hei) {
                                                if (var54.collisions[var198 + var211 * var54.wid] & 8 != 0) {
                                                    if (var198 < 0 || var198 >= var54.wid || var211 + 1 < 0 || var211 + 1 >= var54.hei || var54.collisions[var198 + (var211 + 1) * var54.wid] & 1 != 0) {
                                                        var63 = var198 >= 0 && var198 < var54.wid && var211 - 1 >= 0 && var211 - 1 < var54.hei && var54.collisions[var198 + (var211 - 1) * var54.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    var63 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner6._level == null) {
                                        var54 = null;
                                    } else {
                                        var54 = owner6._level.map;
                                    }
                                    if (var198 >= 0 && var198 < var54.wid && var211 >= 0 && var211 < var54.hei) {
                                        if (var54.collisions[var198 + var211 * var54.wid] & 8 != 0) {
                                            if (var198 < 0 || var198 >= var54.wid || var211 + 1 < 0 || var211 + 1 >= var54.hei || var54.collisions[var198 + (var211 + 1) * var54.wid] & 1 != 0) {
                                                var63 = var198 >= 0 && var198 < var54.wid && var211 - 1 >= 0 && var211 - 1 < var54.hei && var54.collisions[var198 + (var211 - 1) * var54.wid] & 512 != 0;
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else {
                                    var63 = false;
                                }
                            }
                            if (!var63) {
                                if (owner6._level == null) {
                                    var407 = null;
                                } else {
                                    var407 = owner6._level.map;
                                }
                                var409 = cast(null, Int);
                                wid9 = var407.wid;
                                var412 = var198 + var211 * var407.wid;
                                if (var412 >= var407.fastSpots.length) {
                                    var64 = false;
                                } else {
                                    fastSpots3 = cast var407.fastSpots;
                                    var417 = var407.fastSpots[var412];
                                    if (var417 != null) {
                                        if (var409 > 31) {
                                            var421 = var417.high;
                                        } else {
                                            var421 = var417.low;
                                        }
                                        var64 = var421 & 1 << var409 != 0;
                                    } else {
                                        var64 = false;
                                    }
                                }
                            } else {
                                var64 = true;
                            }
                            var426 = !var64;
                        } else {
                            var426 = true;
                        }
                        if (var426) {
                            var167 = false;
                        } else {
                            var429 = var211 - var189;
                            var430 = var198 - var176;
                            var432 = (var429 < 0 ? -var429 : var429);
                            var434 = (var430 < 0 ? -var430 : var430);
                            var435 = var432 > var434;
                            if (var432 > var434) {
                                var212 = var189;
                                var48 = var176;
                                var49 = var211;
                                var50 = var198;
                            }
                            if (var49 < var212) {
                                var436 = var212;
                                var212 = var49;
                                var49 = var436;
                                var437 = var48;
                                var48 = var50;
                                var50 = var437;
                            }
                            var438 = var49 - var212;
                            var439 = var50 - var48;
                            var441 = Math.floor((var50 - var48 < 0 ? -var439 : var439));
                            var445 = Math.floor(var438 / 2.0);
                            var68 = var48;
                            var69 = (var48 < var50 ? 1 : -1);
                            var446 = true;
                            if (var435) {
                                var71 = var49 + 1;
                                for (var447 in var212...var71) {
                                    if (owner6._level == null) {
                                        var449 = null;
                                    } else {
                                        var449 = owner6._level.map;
                                    }
                                    if (var68 >= 0 && var68 < var449.wid && var447 >= 0 && var447 < var449.hei) {
                                        if (var68 >= 0 && var68 < var449.wid && var447 >= 0 && var447 < var449.hei) {
                                            wid4 = var449.wid;
                                            var468 = var449.collisions[var68 + var447 * var449.wid] & 1 != 0;
                                        } else {
                                            var468 = true;
                                        }
                                        if (var468) {
                                            wid10 = var449.wid;
                                            if (var449.collisions[var68 + var447 * var449.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner6._level == null) {
                                                        var482 = null;
                                                    } else {
                                                        var482 = owner6._level.map;
                                                    }
                                                    if (var68 >= 0 && var68 < var482.wid && var447 >= 0 && var447 < var482.hei) {
                                                        if (var482.collisions[var68 + var447 * var482.wid] & 8 != 0) {
                                                            if (var68 < 0 || var68 >= var482.wid || var447 + 1 < 0 || var447 + 1 >= var482.hei || var482.collisions[var68 + (var447 + 1) * var482.wid] & 1 != 0) {
                                                                var77 = var68 >= 0 && var68 < var482.wid && var447 - 1 >= 0 && var447 - 1 < var482.hei && var482.collisions[var68 + (var447 - 1) * var482.wid] & 512 != 0;
                                                            } else {
                                                                var77 = true;
                                                            }
                                                        } else {
                                                            var77 = false;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = true;
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var482 = null;
                                            } else {
                                                var482 = owner6._level.map;
                                            }
                                            if (var68 >= 0 && var68 < var482.wid && var447 >= 0 && var447 < var482.hei) {
                                                if (var482.collisions[var68 + var447 * var482.wid] & 8 != 0) {
                                                    if (var68 < 0 || var68 >= var482.wid || var447 + 1 < 0 || var447 + 1 >= var482.hei || var482.collisions[var68 + (var447 + 1) * var482.wid] & 1 != 0) {
                                                        var77 = var68 >= 0 && var68 < var482.wid && var447 - 1 >= 0 && var447 - 1 < var482.hei && var482.collisions[var68 + (var447 - 1) * var482.wid] & 512 != 0;
                                                    } else {
                                                        var77 = true;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = false;
                                            }
                                        } else {
                                            var77 = false;
                                        }
                                    }
                                    if (!var77) {
                                        if (owner6._level == null) {
                                            var536 = null;
                                        } else {
                                            var536 = owner6._level.map;
                                        }
                                        var538 = cast(null, Int);
                                        wid11 = var536.wid;
                                        var541 = var68 + var447 * var536.wid;
                                        if (var541 >= var536.fastSpots.length) {
                                            var79 = false;
                                        } else {
                                            fastSpots4 = cast var536.fastSpots;
                                            var546 = var536.fastSpots[var541];
                                            if (var546 != null) {
                                                if (var538 > 31) {
                                                    var550 = var546.high;
                                                } else {
                                                    var550 = var546.low;
                                                }
                                                var79 = var550 & 1 << var538 != 0;
                                            } else {
                                                var79 = false;
                                            }
                                        }
                                    } else {
                                        var79 = true;
                                    }
                                    if (!var79) {
                                        var446 = false;
                                        break;
                                    }
                                    var556 = var445 - var441;
                                    var445 = var556;
                                    if (var556 < 0) {
                                        var68 += var69;
                                        var445 += var438;
                                    }
                                }
                            } else {
                                var562 = var49 + 1;
                                for (var563 in var212...var562) {
                                    if (owner6._level == null) {
                                        var565 = null;
                                    } else {
                                        var565 = owner6._level.map;
                                    }
                                    if (var563 >= 0 && var563 < var565.wid && var68 >= 0 && var68 < var565.hei) {
                                        if (var563 >= 0 && var563 < var565.wid && var68 >= 0 && var68 < var565.hei) {
                                            wid12 = var565.wid;
                                            var587 = var565.collisions[var563 + var68 * var565.wid] & 1 != 0;
                                        } else {
                                            var587 = true;
                                        }
                                        if (var587) {
                                            wid13 = var565.wid;
                                            if (var565.collisions[var563 + var68 * var565.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner6._level == null) {
                                                        var601 = null;
                                                    } else {
                                                        var601 = owner6._level.map;
                                                    }
                                                    if (var563 >= 0 && var563 < var601.wid && var68 >= 0 && var68 < var601.hei) {
                                                        if (var601.collisions[var563 + var68 * var601.wid] & 8 != 0) {
                                                            if (var563 < 0 || var563 >= var601.wid || var68 + 1 < 0 || var68 + 1 >= var601.hei || var601.collisions[var563 + (var68 + 1) * var601.wid] & 1 != 0) {
                                                                var656 = var563 >= 0 && var563 < var601.wid && var68 - 1 >= 0 && var68 - 1 < var601.hei && var601.collisions[var563 + (var68 - 1) * var601.wid] & 512 != 0;
                                                            } else {
                                                                var656 = true;
                                                            }
                                                        } else {
                                                            var656 = false;
                                                        }
                                                    } else {
                                                        var656 = false;
                                                    }
                                                } else {
                                                    var656 = false;
                                                }
                                            } else {
                                                var656 = true;
                                            }
                                        } else {
                                            var656 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner6._level == null) {
                                                var601 = null;
                                            } else {
                                                var601 = owner6._level.map;
                                            }
                                            if (var563 >= 0 && var563 < var601.wid && var68 >= 0 && var68 < var601.hei) {
                                                if (var601.collisions[var563 + var68 * var601.wid] & 8 != 0) {
                                                    if (var563 < 0 || var563 >= var601.wid || var68 + 1 < 0 || var68 + 1 >= var601.hei || var601.collisions[var563 + (var68 + 1) * var601.wid] & 1 != 0) {
                                                        var656 = var563 >= 0 && var563 < var601.wid && var68 - 1 >= 0 && var68 - 1 < var601.hei && var601.collisions[var563 + (var68 - 1) * var601.wid] & 512 != 0;
                                                    } else {
                                                        var656 = true;
                                                    }
                                                } else {
                                                    var656 = false;
                                                }
                                            } else {
                                                var656 = false;
                                            }
                                        } else {
                                            var656 = false;
                                        }
                                    }
                                    if (!var656) {
                                        if (owner6._level == null) {
                                            var658 = null;
                                        } else {
                                            var658 = owner6._level.map;
                                        }
                                        var660 = cast(null, Int);
                                        wid14 = var658.wid;
                                        var663 = var563 + var68 * var658.wid;
                                        if (var663 >= var658.fastSpots.length) {
                                            var666 = false;
                                        } else {
                                            fastSpots5 = cast var658.fastSpots;
                                            var669 = var658.fastSpots[var663];
                                            if (var669 != null) {
                                                if (var660 > 31) {
                                                    var673 = var669.high;
                                                } else {
                                                    var673 = var669.low;
                                                }
                                                var666 = var673 & 1 << var660 != 0;
                                            } else {
                                                var666 = false;
                                            }
                                        }
                                    } else {
                                        var666 = true;
                                    }
                                    if (!var666) {
                                        var446 = false;
                                        break;
                                    }
                                    var679 = var445 - var441;
                                    var445 = var679;
                                    if (var679 < 0) {
                                        var68 += var69;
                                        var445 += var438;
                                    }
                                }
                            }
                            var167 = var446;
                        }
                    } else {
                        var683 = var176;
                        var684 = var189;
                        var685 = var198;
                        var686 = var211;
                        if (false) {
                            var80 = owner6.isPositionEmptyWithoutOneWay;
                        } else {
                            var80 = owner6.isPositionEmpty;
                        }
                        if (var80(var176, var189) && var80(var198, var211)) {
                            var690 = var211 - var189;
                            var691 = var198 - var176;
                            var693 = (var690 < 0 ? -var690 : var690);
                            var695 = (var691 < 0 ? -var691 : var691);
                            var696 = var693 > var695;
                            if (var693 > var695) {
                                var683 = var189;
                                var684 = var176;
                                var685 = var211;
                                var686 = var198;
                            }
                            if (var685 < var683) {
                                var697 = var683;
                                var683 = var685;
                                var685 = var697;
                                var698 = var684;
                                var684 = var686;
                                var686 = var698;
                            }
                            var699 = var685 - var683;
                            var700 = var686 - var684;
                            var704 = Math.floor((var686 - var684 < 0 ? -var700 : var700));
                            var708 = Math.floor(var699 / 2.0);
                            var709 = var684;
                            var710 = (var684 < var686 ? 1 : -1);
                            var711 = true;
                            if (var696) {
                                var714 = var685 + 1;
                                for (var715 in var683...var714) {
                                    if (!var80(var709, var715)) {
                                        var711 = false;
                                        break;
                                    }
                                    var718 = var708 - var704;
                                    var708 = var718;
                                    if (var718 < 0) {
                                        var709 += var710;
                                        var708 += var699;
                                    }
                                }
                            } else {
                                var724 = var685 + 1;
                                for (var725 in var683...var724) {
                                    if (!var80(var725, var709)) {
                                        var711 = false;
                                        break;
                                    }
                                    var728 = var708 - var704;
                                    var708 = var728;
                                    if (var728 < 0) {
                                        var709 += var710;
                                        var708 += var699;
                                    }
                                }
                            }
                            var167 = var711;
                        } else {
                            var167 = false;
                        }
                    }
                }
            } else {
                var167 = false;
            }
            if (var167) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.dmgType = DamageType.Electricity;
                a.addTag(14);
                a.setTag(2, crit);
                a.addTag(7);
                a.addTag(12);
                tool.atk.AttackUtils.hit(a, e1);
                var d: Float = e1.distToCeilCase(null);
                if (d <= 16.0) {
                    owner7 = this.owner;
                    fx2 = this.owner._level.fx;
                    e1Cx7 = e1.cx;
                    e1Cx8 = e1.cx;
                    e1Xr3 = e1.xr;
                    var745 = e1Cx8 + e1.xr;
                    e1Cy7 = e1.cy;
                    e1Cy8 = e1.cy;
                    e1Yr3 = e1.yr;
                    var751 = e1Cy8 + e1.yr;
                    e1Cx9 = e1.cx;
                    e1Cx10 = e1.cx;
                    e1Xr4 = e1.xr;
                    var760 = e1Cx10 + e1.xr;
                    e1Cy9 = e1.cy;
                    e1Cy10 = e1.cy;
                    e1Yr4 = e1.yr;
                    fx2.ceilLightningBolt(var745 * 24.0, var751 * 24.0 - d * 24.0, var760 * 24.0, (e1Cy10 + e1.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
                }
                if (a.isSuccess()) {
                    owner8 = this.owner;
                    if (e1 == null) {
                        var782 = owner8.dir;
                    } else {
                        cx6 = owner8.cx;
                        cx7 = owner8.cx;
                        xr4 = owner8.xr;
                        var786 = cx7 + owner8.xr;
                        e1Cx11 = e1.cx;
                        e1Cx12 = e1.cx;
                        e1Xr5 = e1.xr;
                        var782 = ((e1Cx12 + e1.xr) * 24.0 < var786 * 24.0 ? -1 : 1);
                    }
                    curSkillInf2 = super.get_curSkillInf();
                    props3 = curSkillInf2.props;
                    var806 = var782 * cast(curSkillInf2.props.bump, Float) * (0.8 + Math.random() * 0.3999999999999999);
                    random2 = Math.random();
                    e1.bump(var806, -(0.2 + random2 * 0.09999999999999998), null);
                    f = e1.getDiminishingFactor(44, 5, 15, null);
                    if (f > 0.0) {
                        curSkillInf3 = super.get_curSkillInf();
                        props4 = curSkillInf3.props;
                        e1.setAffectS(8, f * cast(curSkillInf3.props.duration2, Float), 0.0, null);
                    }
                    if (e1.life <= 0) {
                        areaEffectHasKilled = true;
                    }
                }
            }
        }
        if (areaEffectHasKilled) {
            this.tryTriggerBonusAreaEffect(crit);
        }
    }

    public override function counterGrenade(source: en.Grenade): Void {
        super.counterGrenade(source);
        this.areaEffect(null, true);
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var var65: Entity;
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var e: Entity = sourceAtk.source;
            var d: Float = e.distToCeilCase(null);
            if (d <= 16.0) {
                this.owner._level.fx.ceilLightningBolt((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - d * 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
            }
        }
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var65 = sourceAtk.source;
        } else {
            var65 = null;
        }
        this.areaEffect(var65, fullParry);
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        if (sourceAtk.source.life <= 0) {
            this.tryTriggerBonusAreaEffect(fullParry);
        }
    }

    public function tryTriggerBonusAreaEffect(crit: Bool): Void {
        if (this.item.hasAffix("PunishCombo") && !this.hasTriggeredBonusAreaThisFrame) {
            this.owner.delayer.addS(null, () -> this.areaEffect(null, crit), 0.1);
            this.hasTriggeredBonusAreaThisFrame = true;
        }
    }
}
