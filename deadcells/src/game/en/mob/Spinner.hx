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
    }, true, null);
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
    }, true, null);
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
    }, true, null);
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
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
        atk.dynOnExecute = (__anon_28789).bind(__ClosureCtx_14171.Ctx(inf, atk, this), _);
        this.hitArea = new tool.Area(inf.radius * 2.0 * 24.0, cast 48);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function postUpdate(): Void {
        var var10: Bool;
        var var39: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2088763392)) {
            var spr2: HSprite = this.spr;
            var var25: Float = Math.sin(this.spin * 0.6) * this.sprScaleX;
            spr2.posChanged = true;
            spr2.scaleX = var25;
            this.spin += super.get_tmod();
            var cd2: tool.Cooldown = this.cd;
            var var33: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1375731712)) {
                var10 = true;
            } else {
                var39 = Math.ffloor(var33 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1375731712);
                if (get2 == null || var39 >= get2.frames || !false) {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1375731712, var39);
                            cd2.fastCheck.set(1375731712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            if (!var10) {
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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2088763392);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.setAffectS(8, cast(super.getOldSkillInfos("spin").props.stunTime, Float), 0.0, null);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var cd2: tool.Cooldown;
        var var67: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var dir2: Int;
        var var87: Float;
        var var91: Float;
        var var93: Int;
        var pf: Platform;
        var var100: Float;
        var var107: Int;
        var var117: Float;
        var var122: Int;
        var var131: Float;
        var var134: Float;
        var var138: Float;
        var var141: Int;
        var pf2: Platform;
        var var148: Float;
        var atk: tool.atk.AttackData;
        var e: tool.Team.TeamIterator;
        var var156: tool.Team;
        var e1: Entity;
        var hitArea2: tool.Area;
        var var167: Float;
        var relativeTo2: Entity;
        var var198: Float;
        var relativeTo3: Entity;
        var var46: Bool;
        var var230: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var47: Bool;
        var var290: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var164: Bool;
        var var352: Float;
        var relativeTo8: Entity;
        var var378: Float;
        var relativeTo9: Entity;
        var var403: Bool;
        var var405: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var458: Bool;
        var var460: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var518: Float;
        var relativeTo14: Entity;
        var var534: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var576: Float;
        var var586: Float;
        var var615: Float;
        var relativeTo17: Entity;
        var var645: Float;
        var relativeTo18: Entity;
        var var673: Bool;
        var var676: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var731: Bool;
        var var734: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var801: Float;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-2088763392) && !this.cd.fastCheck.exists(-2086666240) && !super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                inf = super.getOldSkillInfos("spin");
                cd2 = this.cd;
                var67 = Math.ffloor(cast(inf.props.tick, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2086666240);
                if (get2 == null || var67 >= get2.frames || !false) {
                    if (var67 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var67;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2086666240, var67);
                            cd2.fastCheck.set(-2086666240, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                dir2 = this.dir;
                if (super.get_pf() == null) {
                    var87 = 0.0;
                } else {
                    var91 = this.cx + this.xr;
                    if (dir2 == -1) {
                        var93 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var93 = pf.left + pf.wid - 1 + 1;
                    }
                    var100 = var91 - var93;
                    var87 = (var100 < 0.0 ? -var100 : var100);
                }
                if (var87 <= 2.0) {
                    var107 = (this.dir * -1 >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var107) {
                        this.onDirChange(var107);
                    }
                    this.dir = var107;
                }
                var117 = this.dir * cast(inf.props.bump, Float) * super.getMoveSpeedMul();
                if (this.life > 0 && !this.destroyed) {
                    var122 = (var117 > 0.0 ? 1 : -1);
                    var131 = 0.5 + (this.dx + this.bdx + (var117 < 0.0 ? -var117 : var117)) * 5.0;
                    if (super.get_pf() == null) {
                        var134 = 0.0;
                    } else {
                        var138 = this.cx + this.xr;
                        if (var122 == -1) {
                            var141 = super.get_pf().left;
                        } else {
                            pf2 = super.get_pf();
                            var141 = pf2.left + pf2.wid - 1 + 1;
                        }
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
                atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                if (this._team == null) {
                    e = null;
                } else {
                    var156 = this._team;
                    e = var156.opponentsIterator.reset(var156);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    hitArea2 = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var167 = hitArea2.x;
                                } else {
                                    relativeTo2 = hitArea2.relativeTo;
                                    var167 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (var167 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var198 = hitArea2.x;
                                    } else {
                                        relativeTo3 = hitArea2.relativeTo;
                                        var198 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var46 = var198 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var46 = false;
                                }
                                if (var46) {
                                    if (hitArea2.relativeTo == null) {
                                        var230 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo4 = hitArea2.relativeTo;
                                            var230 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo5 = hitArea2.relativeTo;
                                            var230 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var47 = var230 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var47 = false;
                                }
                                if (var47) {
                                    if (hitArea2.relativeTo == null) {
                                        var290 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo6 = hitArea2.relativeTo;
                                            var290 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo7 = hitArea2.relativeTo;
                                            var290 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var164 = var290 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var164 = false;
                                }
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var352 = hitArea2.x;
                                } else {
                                    relativeTo8 = hitArea2.relativeTo;
                                    var352 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (var352 >= (e1.cx + e1.xr) * 24.0 - e1.radius - hitArea2.widPx * 0.5) {
                                    if (hitArea2.relativeTo == null) {
                                        var378 = hitArea2.x;
                                    } else {
                                        relativeTo9 = hitArea2.relativeTo;
                                        var378 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var403 = var378 < (e1.cx + e1.xr) * 24.0 + e1.radius + hitArea2.widPx * 0.5;
                                } else {
                                    var403 = false;
                                }
                                if (var403) {
                                    if (hitArea2.relativeTo == null) {
                                        var405 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo10 = hitArea2.relativeTo;
                                            var405 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo11 = hitArea2.relativeTo;
                                            var405 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var458 = var405 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - hitArea2.heiPx * 0.5;
                                } else {
                                    var458 = false;
                                }
                                if (var458) {
                                    if (hitArea2.relativeTo == null) {
                                        var460 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = hitArea2.relativeTo;
                                            var460 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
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
                                if (hitArea2.relativeTo == null) {
                                    var518 = hitArea2.x;
                                } else {
                                    relativeTo14 = hitArea2.relativeTo;
                                    var518 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (hitArea2.relativeTo == null) {
                                    var534 = hitArea2.y;
                                } else {
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo15 = hitArea2.relativeTo;
                                        var534 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo16 = hitArea2.relativeTo;
                                        var534 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var576 = (e1.cx + e1.xr) * 24.0;
                                var586 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var164 = (var518 - var576) * (var518 - var576) + (var534 - var586) * (var534 - var586) <= (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (hitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var615 = hitArea2.x;
                                } else {
                                    relativeTo17 = hitArea2.relativeTo;
                                    var615 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var615 - hitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var645 = hitArea2.x;
                                    } else {
                                        relativeTo18 = hitArea2.relativeTo;
                                        var645 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var673 = (e1.cx + e1.xr) * 24.0 < var645 + hitArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var673 = false;
                                }
                                if (var673) {
                                    if (hitArea2.relativeTo == null) {
                                        var676 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = hitArea2.relativeTo;
                                            var676 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo20 = hitArea2.relativeTo;
                                            var676 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var731 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var676 - hitArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var731 = false;
                                }
                                if (var731) {
                                    if (hitArea2.relativeTo == null) {
                                        var734 = hitArea2.y;
                                    } else {
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo21 = hitArea2.relativeTo;
                                            var734 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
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
                            var801 = cast(inf.props.stunTime, Float) * e1.getDiminishingFactor(2, 1, 6, null);
                            e1.setAffectS(8, var801, 0.0, null);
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
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd;
        var var5: Float = cast((switch (inf) { case __ClosureCtx_14171.Ctx(__param, _, _): __param; }).props.duration, Float) + 0.01;
        var5 *= (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.baseFps;
        var var35: Float = Math.ffloor(var5 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2088763392);
        if (get2 == null || var35 >= get2.frames || !false) {
            if (var35 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var35;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2088763392, var35);
                    cd2.fastCheck.set(-2088763392, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var get3: tool.Cooldown.CdInst = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.fastCheck.get(-2088763392);
        var var52: en.mob.Spinner = (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; });
        if (get3 == null) {
            var5 = 0.0;
        } else {
            var5 = get3.frames;
        }
        var5 /= (switch (inf) { case __ClosureCtx_14171.Ctx(_, _, __param): __param; }).cd.baseFps;
        var52.setAffectS(6, var5, 0.0, null);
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
