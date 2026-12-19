// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class SnakeFang extends tool.Cooldown.Weapon {
    public var tpArea: tool.Area;
    public var tpSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.tpArea = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpArea.setRelativePos(this.owner, cast(this.itemInf.props.range, Float) * 24.0, 0.0);
        var loader = hxd.Res.get_loader();
        this.tpSfx = (cast loader.loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        this.owner.spr.get_anim().unsuspend();
        super.dynOnAttackAnim(s, cinf);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var var63: Float = ownerDir * propsBump;
        var var82: Int;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var66: Int = (var63 > 0.0 ? 1 : -1);
            var var74: Float = 0.5 + (owner2.dx + owner2.bdx + (var63 < 0.0 ? -var63 : var63)) * 5.0;
            var var76: Float;
            if (owner2.get_pf() == null) {
                var76 = 0.0;
            } else {
                var var80: Float;
                var80 = owner2.cx + owner2.xr;
                if (var66 == -1) {
                    var82 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var82 = pf.left + pf.wid - 1 + 1;
                }
                var var89: Float;
                var89 = var80 - var82;
                var76 = (var89 < 0.0 ? -var89 : var89);
            }
            if (var74 < var76) {
                owner2.bump(var63, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var var25: tool.Team.TeamIterator;
        if (owner3._team == null) {
            var25 = null;
        } else {
            var var94: tool.Team = owner3._team;
            var25 = var94.opponentsIterator.reset(var94);
        }
        var shortRangeOpponents: Array<Entity> = ([] : Array<Entity>);
        var var462: Float;
        var var520: Float;
        for (var31 in var25.toArray()) {
            var var33: tool.Area;
            if (this.areas != null) {
                var33 = this.areas[super.get_cycle()];
            } else {
                var33 = null;
            }
            var var108: Bool;
            if (var31.life > 0 && !var31.destroyed) {
                if (var31.useRectHitbox) {
                    if (var33.isCircle) {
                        var var111: Float;
                        if (var33.relativeTo == null) {
                            var111 = var33.x;
                        } else {
                            var relativeTo23: Entity;
                            relativeTo23 = var33.relativeTo;
                            var111 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                        }
                        var var38: Bool;
                        if (var111 >= (var31.cx + var31.xr) * 24.0 - var31.radius - var33.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var142: Float;
                            if (var33.relativeTo == null) {
                                var142 = var33.x;
                            } else {
                                var relativeTo24: Entity;
                                relativeTo24 = var33.relativeTo;
                                var142 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                            }
                            var38 = var142 < (var31.cx + var31.xr) * 24.0 + var31.radius + var33.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var38 = false;
                        }
                        var var39: Bool;
                        if (var38) {
                            var var174: Float;
                            if (var33.relativeTo == null) {
                                var174 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo25: Entity;
                                    relativeTo25 = var33.relativeTo;
                                    var174 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = var33.relativeTo;
                                    var174 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + var33.y;
                                }
                            }
                            var39 = var174 >= (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 - var31.hei * 0.5 - var33.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var39 = false;
                        }
                        if (var39) {
                            var var234: Float;
                            if (var33.relativeTo == null) {
                                var234 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo27: Entity;
                                    relativeTo27 = var33.relativeTo;
                                    var234 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = var33.relativeTo;
                                    var234 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + var33.y;
                                }
                            }
                            var108 = var234 < (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 + var31.hei * 0.5 + var33.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var108 = false;
                        }
                    } else {
                        var var296: Float;
                        if (var33.relativeTo == null) {
                            var296 = var33.x;
                        } else {
                            var relativeTo29: Entity;
                            relativeTo29 = var33.relativeTo;
                            var296 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                        }
                        var var347: Bool;
                        if (var296 >= (var31.cx + var31.xr) * 24.0 - var31.radius - var33.widPx * 0.5) {
                            var var322: Float;
                            if (var33.relativeTo == null) {
                                var322 = var33.x;
                            } else {
                                var relativeTo30: Entity;
                                relativeTo30 = var33.relativeTo;
                                var322 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                            }
                            var347 = var322 < (var31.cx + var31.xr) * 24.0 + var31.radius + var33.widPx * 0.5;
                        } else {
                            var347 = false;
                        }
                        var var402: Bool;
                        if (var347) {
                            var var349: Float;
                            if (var33.relativeTo == null) {
                                var349 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo31: Entity;
                                    relativeTo31 = var33.relativeTo;
                                    var349 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = var33.relativeTo;
                                    var349 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + var33.y;
                                }
                            }
                            var402 = var349 >= (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 - var31.hei * 0.5 - var33.heiPx * 0.5;
                        } else {
                            var402 = false;
                        }
                        if (var402) {
                            var var404: Float;
                            if (var33.relativeTo == null) {
                                var404 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo33: Entity;
                                    relativeTo33 = var33.relativeTo;
                                    var404 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = var33.relativeTo;
                                    var404 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + var33.y;
                                }
                            }
                            var108 = var404 < (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 + var31.hei * 0.5 + var33.heiPx * 0.5;
                        } else {
                            var108 = false;
                        }
                    }
                } else {
                    if (var33.isCircle) {
                        if (var33.relativeTo == null) {
                            var462 = var33.x;
                        } else {
                            var relativeTo35: Entity;
                            relativeTo35 = var33.relativeTo;
                            var462 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                        }
                        var var478: Float;
                        if (var33.relativeTo == null) {
                            var478 = var33.y;
                        } else {
                            if (var33.relativeTo.affects[0].length > 0) {
                                var relativeTo36: Entity;
                                relativeTo36 = var33.relativeTo;
                                var478 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                            } else {
                                var relativeTo37: Entity;
                                relativeTo37 = var33.relativeTo;
                                var478 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + var33.y;
                            }
                        }
                        var520 = (var31.cx + var31.xr) * 24.0;
                        var var530: Float;
                        var530 = (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5;
                        var108 = (var462 - var520) * (var462 - var520) + (var478 - var530) * (var478 - var530) <= (var33.widPx / 24.0 * 24.0 * 0.5 + var31.radius) * (var33.widPx / 24.0 * 24.0 * 0.5 + var31.radius);
                    } else {
                        var var559: Float;
                        if (var33.relativeTo == null) {
                            var559 = var33.x;
                        } else {
                            var relativeTo38: Entity;
                            relativeTo38 = var33.relativeTo;
                            var559 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                        }
                        var var617: Bool;
                        if ((var31.cx + var31.xr) * 24.0 >= var559 - var33.widPx * 0.5 - var31.radius * 0.75) {
                            var var589: Float;
                            if (var33.relativeTo == null) {
                                var589 = var33.x;
                            } else {
                                var relativeTo39: Entity;
                                relativeTo39 = var33.relativeTo;
                                var589 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + var33.x * var33.relativeTo.dir;
                            }
                            var617 = (var31.cx + var31.xr) * 24.0 < var589 + var33.widPx * 0.5 + var31.radius * 0.75;
                        } else {
                            var617 = false;
                        }
                        var var675: Bool;
                        if (var617) {
                            var var620: Float;
                            if (var33.relativeTo == null) {
                                var620 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo40: Entity;
                                    relativeTo40 = var33.relativeTo;
                                    var620 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo41: Entity;
                                    relativeTo41 = var33.relativeTo;
                                    var620 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + var33.y;
                                }
                            }
                            var675 = (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 >= var620 - var33.heiPx * 0.5 - var31.radius * 0.75;
                        } else {
                            var675 = false;
                        }
                        if (var675) {
                            var var678: Float;
                            if (var33.relativeTo == null) {
                                var678 = var33.y;
                            } else {
                                if (var33.relativeTo.affects[0].length > 0) {
                                    var relativeTo42: Entity;
                                    relativeTo42 = var33.relativeTo;
                                    var678 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - var33.relativeTo.hei * 0.5 + var33.y;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = var33.relativeTo;
                                    var678 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + var33.y;
                                }
                            }
                            var108 = (var31.cy + var31.yr) * 24.0 - var31.hei * 0.5 < var678 + var33.heiPx * 0.5 + var31.radius * 0.75;
                        } else {
                            var108 = false;
                        }
                    }
                }
            } else {
                var108 = false;
            }
            var var771: Bool;
            if (var108) {
                var owner4: en.Hero;
                owner4 = this.owner;
                var var737: Float;
                if (var31 == null) {
                    var737 = 99999.0;
                } else {
                    var var739: Float;
                    if (var31 == null) {
                        var739 = 99999.0;
                    } else {
                        var var749: Float;
                        var749 = owner4.cx + owner4.xr - (var31.cx + var31.xr);
                        var var764: Float;
                        var764 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (var31.cy + var31.yr - 0.020833333333333332 * var31.hei);
                        var739 = var749 * var749 + var764 * var764;
                    }
                    var737 = Math.sqrt(var739);
                }
                var771 = var737 <= cast(this.itemInf.props.distance, Float);
            } else {
                var771 = false;
            }
            if (var771) {
                shortRangeOpponents.push(var31);
            }
        }
        var e: tool.Team.TeamIterator;
        if (shortRangeOpponents.length == 0) {
            var owner5: en.Hero = this.owner;
            var th: tool.TargetHelper = owner5._team.get_targetHelper().init(owner5);
            th.filterBySight(null, false, null);
            th.keepIf(function(e: Entity): Bool {
        var var9: Float;
        var relativeTo2: Entity;
        var var51: Float;
        var relativeTo3: Entity;
        var var14: Bool;
        var var82: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var18: Bool;
        var var139: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var201: Float;
        var relativeTo8: Entity;
        var var227: Float;
        var relativeTo9: Entity;
        var var252: Bool;
        var var254: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var307: Bool;
        var var309: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var8: Float;
        var relativeTo14: Entity;
        var var382: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var424: Float;
        var var434: Float;
        var var462: Float;
        var relativeTo17: Entity;
        var var492: Float;
        var relativeTo18: Entity;
        var var520: Bool;
        var var523: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var578: Bool;
        var var581: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var arg0TpArea: tool.Area = this.tpArea;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (arg0TpArea.isCircle) {
                    if (arg0TpArea.relativeTo == null) {
                        var9 = arg0TpArea.x;
                    } else {
                        relativeTo2 = arg0TpArea.relativeTo;
                        var9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if (var9 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        if (arg0TpArea.relativeTo == null) {
                            var51 = arg0TpArea.x;
                        } else {
                            relativeTo3 = arg0TpArea.relativeTo;
                            var51 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        var14 = var51 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var14 = false;
                    }
                    if (var14) {
                        if (arg0TpArea.relativeTo == null) {
                            var82 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo4 = arg0TpArea.relativeTo;
                                var82 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo5 = arg0TpArea.relativeTo;
                                var82 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var18 = var82 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var18 = false;
                    }
                    if (var18) {
                        if (arg0TpArea.relativeTo == null) {
                            var139 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo6 = arg0TpArea.relativeTo;
                                var139 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo7 = arg0TpArea.relativeTo;
                                var139 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return var139 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                }
                if (arg0TpArea.relativeTo == null) {
                    var201 = arg0TpArea.x;
                } else {
                    relativeTo8 = arg0TpArea.relativeTo;
                    var201 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                }
                if (var201 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx * 0.5) {
                    if (arg0TpArea.relativeTo == null) {
                        var227 = arg0TpArea.x;
                    } else {
                        relativeTo9 = arg0TpArea.relativeTo;
                        var227 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    var252 = var227 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx * 0.5;
                } else {
                    var252 = false;
                }
                if (var252) {
                    if (arg0TpArea.relativeTo == null) {
                        var254 = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo10 = arg0TpArea.relativeTo;
                            var254 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo11 = arg0TpArea.relativeTo;
                            var254 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                    var307 = var254 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.heiPx * 0.5;
                } else {
                    var307 = false;
                }
                if (var307) {
                    if (arg0TpArea.relativeTo == null) {
                        var309 = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo12 = arg0TpArea.relativeTo;
                            var309 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo13 = arg0TpArea.relativeTo;
                            var309 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                } else {
                    return false;
                }
                return var309 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.heiPx * 0.5;
            }
            if (arg0TpArea.isCircle) {
                if (arg0TpArea.relativeTo == null) {
                    var8 = arg0TpArea.x;
                } else {
                    relativeTo14 = arg0TpArea.relativeTo;
                    var8 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                }
                if (arg0TpArea.relativeTo == null) {
                    var382 = arg0TpArea.y;
                } else {
                    if (arg0TpArea.relativeTo.affects[0].length > 0) {
                        relativeTo15 = arg0TpArea.relativeTo;
                        var382 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                    } else {
                        relativeTo16 = arg0TpArea.relativeTo;
                        var382 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0TpArea.y;
                    }
                }
                var424 = (e.cx + e.xr) * 24.0;
                var434 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                return (var8 - var424) * (var8 - var424) + (var382 - var434) * (var382 - var434) <= (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
            }
            if (arg0TpArea.relativeTo == null) {
                var462 = arg0TpArea.x;
            } else {
                relativeTo17 = arg0TpArea.relativeTo;
                var462 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
            }
            if ((e.cx + e.xr) * 24.0 >= var462 - arg0TpArea.widPx * 0.5 - e.radius * 0.75) {
                if (arg0TpArea.relativeTo == null) {
                    var492 = arg0TpArea.x;
                } else {
                    relativeTo18 = arg0TpArea.relativeTo;
                    var492 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                }
                var520 = (e.cx + e.xr) * 24.0 < var492 + arg0TpArea.widPx * 0.5 + e.radius * 0.75;
            } else {
                var520 = false;
            }
            if (var520) {
                if (arg0TpArea.relativeTo == null) {
                    var523 = arg0TpArea.y;
                } else {
                    if (arg0TpArea.relativeTo.affects[0].length > 0) {
                        relativeTo19 = arg0TpArea.relativeTo;
                        var523 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                    } else {
                        relativeTo20 = arg0TpArea.relativeTo;
                        var523 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0TpArea.y;
                    }
                }
                var578 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var523 - arg0TpArea.heiPx * 0.5 - e.radius * 0.75;
            } else {
                var578 = false;
            }
            if (var578) {
                if (arg0TpArea.relativeTo == null) {
                    var581 = arg0TpArea.y;
                } else {
                    if (arg0TpArea.relativeTo.affects[0].length > 0) {
                        relativeTo21 = arg0TpArea.relativeTo;
                        var581 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                    } else {
                        relativeTo22 = arg0TpArea.relativeTo;
                        var581 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0TpArea.y;
                    }
                }
            } else {
                return false;
            }
            return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var581 + arg0TpArea.heiPx * 0.5 + e.radius * 0.75;
        }
        return false;
    });
            th.scoreDistance(this.tpArea.widPx / 24.0);
            var thCurrents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast th.currents;
            var var49: ((Dynamic, Dynamic) -> Int);
            if (((var0, var1) -> -Reflect.compare(var0.score, var1.score)) == null) {
                var49 = null;
            } else {
                var49 = (var0, var1) -> -Reflect.compare(var0.score, var1.score);
            }
            thCurrents.sort(var49);
            var var787: Array<Entity> = ([] : Array<Entity>);
            for (var51 in th.currents) {
                if (!var51.out) {
                    var787.push(var51.e);
                }
            }
            for (e1001 in var787) {
                if (Std.is(e1001, en.Mob) && !(cast e1001 : en.Mob).hidden) {
                    this.teleportTo(e1001);
                    break;
                }
            }
        }
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var var805: tool.Team = owner6._team;
            e = var805.opponentsIterator.reset(var805);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null)) {
                continue;
            }
            this.hitFromWeapon(e1);
            anyHit = true;
        }
        if (anyHit) {
            var var817: Float = 60.0 * cast(this.itemInf.props.duration2, Float);
            this.owner.spr.get_anim().suspendForF(var817);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, e.countAffect(90) >= cast(this.itemInf.props.count, Int));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * 0.5, 0.0, null);
        }
    }

    public function teleportTo(e: Entity): Void {
        var x: Float = (e.cx + e.xr) * 24.0 - this.owner.dir * (e.radius + this.owner.radius);
        var y: Float = 0.0;
        if (e.hei > 288.0) {
            y = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 2.4000000000000004;
        } else {
            y = (e.cy + e.yr) * 24.0 - 2.4000000000000004;
        }
        var tcx: Int = Std.int(x / 24.0);
        var tcy: Int = Std.int(y / 24.0);
        var txr: Float = (x - tcx * 24) / 24.0;
        var tyr: Float = (y - tcy * 24) / 24.0;
        var owner2: en.Hero = this.owner;
        var dirToE: Int;
        if (e == null) {
            dirToE = owner2.dir;
        } else {
            dirToE = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var map2: LevelMap = this.owner._level.map;
        var var18: Bool = tcx < 0 || tcx >= map2.wid || tcy < 0 || tcy >= map2.hei || map2.collisions[tcx + tcy * map2.wid] & 1 != 0;
        if (var18) {
            var map3: LevelMap = this.owner._level.map;
            if (tcx >= 0 && tcx < map3.wid && tcy - 1 >= 0 && tcy - 1 < map3.hei) {
                var18 = map3.collisions[tcx + (tcy - 1) * map3.wid] & 1 != 0;
            } else {
                var18 = true;
            }
            if (!var18) {
                tcy--;
            } else {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var18 = tcx - dirToE < 0 || tcx - dirToE >= map4.wid || tcy < 0 || tcy >= map4.hei || map4.collisions[tcx - dirToE + tcy * map4.wid] & 1 != 0;
                if (var18) {
                    return;
                }
                tcx -= dirToE;
                txr = 0.5 + 0.4 * dirToE;
            }
        }
        var map5: LevelMap = this.owner._level.map;
        if (tcx >= 0 && tcx < map5.wid && tcy + 1 >= 0 && tcy + 1 < map5.hei) {
            var18 = map5.collisions[tcx + (tcy + 1) * map5.wid] & 1 != 0;
        } else {
            var18 = true;
        }
        if (!var18) {
            tcy++;
        }
        this.owner.setAffectS(13, super.get_curSkillInf().lockCtrlAfter);
        var t: h2d.Tile = this.owner.spr.lib.getTile(super.get_curSkillInf().animId, super.get_curSkillInf().hitFrame - 1, (null : libs.heaps.slib.TileFlipMode)).clone();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        var s: tool.OnionSkin = tool.OnionSkin.fromEntity(this.owner, null, super.get_curSkillInf().props.color, 1.0, cast 1);
        var ownerDir: Int = this.owner.dir;
        var propsLimit: Float = cast(super.get_curSkillInf().props.limit, Float);
        s.offset(-ownerDir * propsLimit, 0.0);
        s.dx = this.owner.dir * 1.2;
        s.ds = 0.0;
        s.frict = 0.87;
        var previousEyeX: Float = this.owner.get_headX() + this.owner.dir * 24 * 1.0;
        var previousEyeY: Float = this.owner.get_headY();
        this.owner.safeTpTo(tcx, tcy, txr, tyr, true);
        Boot.ME.slowMo(0.1, 0.2, null, null);
        this.owner._level.fx.dash(this.owner, -this.owner.dir, cast(super.get_curSkillInf().props.color2, Int));
        this.owner._level.fx.entityTeleport(previousEyeX, previousEyeY, this.owner.get_headX(), this.owner.get_headY(), cast(super.get_curSkillInf().props.color2, Int), false, true, true);
        this.owner._level.lAudio.playEventOn(this.tpSfx, this.owner, 1.0, 1.0, null);
    }
}
