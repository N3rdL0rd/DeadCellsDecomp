// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_23352 {
    Ctx(arg0: en.Bullet, arg1: tool.weap.bow.ExplosiveCrossBow);
}

class ExplosiveCrossBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 37.599999999999994);
    }

    public override function get_shootX(): Float {
        return this.owner.get_shootX() + (this.owner.affects[0].length > 0 ? 4 : 0);
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 20.0, r, 14768158, null);
    }

    public function explode(b: en.Bullet, te: Entity): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        super.playHitSfx(null, null, false, null, null);
        this.owner._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0 * cast(super.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        var a: tool.atk.AttackData;
        if (te != null) {
            a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.carrier = b;
            a.addTag(2);
            tool.atk.AttackUtils.hit(a, te);
            if (Std.is(te, en.Mob)) {
                var var110: Int;
                if (te == null) {
                    var110 = b.dir;
                } else {
                    var110 = ((te.cx + te.xr) * 24.0 < (b.cx + b.xr) * 24.0 ? -1 : 1);
                }
                var var127: Float;
                var127 = Math.random() * 0.19999999999999996;
                var var134: Float;
                var134 = var110 * (0.4 + var127) * cast(super.get_curSkillInf().props.bump, Float);
                var var139: Float;
                var139 = 0.1 + Math.random() * 0.1;
                var propsBump: Float;
                propsBump = cast(super.get_curSkillInf().props.bump, Float);
                te.bump(var134, -var139 * propsBump, null);
            }
            if (a.isSuccess()) {
                te.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * te.getDiminishingFactor(26, 1, 2, null));
            }
        }
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var159: tool.Team = owner2._team;
            e = var159.opponentsIterator.reset(var159);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var40: Bool;
            if (e1 != te && e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var var168: Float;
                if (e1 == null) {
                    var168 = 99999.0;
                } else {
                    var var170: Float;
                    if (e1 == null) {
                        var170 = 99999.0;
                    } else {
                        var bCx: Int;
                        bCx = b.cx;
                        var bCx2: Float;
                        bCx2 = b.cx;
                        var bXr: Float;
                        bXr = b.xr;
                        var var174: Float;
                        var174 = bCx2 + b.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var178: Float;
                        var178 = var174 - (e1Cx2 + e1.xr);
                        var bCy: Int;
                        bCy = b.cy;
                        var bCy2: Float;
                        bCy2 = b.cy;
                        var bYr: Float;
                        bYr = b.yr;
                        var var182: Float;
                        var182 = bCy2 + b.yr;
                        var bHei: Float;
                        bHei = b.hei;
                        var var184: Float;
                        var184 = var182 - 0.020833333333333332 * b.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var188: Float;
                        var188 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var190: Float;
                        var190 = var188 - 0.020833333333333332 * e1.hei;
                        var170 = var178 * var178 + (var184 - var190) * (var184 - var190);
                    }
                    var168 = Math.sqrt(var170);
                }
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
                var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = curSkillInf.props;
                var40 = var168 <= cast(curSkillInf.props.range, Float);
            } else {
                var40 = false;
            }
            var var232: Bool;
            if (var40) {
                var var46: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var46 = false;
                } else {
                    var var45: LevelMap;
                    if (b._level == null) {
                        var45 = null;
                    } else {
                        var45 = b._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var45.wid && e1Cy3 >= 0 && e1Cy3 < var45.hei) {
                        var wid2: Int;
                        wid2 = var45.wid;
                        var46 = var45.collisions[e1Cx3 + e1Cy3 * var45.wid] & 1 != 0;
                    } else {
                        var46 = true;
                    }
                }
                if (var46) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var221: Int;
                    var221 = e1.cx - 1;
                    var e1Cy4: Int;
                    e1Cy4 = e1.cy;
                    var232 = b.sightCheckCase(var221, e1.cy, false, null) || b.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var bCx3: Int;
                    bCx3 = b.cx;
                    var bCx4: Float;
                    bCx4 = b.cx;
                    var bXr2: Float;
                    bXr2 = b.xr;
                    var var241: Int;
                    var241 = Std.int((bCx4 + b.xr) * 24.0 / 24.0);
                    var bCy3: Int;
                    bCy3 = b.cy;
                    var bCy4: Float;
                    bCy4 = b.cy;
                    var bYr2: Float;
                    bYr2 = b.yr;
                    var var247: Float;
                    var247 = (bCy4 + b.yr) * 24.0;
                    var bHei2: Float;
                    bHei2 = b.hei;
                    var var254: Int;
                    var254 = Std.int((var247 - b.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var263: Int;
                    var263 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var269: Float;
                    var269 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var var276: Int;
                    var276 = Std.int((var269 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var277: Int;
                        var277 = var241;
                        var var53: Int;
                        var53 = var254;
                        var var54: Int;
                        var54 = var263;
                        var var55: Int;
                        var55 = var276;
                        var var279: LevelMap;
                        if (b._level == null) {
                            var279 = null;
                        } else {
                            var279 = b._level.map;
                        }
                        var var47: LevelMap;
                        var var61: Bool;
                        if (var241 >= 0 && var241 < var279.wid && var254 >= 0 && var254 < var279.hei) {
                            var var298: Bool;
                            if (var241 >= 0 && var241 < var279.wid && var254 >= 0 && var254 < var279.hei) {
                                var wid3: Int;
                                wid3 = var279.wid;
                                var298 = var279.collisions[var241 + var254 * var279.wid] & 1 != 0;
                            } else {
                                var298 = true;
                            }
                            if (var298) {
                                var wid5: Int;
                                wid5 = var279.wid;
                                if (var279.collisions[var241 + var254 * var279.wid] & 4 == 0) {
                                    if (false) {
                                        if (b._level == null) {
                                            var47 = null;
                                        } else {
                                            var47 = b._level.map;
                                        }
                                        if (var241 >= 0 && var241 < var47.wid && var254 >= 0 && var254 < var47.hei) {
                                            if (var47.collisions[var241 + var254 * var47.wid] & 8 != 0) {
                                                if (var241 < 0 || var241 >= var47.wid || var254 + 1 < 0 || var254 + 1 >= var47.hei || var47.collisions[var241 + (var254 + 1) * var47.wid] & 1 != 0) {
                                                    var61 = var241 >= 0 && var241 < var47.wid && var254 - 1 >= 0 && var254 - 1 < var47.hei && var47.collisions[var241 + (var254 - 1) * var47.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = true;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            if (false) {
                                if (b._level == null) {
                                    var47 = null;
                                } else {
                                    var47 = b._level.map;
                                }
                                if (var241 >= 0 && var241 < var47.wid && var254 >= 0 && var254 < var47.hei) {
                                    if (var47.collisions[var241 + var254 * var47.wid] & 8 != 0) {
                                        if (var241 < 0 || var241 >= var47.wid || var254 + 1 < 0 || var254 + 1 >= var47.hei || var47.collisions[var241 + (var254 + 1) * var47.wid] & 1 != 0) {
                                            var61 = var241 >= 0 && var241 < var47.wid && var254 - 1 >= 0 && var254 - 1 < var47.hei && var47.collisions[var241 + (var254 - 1) * var47.wid] & 512 != 0;
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = false;
                            }
                        }
                        var var64: Bool;
                        if (!var61) {
                            var var365: LevelMap;
                            if (b._level == null) {
                                var365 = null;
                            } else {
                                var365 = b._level.map;
                            }
                            var var367: Int;
                            var367 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var365.wid;
                            var var370: Int;
                            var370 = var241 + var254 * var365.wid;
                            if (var370 >= var365.fastSpots.length) {
                                var64 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var365.fastSpots;
                                var var65: SpotFlags;
                                var65 = var365.fastSpots[var370];
                                if (var65 != null) {
                                    var var375: Int;
                                    if (var367 > 31) {
                                        var375 = var65.high;
                                    } else {
                                        var375 = var65.low;
                                    }
                                    var64 = var375 & 1 << var367 != 0;
                                } else {
                                    var64 = false;
                                }
                            }
                        } else {
                            var64 = true;
                        }
                        var var491: Bool;
                        if (var64) {
                            var var381: LevelMap;
                            if (b._level == null) {
                                var381 = null;
                            } else {
                                var381 = b._level.map;
                            }
                            var var59: LevelMap;
                            var var67: Bool;
                            if (var263 >= 0 && var263 < var381.wid && var276 >= 0 && var276 < var381.hei) {
                                var var403: Bool;
                                if (var263 >= 0 && var263 < var381.wid && var276 >= 0 && var276 < var381.hei) {
                                    var wid7: Int;
                                    wid7 = var381.wid;
                                    var403 = var381.collisions[var263 + var276 * var381.wid] & 1 != 0;
                                } else {
                                    var403 = true;
                                }
                                if (var403) {
                                    var wid8: Int;
                                    wid8 = var381.wid;
                                    if (var381.collisions[var263 + var276 * var381.wid] & 4 == 0) {
                                        if (false) {
                                            if (b._level == null) {
                                                var59 = null;
                                            } else {
                                                var59 = b._level.map;
                                            }
                                            if (var263 >= 0 && var263 < var59.wid && var276 >= 0 && var276 < var59.hei) {
                                                if (var59.collisions[var263 + var276 * var59.wid] & 8 != 0) {
                                                    if (var263 < 0 || var263 >= var59.wid || var276 + 1 < 0 || var276 + 1 >= var59.hei || var59.collisions[var263 + (var276 + 1) * var59.wid] & 1 != 0) {
                                                        var67 = var263 >= 0 && var263 < var59.wid && var276 - 1 >= 0 && var276 - 1 < var59.hei && var59.collisions[var263 + (var276 - 1) * var59.wid] & 512 != 0;
                                                    } else {
                                                        var67 = true;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                } else {
                                    var67 = true;
                                }
                            } else {
                                if (false) {
                                    if (b._level == null) {
                                        var59 = null;
                                    } else {
                                        var59 = b._level.map;
                                    }
                                    if (var263 >= 0 && var263 < var59.wid && var276 >= 0 && var276 < var59.hei) {
                                        if (var59.collisions[var263 + var276 * var59.wid] & 8 != 0) {
                                            if (var263 < 0 || var263 >= var59.wid || var276 + 1 < 0 || var276 + 1 >= var59.hei || var59.collisions[var263 + (var276 + 1) * var59.wid] & 1 != 0) {
                                                var67 = var263 >= 0 && var263 < var59.wid && var276 - 1 >= 0 && var276 - 1 < var59.hei && var59.collisions[var263 + (var276 - 1) * var59.wid] & 512 != 0;
                                            } else {
                                                var67 = true;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = false;
                                }
                            }
                            var var68: Bool;
                            if (!var67) {
                                var var472: LevelMap;
                                if (b._level == null) {
                                    var472 = null;
                                } else {
                                    var472 = b._level.map;
                                }
                                var var474: Int;
                                var474 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var472.wid;
                                var var477: Int;
                                var477 = var263 + var276 * var472.wid;
                                if (var477 >= var472.fastSpots.length) {
                                    var68 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var472.fastSpots;
                                    var var482: SpotFlags;
                                    var482 = var472.fastSpots[var477];
                                    if (var482 != null) {
                                        var var486: Int;
                                        if (var474 > 31) {
                                            var486 = var482.high;
                                        } else {
                                            var486 = var482.low;
                                        }
                                        var68 = var486 & 1 << var474 != 0;
                                    } else {
                                        var68 = false;
                                    }
                                }
                            } else {
                                var68 = true;
                            }
                            var491 = !var68;
                        } else {
                            var491 = true;
                        }
                        if (var491) {
                            var232 = false;
                        } else {
                            var var494: Int;
                            var494 = var276 - var254;
                            var var495: Int;
                            var495 = var263 - var241;
                            var var497: Int;
                            var497 = (var494 < 0 ? -var494 : var494);
                            var var499: Int;
                            var499 = (var495 < 0 ? -var495 : var495);
                            var var500: Bool;
                            var500 = var497 > var499;
                            if (var497 > var499) {
                                var277 = var254;
                                var53 = var241;
                                var54 = var276;
                                var55 = var263;
                            }
                            if (var54 < var277) {
                                var var501: Int;
                                var501 = var277;
                                var277 = var54;
                                var54 = var501;
                                var var502: Int;
                                var502 = var53;
                                var53 = var55;
                                var55 = var502;
                            }
                            var var503: Int;
                            var503 = var54 - var277;
                            var var504: Int;
                            var504 = var55 - var53;
                            var var506: Int;
                            var506 = Math.floor((var55 - var53 < 0 ? -var504 : var504));
                            var var510: Int;
                            var510 = Math.floor(var503 / 2.0);
                            var var72: Int;
                            var72 = var53;
                            var var73: Int;
                            var73 = (var53 < var55 ? 1 : -1);
                            var var511: Bool;
                            var511 = true;
                            if (var500) {
                                var var75: Int;
                                var75 = var54 + 1;
                                for (var512 in var277...var75) {
                                    var var514: LevelMap;
                                    if (b._level == null) {
                                        var514 = null;
                                    } else {
                                        var514 = b._level.map;
                                    }
                                    var var547: LevelMap;
                                    var var81: Bool;
                                    if (var72 >= 0 && var72 < var514.wid && var512 >= 0 && var512 < var514.hei) {
                                        var var533: Bool;
                                        if (var72 >= 0 && var72 < var514.wid && var512 >= 0 && var512 < var514.hei) {
                                            var wid4: Int;
                                            wid4 = var514.wid;
                                            var533 = var514.collisions[var72 + var512 * var514.wid] & 1 != 0;
                                        } else {
                                            var533 = true;
                                        }
                                        if (var533) {
                                            var wid10: Int;
                                            wid10 = var514.wid;
                                            if (var514.collisions[var72 + var512 * var514.wid] & 4 == 0) {
                                                if (false) {
                                                    if (b._level == null) {
                                                        var547 = null;
                                                    } else {
                                                        var547 = b._level.map;
                                                    }
                                                    if (var72 >= 0 && var72 < var547.wid && var512 >= 0 && var512 < var547.hei) {
                                                        if (var547.collisions[var72 + var512 * var547.wid] & 8 != 0) {
                                                            if (var72 < 0 || var72 >= var547.wid || var512 + 1 < 0 || var512 + 1 >= var547.hei || var547.collisions[var72 + (var512 + 1) * var547.wid] & 1 != 0) {
                                                                var81 = var72 >= 0 && var72 < var547.wid && var512 - 1 >= 0 && var512 - 1 < var547.hei && var547.collisions[var72 + (var512 - 1) * var547.wid] & 512 != 0;
                                                            } else {
                                                                var81 = true;
                                                            }
                                                        } else {
                                                            var81 = false;
                                                        }
                                                    } else {
                                                        var81 = false;
                                                    }
                                                } else {
                                                    var81 = false;
                                                }
                                            } else {
                                                var81 = true;
                                            }
                                        } else {
                                            var81 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (b._level == null) {
                                                var547 = null;
                                            } else {
                                                var547 = b._level.map;
                                            }
                                            if (var72 >= 0 && var72 < var547.wid && var512 >= 0 && var512 < var547.hei) {
                                                if (var547.collisions[var72 + var512 * var547.wid] & 8 != 0) {
                                                    if (var72 < 0 || var72 >= var547.wid || var512 + 1 < 0 || var512 + 1 >= var547.hei || var547.collisions[var72 + (var512 + 1) * var547.wid] & 1 != 0) {
                                                        var81 = var72 >= 0 && var72 < var547.wid && var512 - 1 >= 0 && var512 - 1 < var547.hei && var547.collisions[var72 + (var512 - 1) * var547.wid] & 512 != 0;
                                                    } else {
                                                        var81 = true;
                                                    }
                                                } else {
                                                    var81 = false;
                                                }
                                            } else {
                                                var81 = false;
                                            }
                                        } else {
                                            var81 = false;
                                        }
                                    }
                                    var var83: Bool;
                                    if (!var81) {
                                        var var601: LevelMap;
                                        if (b._level == null) {
                                            var601 = null;
                                        } else {
                                            var601 = b._level.map;
                                        }
                                        var var603: Int;
                                        var603 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var601.wid;
                                        var var606: Int;
                                        var606 = var72 + var512 * var601.wid;
                                        if (var606 >= var601.fastSpots.length) {
                                            var83 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var601.fastSpots;
                                            var var611: SpotFlags;
                                            var611 = var601.fastSpots[var606];
                                            if (var611 != null) {
                                                var var615: Int;
                                                if (var603 > 31) {
                                                    var615 = var611.high;
                                                } else {
                                                    var615 = var611.low;
                                                }
                                                var83 = var615 & 1 << var603 != 0;
                                            } else {
                                                var83 = false;
                                            }
                                        }
                                    } else {
                                        var83 = true;
                                    }
                                    if (!var83) {
                                        var511 = false;
                                        break;
                                    }
                                    var var621: Int;
                                    var621 = var510 - var506;
                                    var510 = var621;
                                    if (var621 < 0) {
                                        var72 += var73;
                                        var510 += var503;
                                    }
                                }
                            } else {
                                var var627: Int;
                                var627 = var54 + 1;
                                for (var628 in var277...var627) {
                                    var var630: LevelMap;
                                    if (b._level == null) {
                                        var630 = null;
                                    } else {
                                        var630 = b._level.map;
                                    }
                                    var var666: LevelMap;
                                    var var721: Bool;
                                    if (var628 >= 0 && var628 < var630.wid && var72 >= 0 && var72 < var630.hei) {
                                        var var652: Bool;
                                        if (var628 >= 0 && var628 < var630.wid && var72 >= 0 && var72 < var630.hei) {
                                            var wid12: Int;
                                            wid12 = var630.wid;
                                            var652 = var630.collisions[var628 + var72 * var630.wid] & 1 != 0;
                                        } else {
                                            var652 = true;
                                        }
                                        if (var652) {
                                            var wid13: Int;
                                            wid13 = var630.wid;
                                            if (var630.collisions[var628 + var72 * var630.wid] & 4 == 0) {
                                                if (false) {
                                                    if (b._level == null) {
                                                        var666 = null;
                                                    } else {
                                                        var666 = b._level.map;
                                                    }
                                                    if (var628 >= 0 && var628 < var666.wid && var72 >= 0 && var72 < var666.hei) {
                                                        if (var666.collisions[var628 + var72 * var666.wid] & 8 != 0) {
                                                            if (var628 < 0 || var628 >= var666.wid || var72 + 1 < 0 || var72 + 1 >= var666.hei || var666.collisions[var628 + (var72 + 1) * var666.wid] & 1 != 0) {
                                                                var721 = var628 >= 0 && var628 < var666.wid && var72 - 1 >= 0 && var72 - 1 < var666.hei && var666.collisions[var628 + (var72 - 1) * var666.wid] & 512 != 0;
                                                            } else {
                                                                var721 = true;
                                                            }
                                                        } else {
                                                            var721 = false;
                                                        }
                                                    } else {
                                                        var721 = false;
                                                    }
                                                } else {
                                                    var721 = false;
                                                }
                                            } else {
                                                var721 = true;
                                            }
                                        } else {
                                            var721 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (b._level == null) {
                                                var666 = null;
                                            } else {
                                                var666 = b._level.map;
                                            }
                                            if (var628 >= 0 && var628 < var666.wid && var72 >= 0 && var72 < var666.hei) {
                                                if (var666.collisions[var628 + var72 * var666.wid] & 8 != 0) {
                                                    if (var628 < 0 || var628 >= var666.wid || var72 + 1 < 0 || var72 + 1 >= var666.hei || var666.collisions[var628 + (var72 + 1) * var666.wid] & 1 != 0) {
                                                        var721 = var628 >= 0 && var628 < var666.wid && var72 - 1 >= 0 && var72 - 1 < var666.hei && var666.collisions[var628 + (var72 - 1) * var666.wid] & 512 != 0;
                                                    } else {
                                                        var721 = true;
                                                    }
                                                } else {
                                                    var721 = false;
                                                }
                                            } else {
                                                var721 = false;
                                            }
                                        } else {
                                            var721 = false;
                                        }
                                    }
                                    var var731: Bool;
                                    if (!var721) {
                                        var var723: LevelMap;
                                        if (b._level == null) {
                                            var723 = null;
                                        } else {
                                            var723 = b._level.map;
                                        }
                                        var var725: Int;
                                        var725 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var723.wid;
                                        var var728: Int;
                                        var728 = var628 + var72 * var723.wid;
                                        if (var728 >= var723.fastSpots.length) {
                                            var731 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var723.fastSpots;
                                            var var734: SpotFlags;
                                            var734 = var723.fastSpots[var728];
                                            if (var734 != null) {
                                                var var738: Int;
                                                if (var725 > 31) {
                                                    var738 = var734.high;
                                                } else {
                                                    var738 = var734.low;
                                                }
                                                var731 = var738 & 1 << var725 != 0;
                                            } else {
                                                var731 = false;
                                            }
                                        }
                                    } else {
                                        var731 = true;
                                    }
                                    if (!var731) {
                                        var511 = false;
                                        break;
                                    }
                                    var var744: Int;
                                    var744 = var510 - var506;
                                    var510 = var744;
                                    if (var744 < 0) {
                                        var72 += var73;
                                        var510 += var503;
                                    }
                                }
                            }
                            var232 = var511;
                        }
                    } else {
                        var var748: Int;
                        var748 = var241;
                        var var749: Int;
                        var749 = var254;
                        var var750: Int;
                        var750 = var263;
                        var var751: Int;
                        var751 = var276;
                        var var84: ((Int, Int) -> Bool);
                        if (false) {
                            var84 = b.isPositionEmptyWithoutOneWay;
                        } else {
                            var84 = b.isPositionEmpty;
                        }
                        if (var84(var241, var254) && var84(var263, var276)) {
                            var var755: Int;
                            var755 = var276 - var254;
                            var var756: Int;
                            var756 = var263 - var241;
                            var var758: Int;
                            var758 = (var755 < 0 ? -var755 : var755);
                            var var760: Int;
                            var760 = (var756 < 0 ? -var756 : var756);
                            var var761: Bool;
                            var761 = var758 > var760;
                            if (var758 > var760) {
                                var748 = var254;
                                var749 = var241;
                                var750 = var276;
                                var751 = var263;
                            }
                            if (var750 < var748) {
                                var var762: Int;
                                var762 = var748;
                                var748 = var750;
                                var750 = var762;
                                var var763: Int;
                                var763 = var749;
                                var749 = var751;
                                var751 = var763;
                            }
                            var var764: Int;
                            var764 = var750 - var748;
                            var var765: Int;
                            var765 = var751 - var749;
                            var var769: Int;
                            var769 = Math.floor((var751 - var749 < 0 ? -var765 : var765));
                            var var773: Int;
                            var773 = Math.floor(var764 / 2.0);
                            var var774: Int;
                            var774 = var749;
                            var var775: Int;
                            var775 = (var749 < var751 ? 1 : -1);
                            var var776: Bool;
                            var776 = true;
                            if (var761) {
                                var var779: Int;
                                var779 = var750 + 1;
                                for (var780 in var748...var779) {
                                    if (!var84(var774, var780)) {
                                        var776 = false;
                                        break;
                                    }
                                    var var783: Int;
                                    var783 = var773 - var769;
                                    var773 = var783;
                                    if (var783 < 0) {
                                        var774 += var775;
                                        var773 += var764;
                                    }
                                }
                            } else {
                                var var789: Int;
                                var789 = var750 + 1;
                                for (var790 in var748...var789) {
                                    if (!var84(var790, var774)) {
                                        var776 = false;
                                        break;
                                    }
                                    var var793: Int;
                                    var793 = var773 - var769;
                                    var773 = var793;
                                    if (var793 < 0) {
                                        var774 += var775;
                                        var773 += var764;
                                    }
                                }
                            }
                            var232 = var776;
                        } else {
                            var232 = false;
                        }
                    }
                }
            } else {
                var232 = false;
            }
            if (var232) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.carrier = b;
                var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
                var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = curSkillInf2.props;
                a.overrideBaseDamage(curSkillInf2.props.power2);
                tool.atk.AttackUtils.hit(a, e1);
                if (Std.is(e1, en.Mob)) {
                    var var804: Int;
                    if (e1 == null) {
                        var804 = b.dir;
                    } else {
                        var bCx5: Int;
                        bCx5 = b.cx;
                        var bCx6: Float;
                        bCx6 = b.cx;
                        var bXr3: Float;
                        bXr3 = b.xr;
                        var var808: Float;
                        var808 = bCx6 + b.xr;
                        var e1Cx7: Int;
                        e1Cx7 = e1.cx;
                        var e1Cx8: Float;
                        e1Cx8 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var804 = ((e1Cx8 + e1.xr) * 24.0 < var808 * 24.0 ? -1 : 1);
                    }
                    var var823: Float;
                    var823 = var804 * (0.4 + Math.random() * 0.19999999999999996);
                    var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf3 = super.get_curSkillInf();
                    var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props4 = curSkillInf3.props;
                    var var828: Float;
                    var828 = var823 * cast(curSkillInf3.props.bump, Float);
                    var var834: Float;
                    var834 = -(0.1 + Math.random() * 0.1);
                    var curSkillInf4: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf4 = super.get_curSkillInf();
                    var props5: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props5 = curSkillInf4.props;
                    e1.bump(var828, var834 * cast(curSkillInf4.props.bump, Float), null);
                }
                if (a.isSuccess()) {
                    var curSkillInf5: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf5 = super.get_curSkillInf();
                    var props6: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props6 = curSkillInf5.props;
                    e1.setAffectS(8, cast(curSkillInf5.props.duration2, Float) * e1.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.overrideBaseDamage(0);
        var var60: Null<Float> = cast 1;
        if (var60 == null) {
            var60 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var60, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "explosiveArrow") {
            bSpr.groupName = "explosiveArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var32: LibGroup;
            if (groupName2 == null) {
                var32 = lib3.currentGroup;
            } else {
                var32 = lib3.groups.get(groupName2);
            }
            bSpr.group = var32;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var95: LibGroup;
            if (groupName3 == null) {
                var95 = lib2.currentGroup;
            } else {
                var95 = lib2.groups.get(groupName3);
            }
            var var37: FrameData;
            if (var95 == null) {
                var37 = null;
            } else {
                var37 = var95.frames[0];
            }
            bSpr.frameData = var37;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        b.ammoSkin = "brokenExplosiveArrow";
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var137: Null<Float> = cast 2;
        if (var137 == null) {
            var137 = 1.0;
        }
        b.removeAllLights(true);
        var var143: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var137, Float), 5.0 * var143, 0.35);
        b.onBulletHit = (this_, e) -> {
        if (!this_.dontStopBullets) {
            this.explode(b, this_);
        }
        return;
    };
        b.onBlock = (__lam0: Bool) -> __anon_36321(__ClosureCtx_23352.Ctx(b, this), __lam0);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 33023, 48.0, 0.8, null, null);
    }

    public static function __anon_36321(byEnt: __ClosureCtx_23352, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_23352.Ctx(_, __param): __param; }).explode((switch (byEnt) { case __ClosureCtx_23352.Ctx(__param, _): __param; }), null);
    }
}
