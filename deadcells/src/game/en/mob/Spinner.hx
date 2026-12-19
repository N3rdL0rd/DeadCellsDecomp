// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_14171;
class Spinner extends en.Mob {
    public static var __eclids: Array<Int> = [52410, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Spinner);

    public var hitArea: tool.Area;
    public var spin: Float;
    public var spinning: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spinner", dmgTier, lifeTier);
        this.hei = 96.0;
        this.radius = 31.200000000000003;
        this.spin = 0.0;
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spinner {
        var e: en.mob.Spinner = new en.mob.Spinner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/spinner.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/spinner_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var32: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var32;
        spr2.posChanged = true;
        spr2.scaleY = var32;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
            return true;
        }
        return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var loader: LevelMap;
        var var25: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var var52: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var63: Int;
        if (this.cd.fastCheck.exists(65011712)) {
            if (this._level != null) {
                if (this._level == null) {
                    loader = null;
                } else {
                    loader = this._level.map;
                }
                if (loader != null) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var28 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var25.wid || var28 < 0 || var28 >= var25.hei || var25.collisions[arg0Cx + var28 * var25.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var10 = null;
                        } else {
                            var10 = this._level.map;
                        }
                        if (arg0Yr >= var10.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var52 = null;
                        } else {
                            var52 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    arg0Cx2 = this.cx;
                    arg0Cy = this.cy;
                    if (arg0Cx2 >= 0 && arg0Cx2 < var52.wid && arg0Cy >= 0 && arg0Cy < var52.hei) {
                        var63 = var52.collisions[arg0Cx2 + arg0Cy * var52.wid];
                    } else {
                        return false;
                    }
                    return var63 & 512 != 0;
                }
            }
            return false;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        var old: Float = this.bumpResistance;
        super.setElite(disableEliteSkill);
        this.bumpResistance = old;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("spin");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(9.0, 2.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).stopOnLastFrame();
        atk.playChargeSfx(null, null, false, 0.0, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_28789(__ClosureCtx_14171.Ctx(inf, atk, this), __lam0); };
        this.hitArea = new tool.Area(inf.radius * 2.0 * 24.0, cast 48);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2088763392)) {
            var spr2: HSprite = this.spr;
            var var25: Float = Math.sin(this.spin * 0.6) * this.sprScaleX;
            spr2.posChanged = true;
            spr2.scaleX = var25;
            this.spin += super.get_tmod();
            if (!this.cd._hasSetF(1375731712, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.spinner(this, super.getOldSkillInfos("spin").radius * 24.0);
            }
        } else {
            this.spin = 0.0;
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "attacking") {
            this.stopSpin();
        }
    }

    public function stopSpin(): Void {
        this.spinning = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(-2088763392);
        super.setAffectS(8, cast(super.getOldSkillInfos("spin").props.stunTime, Float));
        this._level.fx.spinnerEnd(this);
        super.removeAllAffects(6);
        this.diminishingReturns[2] = 0;
        this.diminishingReturnsTimers[2] = 0.0;
    }

    public function isSpinning(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.fastCheck.exists(-2088763392);
        }
        return false;
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.3 : 1.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-2088763392) && !this.cd.fastCheck.exists(-2086666240) && !super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                inf = super.getOldSkillInfos("spin");
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-2086666240, cast(inf.props.tick, Float) * this.cd.baseFps, false);
                var dir2: Int;
                dir2 = this.dir;
                var var87: Float;
                if (super.get_pf() == null) {
                    var87 = 0.0;
                } else {
                    var var91: Float;
                    var91 = this.cx + this.xr;
                    var var93: Int;
                    if (dir2 == -1) {
                        var93 = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        var93 = pf.left + pf.wid - 1 + 1;
                    }
                    var var100: Float;
                    var100 = var91 - var93;
                    var87 = (var100 < 0.0 ? -var100 : var100);
                }
                if (var87 <= 2.0) {
                    var var107: Int;
                    var107 = (this.dir * -1 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var107) {
                        this.onDirChange(var107);
                    }
                    this.dir = var107;
                }
                var var117: Float;
                var117 = this.dir * cast(inf.props.bump, Float) * super.getMoveSpeedMul();
                if (this.life > 0 && !this.destroyed) {
                    var var122: Int;
                    var122 = (var117 > 0.0 ? 1 : -1);
                    var var131: Float;
                    var131 = 0.5 + (this.dx + this.bdx + (var117 < 0.0 ? -var117 : var117)) * 5.0;
                    var var134: Float;
                    if (super.get_pf() == null) {
                        var134 = 0.0;
                    } else {
                        var var138: Float;
                        var138 = this.cx + this.xr;
                        var var141: Int;
                        if (var122 == -1) {
                            var141 = super.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = super.get_pf();
                            var141 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var var148: Float;
                        var148 = var138 - var141;
                        var134 = (var148 < 0.0 ? -var148 : var148);
                    }
                    if (var131 < var134) {
                        super.bump(var117, 0.0, true);
                    }
                }
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var156: tool.Team;
                    var156 = this._team;
                    e = var156.opponentsIterator.reset(var156);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var hitArea2: tool.Area;
                    hitArea2 = this.hitArea;
                    var var164: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                var var167: Float;
                                if (hitArea2.relativeTo == null) {
                                    var167 = hitArea2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = hitArea2.relativeTo;
                                    var167 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var46: Bool;
                                if (var167 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var198: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var198 = hitArea2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = hitArea2.relativeTo;
                                        var198 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var46 = var198 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var46 = false;
                                }
                                var var47: Bool;
                                if (var46) {
                                    var var230: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var230 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = hitArea2.relativeTo;
                                            var230 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = hitArea2.relativeTo;
                                            var230 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var47 = var230 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var47 = false;
                                }
                                if (var47) {
                                    var var290: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var290 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = hitArea2.relativeTo;
                                            var290 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = hitArea2.relativeTo;
                                            var290 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var164 = var290 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var164 = false;
                                }
                            } else {
                                var var352: Float;
                                if (hitArea2.relativeTo == null) {
                                    var352 = hitArea2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = hitArea2.relativeTo;
                                    var352 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var403: Bool;
                                if (var352 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx * 0.5) {
                                    var var378: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var378 = hitArea2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = hitArea2.relativeTo;
                                        var378 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var403 = var378 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx * 0.5;
                                } else {
                                    var403 = false;
                                }
                                var var458: Bool;
                                if (var403) {
                                    var var405: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var405 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = hitArea2.relativeTo;
                                            var405 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = hitArea2.relativeTo;
                                            var405 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var458 = var405 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.heiPx * 0.5;
                                } else {
                                    var458 = false;
                                }
                                if (var458) {
                                    var var460: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var460 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = hitArea2.relativeTo;
                                            var460 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = hitArea2.relativeTo;
                                            var460 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var164 = var460 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea2.heiPx * 0.5;
                                } else {
                                    var164 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                var var518: Float;
                                if (hitArea2.relativeTo == null) {
                                    var518 = hitArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = hitArea2.relativeTo;
                                    var518 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var534: Float;
                                if (hitArea2.relativeTo == null) {
                                    var534 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = hitArea2.relativeTo;
                                        var534 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = hitArea2.relativeTo;
                                        var534 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var var576: Float;
                                var576 = (e1.cx + e1.xr) * 24.0;
                                var var586: Float;
                                var586 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var164 = (var518 - var576) * (var518 - var576) + (var534 - var586) * (var534 - var586) <= (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var615: Float;
                                if (hitArea2.relativeTo == null) {
                                    var615 = hitArea2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = hitArea2.relativeTo;
                                    var615 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var673: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= var615 - hitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    var var645: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var645 = hitArea2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = hitArea2.relativeTo;
                                        var645 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var673 = (e1.cx + e1.xr) * 24.0 < var645 + hitArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var673 = false;
                                }
                                var var731: Bool;
                                if (var673) {
                                    var var676: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var676 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = hitArea2.relativeTo;
                                            var676 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = hitArea2.relativeTo;
                                            var676 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var731 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var676 - hitArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var731 = false;
                                }
                                if (var731) {
                                    var var734: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var734 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = hitArea2.relativeTo;
                                            var734 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = hitArea2.relativeTo;
                                            var734 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var164 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var734 + hitArea2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var164 = false;
                                }
                            }
                        }
                    } else {
                        var164 = false;
                    }
                    if (var164) {
                        tool.atk.AttackUtils.hit(atk, e1);
                        if (atk.isSuccess()) {
                            var var801: Float;
                            var801 = cast(inf.props.stunTime, Float) * e1.getDiminishingFactor(2, 1, 6, null);
                            e1.setAffectS(8, var801);
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
        if (!super.aiLocked() && !super.hasSkillCharging() && this.spr.groupName == "atkLoad") {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (this.cd.fastCheck.exists(-2088763392)) {
            if (!super.isUnconscious()) {
                if (this.affects[23].length > 0) {
                    this.stopSpin();
                }
            } else {
                this.stopSpin();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spinner.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Spinner.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var spin2: Float = this.spin;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), spin2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, spin2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("spin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Spinner.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.spin = float;
    }

    public static function __anon_28789(inf: __ClosureCtx_14171, atk: Float): Void {
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd;
        var var5: Float = cast((switch (inf) { case __ClosureCtx_14171.Ctx(__param, _, _): __param; }).props.duration, Float) + 0.01;
        var5 *= (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.baseFps;
        cd2._setF(-2088763392, var5, false);
        var get3: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.fastCheck.get(-2088763392);
        var var52: en.mob.Spinner = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; });
        if (get3 == null) {
            var5 = 0.0;
        } else {
            var5 = get3.frames;
        }
        var5 /= (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.baseFps;
        var52.setAffectS(6, var5);
        (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).spr.get_anim().play("atk", null, null).loop(null);
        var get4: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.fastCheck.get(-2088763392);
        var var67: en.mob.Spinner = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; });
        if (get4 == null) {
            var5 = 0.0;
        } else {
            var5 = get4.frames;
        }
        var5 /= (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.baseFps;
        var5 += 0.2;
        var67.lockAiS(var5);
        (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).spinning = true;
        (switch (inf) { case __ClosureCtx_14171.Ctx(_, __param, _): __param; }).playReleaseSfx(1.0, (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).isSpinning, false, 0.5, null);
    }
}
