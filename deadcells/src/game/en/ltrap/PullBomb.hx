// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
class PullBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [49418, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.PullBomb);

    public var skill: OldSkill;
    public var warnLevel: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.warnLevel = 0.0;
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast 4);
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trapRound", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(9236735, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.skill = new OldSkill("shoot", this, null);
        this.skill.setTimers(1.15, cast 12, null);
        this.skill.dynOnChargeStart = function() {
        this._level.fx.pullTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 4308567);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_pull_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
        this.skill.dynOnCharging = function(r): Void { this._level.fx.pullTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, r, 4308567); };
        this.skill.dynOnExecute = function(_arg: Float) {
        var var30: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var35: Array<Float>;
        var a: tool.atk.AttackData;
        var var99: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var105: Array<Float>;
        var var121: Float;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_pull_explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var var52: Null<Float> = 0.2;
        var var54: Null<Float> = 0.5;
        if (var54 == null) {
            var54 = 0.1;
        }
        if (var52 == null) {
            var52 = 0.35;
        }
        this._level.fx.customMask(16763904, cast(var52, Float), 0.04, cast(var54, Float), cast(var54, Float) * 1.5, null);
        this._level.fx.pullTrapDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16757504);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            if (this.tryToApplyForce(e, -0.85)) {
                if (this.isOpponent(e)) {
                    if (Data.truelle == null) {
                        var30 = null;
                    } else {
                        var30 = Data.truelle.byId.get("PullBombHeroDmg");
                    }
                    if (var30 == null) {
                        var35 = null;
                    } else {
                        var35 = var30.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var35, null);
                } else {
                    if (Data.truelle == null) {
                        var99 = null;
                    } else {
                        var99 = Data.truelle.byId.get("PullBombMobDmg");
                    }
                    if (var99 == null) {
                        var105 = null;
                    } else {
                        var105 = var99.value0;
                    }
                    a = tool.atk.AttackUtils.createFromMob(this, var105, null);
                }
                a.addTag(19);
                a.dmgMultiplier *= 0.1 + 0.9 * this.getDistIntensity(e);
                a.addTag(7);
                a.addTag(9);
                a.dmgType = DamageType.Electricity;
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var121 = (this.isOpponent(e) ? 0.5 : 1.5);
                    e.setAffectS(8, var121);
                }
            }
        }
    };
    }

    public function tryToApplyForce(e: Entity, pow_: Float): Bool {
        if (!Std.is(e, en.Mob) && (!e._targetable || !super.isOpponent(e))) {
            return false;
        }
        if (e.life <= 0 || e.destroyed || this.getDistIntensity(e) <= 0.0 || !e.canBeHitBy(this)) {
            return false;
        }
        var dr: Float = 0.4 + 0.6 * this.getDistIntensity(e);
        if (e.affects[3].length > 0) {
            dr *= 0.2;
        }
        if (e.affects[11].length > 0) {
            dr *= 0.1;
        }
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var py: Float = Math.sin(a) * pow_ * dr;
        if (!e.cd._hasSetF(790626304, 3.0 * e.cd.baseFps, false)) {
            var f: Float = 0.2;
            e.dx *= f;
            e.dy *= f;
            e.bdx *= f;
            e.bdy *= f;
        }
        var var138: Float = Math.cos(a) * pow_ * dr;
        var var36: Bool;
        if (e._level != null) {
            var var25: LevelMap;
            if (e._level == null) {
                var25 = null;
            } else {
                var25 = e._level.map;
            }
            if (var25 != null) {
                var var142: LevelMap;
                if (e._level == null) {
                    var142 = null;
                } else {
                    var142 = e._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var var146: Int;
                var146 = e.cy + 1;
                var var171: LevelMap;
                var var173: Int;
                var var174: Int;
                if (eCx < 0 || eCx >= var142.wid || var146 < 0 || var146 >= var142.hei || var142.collisions[eCx + var146 * var142.wid] & 1 != 0) {
                    var eYr: Float;
                    eYr = e.yr;
                    var var28: LevelMap;
                    if (e._level == null) {
                        var28 = null;
                    } else {
                        var28 = e._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var28.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                    if (eYr >= groundYr && e.dy == 0.0) {
                        var36 = true;
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var171 = null;
                            } else {
                                var171 = e._level.map;
                            }
                            var173 = e.cx;
                            var174 = e.cy;
                            var36 = var173 >= 0 && var173 < var171.wid && var174 >= 0 && var174 < var171.hei && var171.collisions[var173 + var174 * var171.wid] & 512 != 0;
                        } else {
                            var36 = false;
                        }
                    }
                } else {
                    if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                        if (e._level == null) {
                            var171 = null;
                        } else {
                            var171 = e._level.map;
                        }
                        var173 = e.cx;
                        var174 = e.cy;
                        var36 = var173 >= 0 && var173 < var171.wid && var174 >= 0 && var174 < var171.hei && var171.collisions[var173 + var174 * var171.wid] & 512 != 0;
                    } else {
                        var36 = false;
                    }
                }
            } else {
                var36 = false;
            }
        } else {
            var36 = false;
        }
        var var191: Float;
        if (var36) {
            var191 = ((py < 0.0 ? -py : py) <= 0.05 ? 0.0 : py);
        } else {
            var191 = py;
        }
        e.bump(var138, var191, null);
        e.setAffectS(68, 0.1);
        if (!e.cd._hasSetF(792723456, 0.06 * e.cd.baseFps, false)) {
            var var228: Int = (this.getDistIntensity(e) >= 0.5 ? 16754176 : 3057105);
            e.colorBlink(var228, dr, 0.15);
        }
        return true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        if (this.warnLevel > 0.0 && !this.cd._hasSetF(962592768, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.pullTrapRadius((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, this.warnLevel, 16711680);
        }
        var cd3: tool.Cooldown = this.cd;
        var var74: Float = 0.03 * this.cd.baseFps;
        var var78: Bool;
        if (cd3.fastCheck.exists(964689920)) {
            var78 = true;
        } else {
            cd3._setF(964689920, var74, false);
            var78 = false;
        }
        if (!var78 && this.skill.isReady()) {
            this._level.fx.pullTrapReady((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4308567);
        }
    }

    public function getDistIntensity(e: Entity): Float {
        var r: Float;
        if (Std.is(e, en.Mob)) {
            r = this.radius + 72.0;
        } else {
            r = this.radius;
        }
        var var14: Float;
        if (e == null) {
            var14 = 99999.0;
        } else {
            var var18: Float = (this.cx + this.xr) * 24.0;
            var var26: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var32: Float = (e.cx + e.xr) * 24.0;
            var var40: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var14 = Math.sqrt((var18 - var32) * (var18 - var32) + (var26 - var40) * (var26 - var40));
        }
        var var52: Float = 1.0 - var14 / (r + e.radius);
        if (var52 < 0.0) {
            return 0.0;
        }
        return (var52 > 1.0 ? 1.0 : var52);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.warnLevel = 0.0;
        var e1: Entity;
        if (this.skill.isReady()) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var71: tool.Team;
                var71 = this._team;
                e = var71.opponentsIterator.reset(var71);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var var674: Bool;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    if (e1.affects[48].length <= 0) {
                        var var21: Bool;
                        if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var21 = false;
                        } else {
                            var var19: LevelMap;
                            if (this._level == null) {
                                var19 = null;
                            } else {
                                var19 = this._level.map;
                            }
                            var e1Cx: Int;
                            e1Cx = e1.cx;
                            var e1Cy: Int;
                            e1Cy = e1.cy;
                            if (e1Cx >= 0 && e1Cx < var19.wid && e1Cy >= 0 && e1Cy < var19.hei) {
                                var wid2: Int;
                                wid2 = var19.wid;
                                var21 = var19.collisions[e1Cx + e1Cy * var19.wid] & 1 != 0;
                            } else {
                                var21 = true;
                            }
                        }
                        var var110: Bool;
                        if (var21) {
                            var e1Cx2: Int;
                            e1Cx2 = e1.cx;
                            var var100: Int;
                            var100 = e1.cx - 1;
                            var e1Cy2: Int;
                            e1Cy2 = e1.cy;
                            var110 = super.sightCheckCase(var100, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            var cx2: Int;
                            cx2 = this.cx;
                            var cx3: Float;
                            cx3 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var var118: Int;
                            var118 = Std.int((cx3 + this.xr) * 24.0 / 24.0);
                            var cy2: Int;
                            cy2 = this.cy;
                            var cy3: Float;
                            cy3 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var var123: Float;
                            var123 = (cy3 + this.yr) * 24.0;
                            var hei3: Float;
                            hei3 = this.hei;
                            var var129: Int;
                            var129 = Std.int((var123 - this.hei * 0.5) / 24.0);
                            var e1Cx3: Int;
                            e1Cx3 = e1.cx;
                            var e1Cx4: Float;
                            e1Cx4 = e1.cx;
                            var e1Xr: Float;
                            e1Xr = e1.xr;
                            var var138: Int;
                            var138 = Std.int((e1Cx4 + e1.xr) * 24.0 / 24.0);
                            var e1Cy3: Int;
                            e1Cy3 = e1.cy;
                            var e1Cy4: Float;
                            e1Cy4 = e1.cy;
                            var e1Yr: Float;
                            e1Yr = e1.yr;
                            var var143: Float;
                            var143 = (e1Cy4 + e1.yr) * 24.0;
                            var e1Hei2: Float;
                            e1Hei2 = e1.hei;
                            var var149: Int;
                            var149 = Std.int((var143 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var150: Int;
                                var150 = var118;
                                var var36: Int;
                                var36 = var129;
                                var var37: Int;
                                var37 = var138;
                                var var38: Int;
                                var38 = var149;
                                var var152: LevelMap;
                                if (this._level == null) {
                                    var152 = null;
                                } else {
                                    var152 = this._level.map;
                                }
                                var var24: LevelMap;
                                var var44: Bool;
                                if (var118 >= 0 && var118 < var152.wid && var129 >= 0 && var129 < var152.hei) {
                                    var var171: Bool;
                                    if (var118 >= 0 && var118 < var152.wid && var129 >= 0 && var129 < var152.hei) {
                                        var wid3: Int;
                                        wid3 = var152.wid;
                                        var171 = var152.collisions[var118 + var129 * var152.wid] & 1 != 0;
                                    } else {
                                        var171 = true;
                                    }
                                    if (var171) {
                                        var wid5: Int;
                                        wid5 = var152.wid;
                                        if (var152.collisions[var118 + var129 * var152.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var24 = null;
                                                } else {
                                                    var24 = this._level.map;
                                                }
                                                if (var118 >= 0 && var118 < var24.wid && var129 >= 0 && var129 < var24.hei) {
                                                    if (var24.collisions[var118 + var129 * var24.wid] & 8 != 0) {
                                                        if (var118 < 0 || var118 >= var24.wid || var129 + 1 < 0 || var129 + 1 >= var24.hei || var24.collisions[var118 + (var129 + 1) * var24.wid] & 1 != 0) {
                                                            var44 = var118 >= 0 && var118 < var24.wid && var129 - 1 >= 0 && var129 - 1 < var24.hei && var24.collisions[var118 + (var129 - 1) * var24.wid] & 512 != 0;
                                                        } else {
                                                            var44 = true;
                                                        }
                                                    } else {
                                                        var44 = false;
                                                    }
                                                } else {
                                                    var44 = false;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var24 = null;
                                        } else {
                                            var24 = this._level.map;
                                        }
                                        if (var118 >= 0 && var118 < var24.wid && var129 >= 0 && var129 < var24.hei) {
                                            if (var24.collisions[var118 + var129 * var24.wid] & 8 != 0) {
                                                if (var118 < 0 || var118 >= var24.wid || var129 + 1 < 0 || var129 + 1 >= var24.hei || var24.collisions[var118 + (var129 + 1) * var24.wid] & 1 != 0) {
                                                    var44 = var118 >= 0 && var118 < var24.wid && var129 - 1 >= 0 && var129 - 1 < var24.hei && var24.collisions[var118 + (var129 - 1) * var24.wid] & 512 != 0;
                                                } else {
                                                    var44 = true;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                }
                                var var46: Bool;
                                if (!var44) {
                                    var var238: LevelMap;
                                    if (this._level == null) {
                                        var238 = null;
                                    } else {
                                        var238 = this._level.map;
                                    }
                                    var var240: Int;
                                    var240 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var238.wid;
                                    var var243: Int;
                                    var243 = var118 + var129 * var238.wid;
                                    if (var243 >= var238.fastSpots.length) {
                                        var46 = false;
                                    } else {
                                        var var47: SpotFlags;
                                        var47 = var238.fastSpots[var243];
                                        if (var47 != null) {
                                            var var251: Int;
                                            if (var240 > 31) {
                                                var251 = var47.high;
                                            } else {
                                                var251 = var47.low;
                                            }
                                            var46 = var251 & 1 << var240 != 0;
                                        } else {
                                            var46 = false;
                                        }
                                    }
                                } else {
                                    var46 = true;
                                }
                                var var367: Bool;
                                if (var46) {
                                    var var257: LevelMap;
                                    if (this._level == null) {
                                        var257 = null;
                                    } else {
                                        var257 = this._level.map;
                                    }
                                    var var42: LevelMap;
                                    var var48: Bool;
                                    if (var138 >= 0 && var138 < var257.wid && var149 >= 0 && var149 < var257.hei) {
                                        var var279: Bool;
                                        if (var138 >= 0 && var138 < var257.wid && var149 >= 0 && var149 < var257.hei) {
                                            var wid7: Int;
                                            wid7 = var257.wid;
                                            var279 = var257.collisions[var138 + var149 * var257.wid] & 1 != 0;
                                        } else {
                                            var279 = true;
                                        }
                                        if (var279) {
                                            var wid8: Int;
                                            wid8 = var257.wid;
                                            if (var257.collisions[var138 + var149 * var257.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var42 = null;
                                                    } else {
                                                        var42 = this._level.map;
                                                    }
                                                    if (var138 >= 0 && var138 < var42.wid && var149 >= 0 && var149 < var42.hei) {
                                                        if (var42.collisions[var138 + var149 * var42.wid] & 8 != 0) {
                                                            if (var138 < 0 || var138 >= var42.wid || var149 + 1 < 0 || var149 + 1 >= var42.hei || var42.collisions[var138 + (var149 + 1) * var42.wid] & 1 != 0) {
                                                                var48 = var138 >= 0 && var138 < var42.wid && var149 - 1 >= 0 && var149 - 1 < var42.hei && var42.collisions[var138 + (var149 - 1) * var42.wid] & 512 != 0;
                                                            } else {
                                                                var48 = true;
                                                            }
                                                        } else {
                                                            var48 = false;
                                                        }
                                                    } else {
                                                        var48 = false;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var42 = null;
                                            } else {
                                                var42 = this._level.map;
                                            }
                                            if (var138 >= 0 && var138 < var42.wid && var149 >= 0 && var149 < var42.hei) {
                                                if (var42.collisions[var138 + var149 * var42.wid] & 8 != 0) {
                                                    if (var138 < 0 || var138 >= var42.wid || var149 + 1 < 0 || var149 + 1 >= var42.hei || var42.collisions[var138 + (var149 + 1) * var42.wid] & 1 != 0) {
                                                        var48 = var138 >= 0 && var138 < var42.wid && var149 - 1 >= 0 && var149 - 1 < var42.hei && var42.collisions[var138 + (var149 - 1) * var42.wid] & 512 != 0;
                                                    } else {
                                                        var48 = true;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    }
                                    var var49: Bool;
                                    if (!var48) {
                                        var var348: LevelMap;
                                        if (this._level == null) {
                                            var348 = null;
                                        } else {
                                            var348 = this._level.map;
                                        }
                                        var var350: Int;
                                        var350 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var348.wid;
                                        var var353: Int;
                                        var353 = var138 + var149 * var348.wid;
                                        if (var353 >= var348.fastSpots.length) {
                                            var49 = false;
                                        } else {
                                            var var358: SpotFlags;
                                            var358 = var348.fastSpots[var353];
                                            if (var358 != null) {
                                                var var362: Int;
                                                if (var350 > 31) {
                                                    var362 = var358.high;
                                                } else {
                                                    var362 = var358.low;
                                                }
                                                var49 = var362 & 1 << var350 != 0;
                                            } else {
                                                var49 = false;
                                            }
                                        }
                                    } else {
                                        var49 = true;
                                    }
                                    var367 = !var49;
                                } else {
                                    var367 = true;
                                }
                                if (var367) {
                                    var110 = false;
                                } else {
                                    var var370: Int;
                                    var370 = var149 - var129;
                                    var var371: Int;
                                    var371 = var138 - var118;
                                    var var373: Int;
                                    var373 = (var370 < 0 ? -var370 : var370);
                                    var var375: Int;
                                    var375 = (var371 < 0 ? -var371 : var371);
                                    var var376: Bool;
                                    var376 = var373 > var375;
                                    if (var373 > var375) {
                                        var150 = var129;
                                        var36 = var118;
                                        var37 = var149;
                                        var38 = var138;
                                    }
                                    if (var37 < var150) {
                                        var var377: Int;
                                        var377 = var150;
                                        var150 = var37;
                                        var37 = var377;
                                        var var378: Int;
                                        var378 = var36;
                                        var36 = var38;
                                        var38 = var378;
                                    }
                                    var var379: Int;
                                    var379 = var37 - var150;
                                    var var380: Int;
                                    var380 = var38 - var36;
                                    var var382: Int;
                                    var382 = Math.floor((var38 - var36 < 0 ? -var380 : var380));
                                    var var386: Int;
                                    var386 = Math.floor(var379 / 2.0);
                                    var var53: Int;
                                    var53 = var36;
                                    var var54: Int;
                                    var54 = (var36 < var38 ? 1 : -1);
                                    var var387: Bool;
                                    var387 = true;
                                    if (var376) {
                                        var var56: Int;
                                        var56 = var37 + 1;
                                        for (var388 in var150...var56) {
                                            var var390: LevelMap;
                                            if (this._level == null) {
                                                var390 = null;
                                            } else {
                                                var390 = this._level.map;
                                            }
                                            var var423: LevelMap;
                                            var var62: Bool;
                                            if (var53 >= 0 && var53 < var390.wid && var388 >= 0 && var388 < var390.hei) {
                                                var var409: Bool;
                                                if (var53 >= 0 && var53 < var390.wid && var388 >= 0 && var388 < var390.hei) {
                                                    var wid4: Int;
                                                    wid4 = var390.wid;
                                                    var409 = var390.collisions[var53 + var388 * var390.wid] & 1 != 0;
                                                } else {
                                                    var409 = true;
                                                }
                                                if (var409) {
                                                    var wid10: Int;
                                                    wid10 = var390.wid;
                                                    if (var390.collisions[var53 + var388 * var390.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var423 = null;
                                                            } else {
                                                                var423 = this._level.map;
                                                            }
                                                            if (var53 >= 0 && var53 < var423.wid && var388 >= 0 && var388 < var423.hei) {
                                                                if (var423.collisions[var53 + var388 * var423.wid] & 8 != 0) {
                                                                    if (var53 < 0 || var53 >= var423.wid || var388 + 1 < 0 || var388 + 1 >= var423.hei || var423.collisions[var53 + (var388 + 1) * var423.wid] & 1 != 0) {
                                                                        var62 = var53 >= 0 && var53 < var423.wid && var388 - 1 >= 0 && var388 - 1 < var423.hei && var423.collisions[var53 + (var388 - 1) * var423.wid] & 512 != 0;
                                                                    } else {
                                                                        var62 = true;
                                                                    }
                                                                } else {
                                                                    var62 = false;
                                                                }
                                                            } else {
                                                                var62 = false;
                                                            }
                                                        } else {
                                                            var62 = false;
                                                        }
                                                    } else {
                                                        var62 = true;
                                                    }
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var423 = null;
                                                    } else {
                                                        var423 = this._level.map;
                                                    }
                                                    if (var53 >= 0 && var53 < var423.wid && var388 >= 0 && var388 < var423.hei) {
                                                        if (var423.collisions[var53 + var388 * var423.wid] & 8 != 0) {
                                                            if (var53 < 0 || var53 >= var423.wid || var388 + 1 < 0 || var388 + 1 >= var423.hei || var423.collisions[var53 + (var388 + 1) * var423.wid] & 1 != 0) {
                                                                var62 = var53 >= 0 && var53 < var423.wid && var388 - 1 >= 0 && var388 - 1 < var423.hei && var423.collisions[var53 + (var388 - 1) * var423.wid] & 512 != 0;
                                                            } else {
                                                                var62 = true;
                                                            }
                                                        } else {
                                                            var62 = false;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            }
                                            var var64: Bool;
                                            if (!var62) {
                                                var var477: LevelMap;
                                                if (this._level == null) {
                                                    var477 = null;
                                                } else {
                                                    var477 = this._level.map;
                                                }
                                                var var479: Int;
                                                var479 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var477.wid;
                                                var var482: Int;
                                                var482 = var53 + var388 * var477.wid;
                                                if (var482 >= var477.fastSpots.length) {
                                                    var64 = false;
                                                } else {
                                                    var var487: SpotFlags;
                                                    var487 = var477.fastSpots[var482];
                                                    if (var487 != null) {
                                                        var var491: Int;
                                                        if (var479 > 31) {
                                                            var491 = var487.high;
                                                        } else {
                                                            var491 = var487.low;
                                                        }
                                                        var64 = var491 & 1 << var479 != 0;
                                                    } else {
                                                        var64 = false;
                                                    }
                                                }
                                            } else {
                                                var64 = true;
                                            }
                                            if (!var64) {
                                                var387 = false;
                                                break;
                                            }
                                            var var497: Int;
                                            var497 = var386 - var382;
                                            var386 = var497;
                                            if (var497 < 0) {
                                                var53 += var54;
                                                var386 += var379;
                                            }
                                        }
                                    } else {
                                        var var503: Int;
                                        var503 = var37 + 1;
                                        for (var504 in var150...var503) {
                                            var var506: LevelMap;
                                            if (this._level == null) {
                                                var506 = null;
                                            } else {
                                                var506 = this._level.map;
                                            }
                                            var var542: LevelMap;
                                            var var597: Bool;
                                            if (var504 >= 0 && var504 < var506.wid && var53 >= 0 && var53 < var506.hei) {
                                                var var528: Bool;
                                                if (var504 >= 0 && var504 < var506.wid && var53 >= 0 && var53 < var506.hei) {
                                                    var wid12: Int;
                                                    wid12 = var506.wid;
                                                    var528 = var506.collisions[var504 + var53 * var506.wid] & 1 != 0;
                                                } else {
                                                    var528 = true;
                                                }
                                                if (var528) {
                                                    var wid13: Int;
                                                    wid13 = var506.wid;
                                                    if (var506.collisions[var504 + var53 * var506.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var542 = null;
                                                            } else {
                                                                var542 = this._level.map;
                                                            }
                                                            if (var504 >= 0 && var504 < var542.wid && var53 >= 0 && var53 < var542.hei) {
                                                                if (var542.collisions[var504 + var53 * var542.wid] & 8 != 0) {
                                                                    if (var504 < 0 || var504 >= var542.wid || var53 + 1 < 0 || var53 + 1 >= var542.hei || var542.collisions[var504 + (var53 + 1) * var542.wid] & 1 != 0) {
                                                                        var597 = var504 >= 0 && var504 < var542.wid && var53 - 1 >= 0 && var53 - 1 < var542.hei && var542.collisions[var504 + (var53 - 1) * var542.wid] & 512 != 0;
                                                                    } else {
                                                                        var597 = true;
                                                                    }
                                                                } else {
                                                                    var597 = false;
                                                                }
                                                            } else {
                                                                var597 = false;
                                                            }
                                                        } else {
                                                            var597 = false;
                                                        }
                                                    } else {
                                                        var597 = true;
                                                    }
                                                } else {
                                                    var597 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var542 = null;
                                                    } else {
                                                        var542 = this._level.map;
                                                    }
                                                    if (var504 >= 0 && var504 < var542.wid && var53 >= 0 && var53 < var542.hei) {
                                                        if (var542.collisions[var504 + var53 * var542.wid] & 8 != 0) {
                                                            if (var504 < 0 || var504 >= var542.wid || var53 + 1 < 0 || var53 + 1 >= var542.hei || var542.collisions[var504 + (var53 + 1) * var542.wid] & 1 != 0) {
                                                                var597 = var504 >= 0 && var504 < var542.wid && var53 - 1 >= 0 && var53 - 1 < var542.hei && var542.collisions[var504 + (var53 - 1) * var542.wid] & 512 != 0;
                                                            } else {
                                                                var597 = true;
                                                            }
                                                        } else {
                                                            var597 = false;
                                                        }
                                                    } else {
                                                        var597 = false;
                                                    }
                                                } else {
                                                    var597 = false;
                                                }
                                            }
                                            var var607: Bool;
                                            if (!var597) {
                                                var var599: LevelMap;
                                                if (this._level == null) {
                                                    var599 = null;
                                                } else {
                                                    var599 = this._level.map;
                                                }
                                                var var601: Int;
                                                var601 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var599.wid;
                                                var var604: Int;
                                                var604 = var504 + var53 * var599.wid;
                                                if (var604 >= var599.fastSpots.length) {
                                                    var607 = false;
                                                } else {
                                                    var var610: SpotFlags;
                                                    var610 = var599.fastSpots[var604];
                                                    if (var610 != null) {
                                                        var var614: Int;
                                                        if (var601 > 31) {
                                                            var614 = var610.high;
                                                        } else {
                                                            var614 = var610.low;
                                                        }
                                                        var607 = var614 & 1 << var601 != 0;
                                                    } else {
                                                        var607 = false;
                                                    }
                                                }
                                            } else {
                                                var607 = true;
                                            }
                                            if (!var607) {
                                                var387 = false;
                                                break;
                                            }
                                            var var620: Int;
                                            var620 = var386 - var382;
                                            var386 = var620;
                                            if (var620 < 0) {
                                                var53 += var54;
                                                var386 += var379;
                                            }
                                        }
                                    }
                                    var110 = var387;
                                }
                            } else {
                                var var624: Int;
                                var624 = var118;
                                var var625: Int;
                                var625 = var129;
                                var var626: Int;
                                var626 = var138;
                                var var627: Int;
                                var627 = var149;
                                var var65: ((Int, Int) -> Bool);
                                if (false) {
                                    var65 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var65 = this.isPositionEmpty;
                                }
                                if (var65(var118, var129) && var65(var138, var149)) {
                                    var var631: Int;
                                    var631 = var149 - var129;
                                    var var632: Int;
                                    var632 = var138 - var118;
                                    var var634: Int;
                                    var634 = (var631 < 0 ? -var631 : var631);
                                    var var636: Int;
                                    var636 = (var632 < 0 ? -var632 : var632);
                                    var var637: Bool;
                                    var637 = var634 > var636;
                                    if (var634 > var636) {
                                        var624 = var129;
                                        var625 = var118;
                                        var626 = var149;
                                        var627 = var138;
                                    }
                                    if (var626 < var624) {
                                        var var638: Int;
                                        var638 = var624;
                                        var624 = var626;
                                        var626 = var638;
                                        var var639: Int;
                                        var639 = var625;
                                        var625 = var627;
                                        var627 = var639;
                                    }
                                    var var640: Int;
                                    var640 = var626 - var624;
                                    var var641: Int;
                                    var641 = var627 - var625;
                                    var var645: Int;
                                    var645 = Math.floor((var627 - var625 < 0 ? -var641 : var641));
                                    var var649: Int;
                                    var649 = Math.floor(var640 / 2.0);
                                    var var650: Int;
                                    var650 = var625;
                                    var var651: Int;
                                    var651 = (var625 < var627 ? 1 : -1);
                                    var var652: Bool;
                                    var652 = true;
                                    if (var637) {
                                        var var655: Int;
                                        var655 = var626 + 1;
                                        for (var656 in var624...var655) {
                                            if (!var65(var650, var656)) {
                                                var652 = false;
                                                break;
                                            }
                                            var var659: Int;
                                            var659 = var649 - var645;
                                            var649 = var659;
                                            if (var659 < 0) {
                                                var650 += var651;
                                                var649 += var640;
                                            }
                                        }
                                    } else {
                                        var var665: Int;
                                        var665 = var626 + 1;
                                        for (var666 in var624...var665) {
                                            if (!var65(var666, var650)) {
                                                var652 = false;
                                                break;
                                            }
                                            var var669: Int;
                                            var669 = var649 - var645;
                                            var649 = var669;
                                            if (var669 < 0) {
                                                var650 += var651;
                                                var649 += var640;
                                            }
                                        }
                                    }
                                    var110 = var652;
                                } else {
                                    var110 = false;
                                }
                            }
                        }
                        var674 = !var110;
                    } else {
                        var674 = true;
                    }
                } else {
                    var674 = true;
                }
                if (var674) {
                    continue;
                }
                if (this.getDistIntensity(e1) > 0.0) {
                    var skill2: OldSkill;
                    skill2 = this.skill;
                    this.skill.prepare(null);
                    break;
                }
                var var682: Float;
                if (e1 == null) {
                    var682 = 99999.0;
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var var688: Float;
                    var688 = (cx5 + this.xr) * 24.0;
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var var694: Float;
                    var694 = (cy5 + this.yr) * 24.0;
                    var hei4: Float;
                    hei4 = this.hei;
                    var var698: Float;
                    var698 = var694 - this.hei * 0.5;
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var704: Float;
                    var704 = (e1Cx6 + e1.xr) * 24.0;
                    var e1Cy5: Int;
                    e1Cy5 = e1.cy;
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var e1Yr2: Float;
                    e1Yr2 = e1.yr;
                    var var710: Float;
                    var710 = (e1Cy6 + e1.yr) * 24.0;
                    var e1Hei3: Float;
                    e1Hei3 = e1.hei;
                    var var713: Float;
                    var713 = var710 - e1.hei * 0.5;
                    var682 = Math.sqrt((var688 - var704) * (var688 - var704) + (var698 - var713) * (var698 - var713));
                }
                if (24.0 * (cast 10) + e1.radius >= var682) {
                    var warnLevel2: Float;
                    warnLevel2 = this.warnLevel;
                    var var729: Float;
                    if (e1 == null) {
                        var729 = 99999.0;
                    } else {
                        var var731: Float;
                        if (e1 == null) {
                            var731 = 99999.0;
                        } else {
                            var cx6: Int;
                            cx6 = this.cx;
                            var cx7: Float;
                            cx7 = this.cx;
                            var xr4: Float;
                            xr4 = this.xr;
                            var var736: Float;
                            var736 = cx7 + this.xr;
                            var e1Cx7: Int;
                            e1Cx7 = e1.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e1.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e1.xr;
                            var var741: Float;
                            var741 = var736 - (e1Cx8 + e1.xr);
                            var cy6: Int;
                            cy6 = this.cy;
                            var cy7: Float;
                            cy7 = this.cy;
                            var yr4: Float;
                            yr4 = this.yr;
                            var var745: Float;
                            var745 = cy7 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var747: Float;
                            var747 = var745 - 0.020833333333333332 * this.hei;
                            var e1Cy7: Int;
                            e1Cy7 = e1.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e1.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e1.yr;
                            var var751: Float;
                            var751 = e1Cy8 + e1.yr;
                            var e1Hei: Float;
                            e1Hei = e1.hei;
                            var var754: Float;
                            var754 = var747 - (var751 - 0.020833333333333332 * e1.hei);
                            var731 = var741 * var741 + var754 * var754;
                        }
                        var729 = Math.sqrt(var731);
                    }
                    var var769: Float;
                    var769 = 1.0 - (var729 - (cast 4)) / ((cast 10) - (cast 4));
                    var var770: Float;
                    if (var769 < warnLevel2) {
                        var770 = warnLevel2;
                    } else {
                        var770 = var769;
                    }
                    this.warnLevel = var770;
                }
            }
        }
        if (this.skill.chargeF > 0.0) {
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                this.tryToApplyForce(e1, 0.13);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.PullBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.PullBomb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var warnLevel2: Float = this.warnLevel;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), warnLevel2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, warnLevel2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("warnLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.PullBomb.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.warnLevel = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.warnLevel = float;
    }
}
