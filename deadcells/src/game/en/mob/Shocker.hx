// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_14046;
class Shocker extends en.Mob {
    public static var __eclids: Array<Int> = [15555, 32068, 38538];
    public var hitArea: tool.Area;
    public var pts: Array<tool.CPoint>;
    public var oldPos: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shocker", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 27.599999999999998;
        super.setAffectResist(8, 0.5);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shocker {
        var e: en.mob.Shocker = new en.mob.Shocker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/shocker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/shocker_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("atkLoad", 1, null, () -> this.cd.fastCheck.exists(-2116026368));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function init(): Void {
        super.init();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(this._infos.glowInnerColor, Int), null, null, null);
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Float;
        if (e == null) {
            var2 = 99999.0;
        } else {
            var var14: Float;
            if (e == null) {
                var14 = 99999.0;
            } else {
                var var20: Float;
                var20 = this.cx + this.xr - (e.cx + e.xr);
                var var33: Float;
                var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var14 = var20 * var20 + var33 * var33;
            }
            var2 = Math.sqrt(var14);
        }
        return var2 <= super.getOldSkillInfos("shock").radius * 2.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shock");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = function(e: Entity): Bool {
        if ((this._level == null ? null : this._level.map).hasColl(e.cx, e.cy) && !this.sightCheckCase(e.cx, e.cy - 1, (null : Null<Int>))) {
            return this.sightCheckCase(e.cx, e.cy + 1, (null : Null<Int>));
        }
        return true;
    };
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, this.isAlive, false, 0.2, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        this.cd._setF(-2113929216, 99999.0 * this.cd.baseFps, false);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        if (this_ >= 0.4) {
            this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, (this_ - 0.4) / 0.6, 16711680);
        }
        var fx2: Fx = this._level.fx;
        if (this._infos == null) {
            var get2: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        fx2.chargeCaster(this, this_, cast(this._infos.glowOuterColor, Int));
        if (this._infos == null) {
            var get3: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var get4: Rows.MobRow = Data.mob.byId.get(this.type);
            this._infos = get4;
        }
        var glowOuterColor2: Int = cast(this._infos.glowOuterColor, Int);
        var var94: Float = ((glowInnerColor2 >>> 16 : UInt));
        var var100: Float = var94 + ((((glowOuterColor2 >>> 16 : UInt))) - var94) * this_;
        var var105: Float = ((glowInnerColor2 >>> 8 & 255 : UInt));
        var var113: Float = var105 + ((((glowOuterColor2 >>> 8 & 255 : UInt))) - var105) * this_;
        var var116: Float = (glowInnerColor2 & 255 : UInt);
        var var27: Float = var116 + (((glowOuterColor2 & 255 : UInt)) - var116) * this_;
        this.setGlowColor(Std.int((var100 > 0.0 ? var100 + 0.5 : (var100 < 0.0 ? var100 - 0.5 : 0.0))) << 16 | Std.int((var113 > 0.0 ? var113 + 0.5 : (var113 < 0.0 ? var113 - 0.5 : 0.0))) << 8 | Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0))), null, null, null);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
            this.spr.get_anim().stopWithStateAnims();
            atk.playReleaseSfx(null, null);
            this.cd._setF(-2116026368, cast(inf.props.duration, Float) * this.cd.baseFps, false);
        };
        this.hitArea = new tool.Area(cast(inf.props.distance, Float) * 24.0, null);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (super.getOldSkill("shock").isReady()) {
            var oldSkill: OldSkill = super.getOldSkill("shock");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shock";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2116026368) && !this.cd._hasSetS(-2111832064, 0.1 + Math.random() * 0.1, false)) {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 11742535, 24.0 * (8.0 + Math.random() * 3.0), 1.0 + Math.random(), 0.1 + Math.random() * 0.19999999999999998, null);
        }
        if (!this.cd.fastCheck.exists(-2116026368) && !super.hasSkillCharging() && this.cd.fastCheck.exists(-2113929216)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-2113929216);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(this._infos.glowInnerColor, Int), null, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var rpOwner = this;
        super.fixedUpdate();
        var var73: Bool;
        if (this.oldPos != null) {
            var oldPos2: tool.CPoint = this.oldPos;
            var73 = !(oldPos2.cx == this.cx && oldPos2.cy == this.cy);
        } else {
            var73 = true;
        }
        if (var73) {
            this.oldPos = new tool.CPoint(this.cx, this.cy);
            this.pts = null;
        }
        if (this.cd.fastCheck.exists(-2116026368)) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("shock");
            if (!this.cd._hasSetF(-2109734912, 0.25 * this.cd.baseFps, false)) {
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var105: tool.Team = this._team;
                    e = var105.opponentsIterator.reset(var105);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var hitArea2: tool.Area = this.hitArea;
                    var var113: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                var rpHit0Var17: Float;
                                if (hitArea2.relativeTo == null) {
                                    rpHit0Var17 = hitArea2.x;
                                } else {
                                    var rpHit0Relativeto2: Entity;
                                    rpHit0Relativeto2 = hitArea2.relativeTo;
                                    rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var rpHit0Var22: Bool;
                                if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit0Var64: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var64 = hitArea2.x;
                                    } else {
                                        var rpHit0Relativeto3: Entity;
                                        rpHit0Relativeto3 = hitArea2.relativeTo;
                                        rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var22 = false;
                                }
                                var rpHit0Var26: Bool;
                                if (rpHit0Var22) {
                                    var rpHit0Var95: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var95 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto4: Entity;
                                            rpHit0Relativeto4 = hitArea2.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto5: Entity;
                                            rpHit0Relativeto5 = hitArea2.relativeTo;
                                            rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit0Var26 = false;
                                }
                                if (rpHit0Var26) {
                                    var rpHit0Var153: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var153 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto6: Entity;
                                            rpHit0Relativeto6 = hitArea2.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto7: Entity;
                                            rpHit0Relativeto7 = hitArea2.relativeTo;
                                            rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var113 = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var113 = false;
                                }
                            } else {
                                var rpHit0Var215: Float;
                                if (hitArea2.relativeTo == null) {
                                    rpHit0Var215 = hitArea2.x;
                                } else {
                                    var rpHit0Relativeto8: Entity;
                                    rpHit0Relativeto8 = hitArea2.relativeTo;
                                    rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var rpHit0Var266: Bool;
                                if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx * 0.5) {
                                    var rpHit0Var241: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var241 = hitArea2.x;
                                    } else {
                                        var rpHit0Relativeto9: Entity;
                                        rpHit0Relativeto9 = hitArea2.relativeTo;
                                        rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx * 0.5;
                                } else {
                                    rpHit0Var266 = false;
                                }
                                var rpHit0Var321: Bool;
                                if (rpHit0Var266) {
                                    var rpHit0Var268: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var268 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto10: Entity;
                                            rpHit0Relativeto10 = hitArea2.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto11: Entity;
                                            rpHit0Relativeto11 = hitArea2.relativeTo;
                                            rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.heiPx * 0.5;
                                } else {
                                    rpHit0Var321 = false;
                                }
                                if (rpHit0Var321) {
                                    var rpHit0Var323: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var323 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto12: Entity;
                                            rpHit0Relativeto12 = hitArea2.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto13: Entity;
                                            rpHit0Relativeto13 = hitArea2.relativeTo;
                                            rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var113 = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea2.heiPx * 0.5;
                                } else {
                                    var113 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                var rpHit0Var16: Float;
                                if (hitArea2.relativeTo == null) {
                                    rpHit0Var16 = hitArea2.x;
                                } else {
                                    var rpHit0Relativeto14: Entity;
                                    rpHit0Relativeto14 = hitArea2.relativeTo;
                                    rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var rpHit0Var396: Float;
                                if (hitArea2.relativeTo == null) {
                                    rpHit0Var396 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto15: Entity;
                                        rpHit0Relativeto15 = hitArea2.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        var rpHit0Relativeto16: Entity;
                                        rpHit0Relativeto16 = hitArea2.relativeTo;
                                        rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var rpHit0Var438: Float;
                                rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                var rpHit0Var448: Float;
                                rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var113 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var rpHit0Var476: Float;
                                if (hitArea2.relativeTo == null) {
                                    rpHit0Var476 = hitArea2.x;
                                } else {
                                    var rpHit0Relativeto17: Entity;
                                    rpHit0Relativeto17 = hitArea2.relativeTo;
                                    rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var rpHit0Var534: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - hitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    var rpHit0Var506: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var506 = hitArea2.x;
                                    } else {
                                        var rpHit0Relativeto18: Entity;
                                        rpHit0Relativeto18 = hitArea2.relativeTo;
                                        rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + hitArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    rpHit0Var534 = false;
                                }
                                var rpHit0Var592: Bool;
                                if (rpHit0Var534) {
                                    var rpHit0Var537: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var537 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto19: Entity;
                                            rpHit0Relativeto19 = hitArea2.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto20: Entity;
                                            rpHit0Relativeto20 = hitArea2.relativeTo;
                                            rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - hitArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    rpHit0Var592 = false;
                                }
                                if (rpHit0Var592) {
                                    var rpHit0Var595: Float;
                                    if (hitArea2.relativeTo == null) {
                                        rpHit0Var595 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto21: Entity;
                                            rpHit0Relativeto21 = hitArea2.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var rpHit0Relativeto22: Entity;
                                            rpHit0Relativeto22 = hitArea2.relativeTo;
                                            rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var113 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + hitArea2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var113 = false;
                                }
                            }
                        }
                    } else {
                        var113 = false;
                    }
                    if (var113) {
                        var var735: pr.Level = this._level;
                        var fx2: Fx = this._level.fx;
                        var cx16: Int = this.cx;
                        var cx17: Float = this.cx;
                        var xr9: Float = this.xr;
                        var var740: Float = cx17 + this.xr;
                        var cy30: Int = this.cy;
                        var cy31: Float = this.cy;
                        var yr16: Float = this.yr;
                        var var748: Float = (cy31 + this.yr) * 24.0;
                        var hei9: Float = this.hei;
                        var var752: Float = var748 - this.hei * 0.5;
                        var e1Cx15: Int = e1.cx;
                        var e1Cx16: Float = e1.cx;
                        var e1Xr8: Float = e1.xr;
                        var var756: Float = e1Cx16 + e1.xr;
                        var e1Cy15: Int = e1.cy;
                        var e1Cy16: Float = e1.cy;
                        var e1Yr8: Float = e1.yr;
                        var var764: Float = (e1Cy16 + e1.yr) * 24.0;
                        var e1Hei12: Float = e1.hei;
                        fx2.lightningBolt(var740 * 24.0, var752, var756 * 24.0, var764 - e1.hei * 0.5, 5.0 + Math.random() * 5.0, 16762368, 16711680, 1.1, null, null);
                        var rpTier = this.brutalityTier;
                            var survivalTier2: Int = this.survivalTier;
                        var var779: Int = rpTier + this.survivalTier;
                        var tacticTier2: Int = this.tacticTier;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, Std.int((var779 + this.tacticTier) / 3.0));
                        a.addTag(7);
                        a.addTag(14);
                        a.addTag(9);
                        a.disableOneWayProtection = true;
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            }
            if (!this.cd._hasSetF(-2107637760, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.shocker((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 15536702, 6770608);
            }
            if (!this.cd.fastCheck.exists(-2105540608)) {
                var cd4: tool.Cooldown = this.cd;
                cd4._setS(-2105540608, (0.08 + Math.random() * 0.039999999999999994), false);
                if (this.pts == null) {
                    var propsDistance: Float = cast(inf.props.distance, Float);
                    var var890: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                    for (var55 in Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance))) {
                        var var56: LevelMap;
                        if (rpOwner._level == null) {
                            var56 = null;
                        } else {
                            var56 = rpOwner._level.map;
                        }
                        var x2: Int = var55.x;
                        var y2: Int = var55.y;
                        var var913: Bool;
                        if (x2 >= 0 && x2 < var56.wid && y2 >= 0 && y2 < var56.hei) {
                            var wid2: Int = var56.wid;
                            var913 = var56.collisions[x2 + y2 * var56.wid] & 1 != 0;
                        } else {
                            var913 = true;
                        }
                        var var915: Bool;
                        if (!var913) {
                            var915 = false;
                        } else {
                            var var58: LevelMap;
                            if (rpOwner._level == null) {
                                var58 = null;
                            } else {
                                var58 = rpOwner._level.map;
                            }
                            var x3: Int = var55.x;
                            var var920: Int = var55.x - 1;
                            var y3: Int = var55.y;
                            var var936: Bool;
                            if (var920 >= 0 && var920 < var58.wid && y3 >= 0 && y3 < var58.hei) {
                                var wid3: Int = var58.wid;
                                var936 = var58.collisions[var920 + y3 * var58.wid] & 1 != 0;
                            } else {
                                var936 = true;
                            }
                            var var958: Bool;
                            if (var936) {
                                var var63: LevelMap;
                                if (rpOwner._level == null) {
                                    var63 = null;
                                } else {
                                    var63 = rpOwner._level.map;
                                }
                                var x4: Int = var55.x;
                                var var941: Int = var55.x + 1;
                                var y4: Int = var55.y;
                                var var957: Bool;
                                if (var941 >= 0 && var941 < var63.wid && y4 >= 0 && y4 < var63.hei) {
                                    var wid4: Int = var63.wid;
                                    var957 = var63.collisions[var941 + y4 * var63.wid] & 1 != 0;
                                } else {
                                    var957 = true;
                                }
                                var958 = !var957;
                            } else {
                                var958 = true;
                            }
                            var var982: Bool;
                            if (!var958) {
                                var var960: LevelMap;
                                if (rpOwner._level == null) {
                                    var960 = null;
                                } else {
                                    var960 = rpOwner._level.map;
                                }
                                var x5: Int = var55.x;
                                var y5: Int = var55.y;
                                var var965: Int = var55.y - 1;
                                var var67: Bool;
                                if (x5 >= 0 && x5 < var960.wid && var965 >= 0 && var965 < var960.hei) {
                                    var wid5: Int = var960.wid;
                                    var67 = var960.collisions[x5 + var965 * var960.wid] & 1 != 0;
                                } else {
                                    var67 = true;
                                }
                                var982 = !var67;
                            } else {
                                var982 = true;
                            }
                            if (!var982) {
                                var var984: LevelMap;
                                if (rpOwner._level == null) {
                                    var984 = null;
                                } else {
                                    var984 = rpOwner._level.map;
                                }
                                var x6: Int = var55.x;
                                var y6: Int = var55.y;
                                var var989: Int = var55.y + 1;
                                var var1006: Bool;
                                if (x6 >= 0 && x6 < var984.wid && var989 >= 0 && var989 < var984.hei) {
                                    var wid6: Int = var984.wid;
                                    var1006 = var984.collisions[x6 + var989 * var984.wid] & 1 != 0;
                                } else {
                                    var1006 = true;
                                }
                                var915 = !var1006;
                            } else {
                                var915 = true;
                            }
                        }
                        if (var915) {
                            var890.push(var55);
                        }
                    }
                    var var1013: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
                    for (var1017 in var890) {
                        var x7: Int = var1017.x;
                        var y7: Int = var1017.y;
                        var1013.push(new tool.CPoint(x7, var1017.y));
                    }
                    this.pts = var1013;
                }
                if (this.pts.length > 1) {
                    var i: Int = 0;
                    var var1030: Int = 1 + Std.random(2);
                    while (i < var1030) {
                        i++;
                        var pts2: Array<tool.CPoint> = cast this.pts;
                        var pt: tool.CPoint = this.pts[Std.random(this.pts.length)];
                        var ptCx: Int = pt.cx;
                        var tx: Float = (pt.cx + 0.5) * 24.0;
                        var ptCy: Int = pt.cy;
                        var ty: Float = (pt.cy + 0.5) * 24.0;
                        var var1048: pr.Level = this._level;
                        var fx3: Fx = this._level.fx;
                        var cx18: Int = this.cx;
                        var cx19: Float = this.cx;
                        var xr10: Float = this.xr;
                        var var1053: Float = cx19 + this.xr;
                        var cy32: Int = this.cy;
                        var cy33: Float = this.cy;
                        var yr17: Float = this.yr;
                        var var1059: Float = cy33 + this.yr;
                        var hei10: Float = this.hei;
                        fx3.lightningBolt(var1053 * 24.0, var1059 * 24.0 - this.hei * 0.5, tx, ty, 5.0 + Math.random() * 5.0, 15536702, 4734666, 0.75, null, null);
                    }
                } else {
                    this.pts = null;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shocker.__eclids;
    }

    @:generated public static function __anon_28692(inf: __ClosureCtx_14046, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (inf) { case __ClosureCtx_14046.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(-2116026368, cast((switch (inf) { case __ClosureCtx_14046.Ctx(__param, _, _): __param; }).props.duration, Float) * (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).cd.baseFps, false);
    }
}
