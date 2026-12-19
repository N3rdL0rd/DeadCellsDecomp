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
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.radiusExplosion((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, cast(super.get_curSkillInf().props.range, Float), 33023);
        var areaEffectHasKilled: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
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
            var var31: Bool;
            if (e1 != excluded && e1.canBeHitBy(this.owner)) {
                var owner5: en.Hero = this.owner;
                var var106: Float;
                if (e1 == null) {
                    var106 = 99999.0;
                } else {
                    var var108: Float;
                    if (e1 == null) {
                        var108 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = owner5.cx;
                        var cx3: Float;
                        cx3 = owner5.cx;
                        var xr2: Float;
                        xr2 = owner5.xr;
                        var var112: Float;
                        var112 = cx3 + owner5.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var116: Float;
                        var116 = var112 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = owner5.cy;
                        var cy3: Float;
                        cy3 = owner5.cy;
                        var yr2: Float;
                        yr2 = owner5.yr;
                        var var120: Float;
                        var120 = cy3 + owner5.yr;
                        var hei2: Float;
                        hei2 = owner5.hei;
                        var var122: Float;
                        var122 = var120 - 0.020833333333333332 * owner5.hei;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var e1Cy3: Float;
                        e1Cy3 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var126: Float;
                        var126 = e1Cy3 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var128: Float;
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
            var var167: Bool;
            if (var31) {
                var owner6: en.Hero = this.owner;
                var var38: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var38 = false;
                } else {
                    var var36: LevelMap;
                    if (owner6._level == null) {
                        var36 = null;
                    } else {
                        var36 = owner6._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var36.wid && e1Cy >= 0 && e1Cy < var36.hei) {
                        var wid2: Int;
                        wid2 = var36.wid;
                        var38 = var36.collisions[e1Cx3 + e1Cy * var36.wid] & 1 != 0;
                    } else {
                        var38 = true;
                    }
                }
                if (var38) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var157: Int;
                    var157 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var167 = owner6.sightCheckCase(var157, e1.cy, false, null) || owner6.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner6.cx;
                    var cx5: Float;
                    cx5 = owner6.cx;
                    var xr3: Float;
                    xr3 = owner6.xr;
                    var var176: Int;
                    var176 = Std.int((cx5 + owner6.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner6.cy;
                    var cy5: Float;
                    cy5 = owner6.cy;
                    var yr3: Float;
                    yr3 = owner6.yr;
                    var var182: Float;
                    var182 = (cy5 + owner6.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner6.hei;
                    var var189: Int;
                    var189 = Std.int((var182 - owner6.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var198: Int;
                    var198 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var204: Float;
                    var204 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var211: Int;
                    var211 = Std.int((var204 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var212: Int;
                        var212 = var176;
                        var var48: Int;
                        var48 = var189;
                        var var49: Int;
                        var49 = var198;
                        var var50: Int;
                        var50 = var211;
                        var var214: LevelMap;
                        if (owner6._level == null) {
                            var214 = null;
                        } else {
                            var214 = owner6._level.map;
                        }
                        var var41: LevelMap;
                        var var56: Bool;
                        if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                            var var233: Bool;
                            if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                                var wid3: Int;
                                wid3 = var214.wid;
                                var233 = var214.collisions[var176 + var189 * var214.wid] & 1 != 0;
                            } else {
                                var233 = true;
                            }
                            if (var233) {
                                var wid5: Int;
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
                        var var59: Bool;
                        if (!var56) {
                            var var300: LevelMap;
                            if (owner6._level == null) {
                                var300 = null;
                            } else {
                                var300 = owner6._level.map;
                            }
                            var var302: Int;
                            var302 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var300.wid;
                            var var305: Int;
                            var305 = var176 + var189 * var300.wid;
                            if (var305 >= var300.fastSpots.length) {
                                var59 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var300.fastSpots;
                                var var60: SpotFlags;
                                var60 = var300.fastSpots[var305];
                                if (var60 != null) {
                                    var var310: Int;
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
                        var var426: Bool;
                        if (var59) {
                            var var316: LevelMap;
                            if (owner6._level == null) {
                                var316 = null;
                            } else {
                                var316 = owner6._level.map;
                            }
                            var var54: LevelMap;
                            var var63: Bool;
                            if (var198 >= 0 && var198 < var316.wid && var211 >= 0 && var211 < var316.hei) {
                                var var338: Bool;
                                if (var198 >= 0 && var198 < var316.wid && var211 >= 0 && var211 < var316.hei) {
                                    var wid7: Int;
                                    wid7 = var316.wid;
                                    var338 = var316.collisions[var198 + var211 * var316.wid] & 1 != 0;
                                } else {
                                    var338 = true;
                                }
                                if (var338) {
                                    var wid8: Int;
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
                            var var64: Bool;
                            if (!var63) {
                                var var407: LevelMap;
                                if (owner6._level == null) {
                                    var407 = null;
                                } else {
                                    var407 = owner6._level.map;
                                }
                                var var409: Int;
                                var409 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var407.wid;
                                var var412: Int;
                                var412 = var198 + var211 * var407.wid;
                                if (var412 >= var407.fastSpots.length) {
                                    var64 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var407.fastSpots;
                                    var var417: SpotFlags;
                                    var417 = var407.fastSpots[var412];
                                    if (var417 != null) {
                                        var var421: Int;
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
                            var var429: Int;
                            var429 = var211 - var189;
                            var var430: Int;
                            var430 = var198 - var176;
                            var var432: Int;
                            var432 = (var429 < 0 ? -var429 : var429);
                            var var434: Int;
                            var434 = (var430 < 0 ? -var430 : var430);
                            var var435: Bool;
                            var435 = var432 > var434;
                            if (var432 > var434) {
                                var212 = var189;
                                var48 = var176;
                                var49 = var211;
                                var50 = var198;
                            }
                            if (var49 < var212) {
                                var var436: Int;
                                var436 = var212;
                                var212 = var49;
                                var49 = var436;
                                var var437: Int;
                                var437 = var48;
                                var48 = var50;
                                var50 = var437;
                            }
                            var var438: Int;
                            var438 = var49 - var212;
                            var var439: Int;
                            var439 = var50 - var48;
                            var var441: Int;
                            var441 = Math.floor((var50 - var48 < 0 ? -var439 : var439));
                            var var445: Int;
                            var445 = Math.floor(var438 / 2.0);
                            var var68: Int;
                            var68 = var48;
                            var var69: Int;
                            var69 = (var48 < var50 ? 1 : -1);
                            var var446: Bool;
                            var446 = true;
                            if (var435) {
                                var var71: Int;
                                var71 = var49 + 1;
                                for (var447 in var212...var71) {
                                    var var449: LevelMap;
                                    if (owner6._level == null) {
                                        var449 = null;
                                    } else {
                                        var449 = owner6._level.map;
                                    }
                                    var var482: LevelMap;
                                    var var77: Bool;
                                    if (var68 >= 0 && var68 < var449.wid && var447 >= 0 && var447 < var449.hei) {
                                        var var468: Bool;
                                        if (var68 >= 0 && var68 < var449.wid && var447 >= 0 && var447 < var449.hei) {
                                            var wid4: Int;
                                            wid4 = var449.wid;
                                            var468 = var449.collisions[var68 + var447 * var449.wid] & 1 != 0;
                                        } else {
                                            var468 = true;
                                        }
                                        if (var468) {
                                            var wid10: Int;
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
                                    var var79: Bool;
                                    if (!var77) {
                                        var var536: LevelMap;
                                        if (owner6._level == null) {
                                            var536 = null;
                                        } else {
                                            var536 = owner6._level.map;
                                        }
                                        var var538: Int;
                                        var538 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var536.wid;
                                        var var541: Int;
                                        var541 = var68 + var447 * var536.wid;
                                        if (var541 >= var536.fastSpots.length) {
                                            var79 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var536.fastSpots;
                                            var var546: SpotFlags;
                                            var546 = var536.fastSpots[var541];
                                            if (var546 != null) {
                                                var var550: Int;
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
                                    var var556: Int;
                                    var556 = var445 - var441;
                                    var445 = var556;
                                    if (var556 < 0) {
                                        var68 += var69;
                                        var445 += var438;
                                    }
                                }
                            } else {
                                var var562: Int;
                                var562 = var49 + 1;
                                for (var563 in var212...var562) {
                                    var var565: LevelMap;
                                    if (owner6._level == null) {
                                        var565 = null;
                                    } else {
                                        var565 = owner6._level.map;
                                    }
                                    var var601: LevelMap;
                                    var var656: Bool;
                                    if (var563 >= 0 && var563 < var565.wid && var68 >= 0 && var68 < var565.hei) {
                                        var var587: Bool;
                                        if (var563 >= 0 && var563 < var565.wid && var68 >= 0 && var68 < var565.hei) {
                                            var wid12: Int;
                                            wid12 = var565.wid;
                                            var587 = var565.collisions[var563 + var68 * var565.wid] & 1 != 0;
                                        } else {
                                            var587 = true;
                                        }
                                        if (var587) {
                                            var wid13: Int;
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
                                    var var666: Bool;
                                    if (!var656) {
                                        var var658: LevelMap;
                                        if (owner6._level == null) {
                                            var658 = null;
                                        } else {
                                            var658 = owner6._level.map;
                                        }
                                        var var660: Int;
                                        var660 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var658.wid;
                                        var var663: Int;
                                        var663 = var563 + var68 * var658.wid;
                                        if (var663 >= var658.fastSpots.length) {
                                            var666 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var658.fastSpots;
                                            var var669: SpotFlags;
                                            var669 = var658.fastSpots[var663];
                                            if (var669 != null) {
                                                var var673: Int;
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
                                    var var679: Int;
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
                        var var683: Int;
                        var683 = var176;
                        var var684: Int;
                        var684 = var189;
                        var var685: Int;
                        var685 = var198;
                        var var686: Int;
                        var686 = var211;
                        var var80: ((Int, Int) -> Bool);
                        if (false) {
                            var80 = owner6.isPositionEmptyWithoutOneWay;
                        } else {
                            var80 = owner6.isPositionEmpty;
                        }
                        if (var80(var176, var189) && var80(var198, var211)) {
                            var var690: Int;
                            var690 = var211 - var189;
                            var var691: Int;
                            var691 = var198 - var176;
                            var var693: Int;
                            var693 = (var690 < 0 ? -var690 : var690);
                            var var695: Int;
                            var695 = (var691 < 0 ? -var691 : var691);
                            var var696: Bool;
                            var696 = var693 > var695;
                            if (var693 > var695) {
                                var683 = var189;
                                var684 = var176;
                                var685 = var211;
                                var686 = var198;
                            }
                            if (var685 < var683) {
                                var var697: Int;
                                var697 = var683;
                                var683 = var685;
                                var685 = var697;
                                var var698: Int;
                                var698 = var684;
                                var684 = var686;
                                var686 = var698;
                            }
                            var var699: Int;
                            var699 = var685 - var683;
                            var var700: Int;
                            var700 = var686 - var684;
                            var var704: Int;
                            var704 = Math.floor((var686 - var684 < 0 ? -var700 : var700));
                            var var708: Int;
                            var708 = Math.floor(var699 / 2.0);
                            var var709: Int;
                            var709 = var684;
                            var var710: Int;
                            var710 = (var684 < var686 ? 1 : -1);
                            var var711: Bool;
                            var711 = true;
                            if (var696) {
                                var var714: Int;
                                var714 = var685 + 1;
                                for (var715 in var683...var714) {
                                    if (!var80(var709, var715)) {
                                        var711 = false;
                                        break;
                                    }
                                    var var718: Int;
                                    var718 = var708 - var704;
                                    var708 = var718;
                                    if (var718 < 0) {
                                        var709 += var710;
                                        var708 += var699;
                                    }
                                }
                            } else {
                                var var724: Int;
                                var724 = var685 + 1;
                                for (var725 in var683...var724) {
                                    if (!var80(var725, var709)) {
                                        var711 = false;
                                        break;
                                    }
                                    var var728: Int;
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
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr3: Float;
                    e1Xr3 = e1.xr;
                    var var745: Float;
                    var745 = e1Cx8 + e1.xr;
                    var e1Cy7: Int;
                    e1Cy7 = e1.cy;
                    var e1Cy8: Float;
                    e1Cy8 = e1.cy;
                    var e1Yr3: Float;
                    e1Yr3 = e1.yr;
                    var var751: Float;
                    var751 = e1Cy8 + e1.yr;
                    var e1Cx9: Int;
                    e1Cx9 = e1.cx;
                    var e1Cx10: Float;
                    e1Cx10 = e1.cx;
                    var e1Xr4: Float;
                    e1Xr4 = e1.xr;
                    var var760: Float;
                    var760 = e1Cx10 + e1.xr;
                    var e1Cy9: Int;
                    e1Cy9 = e1.cy;
                    var e1Cy10: Float;
                    e1Cy10 = e1.cy;
                    var e1Yr4: Float;
                    e1Yr4 = e1.yr;
                    fx2.ceilLightningBolt(var745 * 24.0, var751 * 24.0 - d * 24.0, var760 * 24.0, (e1Cy10 + e1.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
                }
                if (a.isSuccess()) {
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var var782: Int;
                    if (e1 == null) {
                        var782 = owner8.dir;
                    } else {
                        var cx6: Int;
                        cx6 = owner8.cx;
                        var cx7: Float;
                        cx7 = owner8.cx;
                        var xr4: Float;
                        xr4 = owner8.xr;
                        var var786: Float;
                        var786 = cx7 + owner8.xr;
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e1.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e1.xr;
                        var782 = ((e1Cx12 + e1.xr) * 24.0 < var786 * 24.0 ? -1 : 1);
                    }
                    var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf2 = super.get_curSkillInf();
                    var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props3 = curSkillInf2.props;
                    var var806: Float;
                    var806 = var782 * cast(curSkillInf2.props.bump, Float) * (0.8 + Math.random() * 0.3999999999999999);
                    var random2: Float;
                    random2 = Math.random();
                    e1.bump(var806, -(0.2 + random2 * 0.09999999999999998), null);
                    var f: Float;
                    f = e1.getDiminishingFactor(44, 5, 15, null);
                    if (f > 0.0) {
                        var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                        curSkillInf3 = super.get_curSkillInf();
                        var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                        props4 = curSkillInf3.props;
                        e1.setAffectS(8, f * cast(curSkillInf3.props.duration2, Float));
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
        super.onShieldBlock(sourceAtk, fullParry);
        if (sourceAtk != null && (sourceAtk.hasTag(18) || sourceAtk.source != null && sourceAtk.carrier == null && !sourceAtk.hasTag(14) && !sourceAtk.hasTag(29))) {
            var e: Entity = sourceAtk.source;
            var d: Float = e.distToCeilCase(null);
            if (d <= 16.0) {
                this.owner._level.fx.ceilLightningBolt((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - d * 24.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, 0.5 + Math.random() * 0.5, 33023, 8214950, 0.66, true, null);
            }
        }
        var var65: Entity;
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
