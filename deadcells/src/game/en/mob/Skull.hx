// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Skull extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Skull {
        var e: en.mob.Skull = new en.mob.Skull(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [46437, 32068, 38538];
    public var wallSkill: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var ceilY: Float;
    public var groundY: Float;
    public var floatLineY: Float;
    public var moveDir: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        this.groundY = -1.0;
        this.ceilY = -1.0;
        super(lvl, x, y, "Skull", dmgTier, lifeTier);
        this.floatLineY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.radius = 16.799999999999997;
        this.hei = 0.0;
        super.disableAllPhysics(true);
        super.disableRepellingForS(99999.0, true);
        this.frict = 0.87;
        var cd2: tool.Cooldown = this.cd;
        var var50: Float = Math.ffloor(1.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(127926272);
        if (get2 == null || !(var50 < get2.frames) || !false) {
            if (var50 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var50;
                } else {
                    cdInst = new tool.Cooldown.CdInst(127926272, var50);
                    cd2.fastCheck.set(127926272, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var72: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(130023424);
        if (get3 == null || !(var72 < get3.frames) || !false) {
            if (var72 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var72;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(130023424, var72);
                    cd3.fastCheck.set(130023424, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var105: Float = Math.ffloor(cast(this._infos.props.duration, Float) * cd5.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(132120576);
        if (get4 == null || !(var105 < get4.frames) || !false) {
            if (var105 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var105;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(132120576, var105);
                    cd4.fastCheck.set(132120576, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
        var cd6: tool.Cooldown = this.cd;
        var var136: Float = Math.ffloor(cast(super.getOldSkillInfos("wall").props.triggerDelay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = cd6.fastCheck.get(134217728);
        if (get5 == null || !(var136 < get5.frames) || !false) {
            if (var136 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd6.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd6.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var136;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(134217728, var136);
                    cd6.fastCheck.set(134217728, cdInst4);
                    cd6.cdList.push(cdInst4);
                }
            }
        }
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Skull);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullIdle", 0.5, 0.5, Const.DP_FOREGROUND, true, null, null);
        this.spr.get_anim().registerStateAnim("skullIdle", 0, null, null);
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var e: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_deathmage_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.wallSkill = super.getOldSkillInfos("wall");
    }

    public override function inDetectArea(e: Entity): Bool {
        return false;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onDamage(a);
        if (a.dmgType == DamageType.Physical) {
            var cd2: tool.Cooldown = this.cd;
            var var29: Float = Math.ffloor(0.12 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2143289344);
            if (get2 == null || !(var29 < get2.frames) || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2143289344, var29);
                        cd2.fastCheck.set(2143289344, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var r: Float = super.getDiminishingFactor(56, 1, 4, null);
            super.lockAiS(this.wallSkill.lockAiAfter * r);
            if (r > 0.0) {
                super.cancelVelocities();
            }
            var dirSourceToTarget2: Int = a.dirSourceToTarget();
            var var56: Float = Math.random() * 0.1;
            super.bump(dirSourceToTarget2 * (0.1 + var56), 0.05 + Math.random() * 0.03, null);
        }
    }

    public override function postUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var26: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var34: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var fx2: Fx;
        var var223: Float;
        var groundY2: Float;
        var var43: LevelMap;
        var cx2: Int;
        var var40: Int;
        var fx3: Fx;
        var var284: Float;
        var ceilY2: Float;
        var var289: LevelMap;
        var cx3: Int;
        var var297: Int;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var56: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.052 + this.__uid) * 2.0;
        spr2.posChanged = true;
        spr2.x = var56;
        var spr3: HSprite = this.spr;
        var var70: Float = spr3.y + Math.sin(pr.Game.ME.ftime * 0.03 + this.__uid) * 3.0;
        spr3.posChanged = true;
        spr3.y = var70;
        if (!this.cd.fastCheck.exists(2145386496)) {
            var cd2: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor((0.4 + Math.random() * 1.1) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2145386496);
            if (get2 == null || !(var86 < get2.frames) || !false) {
                if (var86 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var86;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(2145386496, var86);
                        cd2.fastCheck.set(2145386496, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var play2: AnimManager = this.spr.get_anim().play("skullBite", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.4;
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var118: Float = 0.06 * this.cd.baseFps;
        if (cd3.fastCheck.exists(377487360)) {
            var26 = true;
        } else {
            var var125: Float = Math.ffloor(var118 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(377487360);
            if (get3 == null || !(var125 < get3.frames) || !false) {
                if (var125 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var125;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(377487360, var125);
                        cd3.fastCheck.set(377487360, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var26 = false;
        }
        if (!var26 && !ui.Console.ME.flags.exists("test")) {
            this._level.fx.skullTail(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
        var cd4: tool.Cooldown = this.cd;
        var var155: Float = 0.03 * this.cd.baseFps;
        if (cd4.fastCheck.exists(-2147483648)) {
            var34 = true;
        } else {
            var var162: Float = Math.ffloor(var155 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(-2147483648);
            if (get4 == null || !(var162 < get4.frames) || !false) {
                if (var162 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var162;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(-2147483648, var162);
                        cd4.fastCheck.set(-2147483648, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            var34 = false;
        }
        if (!var34) {
            var c1: Int = (this.cd.fastCheck.exists(2143289344) ? 782331 : 16757504);
            var c2: Int = (this.cd.fastCheck.exists(2143289344) ? 1597137 : 14956121);
            if (this.groundY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.groundY, this.dx * 24.0, 0.0, c1, c2, null, null);
                fx2 = this._level.fx;
                var223 = this.cx + this.xr;
                groundY2 = this.groundY;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                cx2 = this.cx;
                var40 = Std.int(this.groundY / 24.0);
                fx2.lightningWallBase(var223 * 24.0, groundY2, c1, c2, cx2 < 0 || cx2 >= var43.wid || var40 < 0 || var40 >= var43.hei || var43.collisions[cx2 + var40 * var43.wid] & 1 != 0);
            }
            if (this.ceilY >= 0.0) {
                this._level.fx.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0, this.ceilY, this.dx * 24.0, 0.0, c1, c2, null, null);
                fx3 = this._level.fx;
                var284 = this.cx + this.xr;
                ceilY2 = this.ceilY;
                if (this._level == null) {
                    var289 = null;
                } else {
                    var289 = this._level.map;
                }
                cx3 = this.cx;
                var297 = Std.int((this.ceilY - 1.0) / 24.0);
                fx3.lightningWallBase(var284 * 24.0, ceilY2, c1, c2, cx3 < 0 || cx3 >= var289.wid || var297 < 0 || var297 >= var289.hei || var289.collisions[cx3 + var297 * var289.wid] & 1 != 0);
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.chargeCircleToDot((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 36.0, 1.0 - this.cd._getRatio(134217728), 15620369, null);
        }
    }

    public function wallHit(e: Entity): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var eCd: tool.Cooldown = e.cd;
        var var27: Float = this.wallSkill.coolDown * e.cd.baseFps;
        if (eCd.fastCheck.exists(-2145386496)) {
            var11 = true;
        } else {
            var var30: Float = Math.ffloor(var27 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(-2145386496);
            if (get2 == null || !(var30 < get2.frames) || !false) {
                if (var30 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var30;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2145386496, var30);
                        eCd.fastCheck.set(-2145386496, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.wallSkill.power, null);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, e);
        }
        if (!Std.is(e, en.Hero) || !this._level.game.hasCinematic()) {
            e.bump(cast(this.wallSkill.props.bump, Float) * this.dir, 0.0, null);
            e.setAffectS(8, cast(this.wallSkill.props.stunTime, Float));
        }
    }

    public override function behaviourAi(): Void {
    }

    public override function fixedUpdate(): Void {
        var var24: LevelMap;
        var var27: LevelMap;
        var distToCeilCase2: Float;
        var var36: LevelMap;
        var var201: LevelMap;
        var distToGroundCase2: Float;
        var var43: LevelMap;
        var var253: LevelMap;
        var var273: Bool;
        var e: tool.Team.TeamIterator;
        var var274: tool.Team;
        var e1: Entity;
        var var52: Int = (this.moveDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var52) {
            this.onDirChange(var52);
        }
        this.dir = var52;
        super.fixedUpdate();
        if (!super.aiLocked() && !super.moveBlocked()) {
            var dx2: Float = this.dx;
            var dir2: Int = this.dir;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsMaxSpeed: Null<Float> = this._infos.props.maxSpeed;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsMaxSpeed2: Null<Float> = this._infos.props.maxSpeed;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var var81: Float = cast(propsMaxSpeed, Float) - (cast(propsMaxSpeed2, Float) - cast(this._infos.props.minSpeed, Float)) * this.cd._getRatio(127926272);
            this.dx = dx2 + dir2 * var81 * super.getMoveSpeedMul();
            var s: Float = 0.04 * super.getMoveSpeedMul();
            if (this.floatLineY + 5.0 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                this.dy -= s;
            } else {
                if ((this.cy + this.yr) * 24.0 - this.hei * 0.5 < this.floatLineY - 5.0) {
                    this.dy += s;
                }
            }
        }
        if (this._level == null) {
            var24 = null;
        } else {
            var24 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (cx2 < 0 || cx2 >= var24.wid || cy2 < 0 || cy2 >= var24.hei || var24.collisions[cx2 + cy2 * var24.wid] & 1 != 0) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
        this.groundY = this.ceilY = -1.0;
        if (!this.cd.fastCheck.exists(134217728)) {
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.map;
            }
            var cx3: Int = this.cx;
            var cy3: Int = this.cy;
            if (!(cx3 < 0 || cx3 >= var27.wid || cy3 < 0 || cy3 >= var27.hei || var27.collisions[cx3 + cy3 * var27.wid] & 1 != 0)) {
                distToCeilCase2 = super.distToCeilCase(null);
                if (cast(this.wallSkill.props.distance, Float) >= distToCeilCase2) {
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    this.ceilY = var36.getCeilY(this.cx, this.cy, null, null) * 24;
                } else {
                    this.ceilY = (this.cy + this.yr) * 24.0 - cast(this.wallSkill.props.distance, Float) * 24.0;
                }
            } else {
                this.ceilY = (this.cy + this.yr) * 24.0 - cast(this.wallSkill.props.distance, Float) * 24.0;
            }
            if (this._level == null) {
                var201 = null;
            } else {
                var201 = this._level.map;
            }
            var cx4: Int = this.cx;
            var cy4: Int = this.cy;
            if (!(cx4 < 0 || cx4 >= var201.wid || cy4 < 0 || cy4 >= var201.hei || var201.collisions[cx4 + cy4 * var201.wid] & 1 != 0)) {
                distToGroundCase2 = super.distToGroundCase();
                if (cast(this.wallSkill.props.distance, Float) >= distToGroundCase2) {
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        var43 = this._level.map;
                    }
                    this.groundY = (var43.getGroundY(this.cx, this.cy) + 1) * 24;
                } else {
                    this.groundY = (this.cy + this.yr) * 24.0 + cast(this.wallSkill.props.distance, Float) * 24.0;
                }
            } else {
                this.groundY = (this.cy + this.yr) * 24.0 + cast(this.wallSkill.props.distance, Float) * 24.0;
            }
        }
        if (!this.cd.fastCheck.exists(134217728)) {
            if (this._level == null) {
                var253 = null;
            } else {
                var253 = this._level.map;
            }
            var cx5: Int = this.cx;
            var cy5: Int = this.cy;
            var273 = !(cx5 < 0 || cx5 >= var253.wid || cy5 < 0 || cy5 >= var253.hei || var253.collisions[cx5 + cy5 * var253.wid] & 1 != 0);
        } else {
            var273 = false;
        }
        if (var273) {
            if (this._team == null) {
                e = null;
            } else {
                var274 = this._team;
                e = var274.opponentsIterator.reset(var274);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.cx != this.cx) {
                    continue;
                }
                if (e1.affects[3].length > 0) {
                    continue;
                }
                if (this.ceilY >= 0.0 && (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= this.ceilY && (this.cy + this.yr) * 24.0 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) {
                    this.wallHit(e1);
                }
                if (this.groundY >= 0.0 && (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= super.get_headY() && this.groundY >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) {
                    this.wallHit(e1);
                }
            }
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16757504, 15812366);
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Skull.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Skull.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ceilY = -1.0;
        this.groundY = -1.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
