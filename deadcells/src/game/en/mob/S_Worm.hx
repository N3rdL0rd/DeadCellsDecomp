// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class S_Worm extends en.Mob {
    public static var __eclids: Array<Int> = [29468, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_Worm);

    public var scaleDist: Float;
    public var oldDir: Int;
    public var volte: Float;
    public var teleportTo: tool.CPoint;
    public var idleAnim: String;
    public var atkLoadAnim: String;
    public var atkAnim: String;
    public var trailColor: Int;
    public var crawl: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        this.crawl = 0.0;
        this.scaleDist = 0.0;
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.oldDir = this.dir;
        this.volte = -1.0;
        this.radius = 18.0;
        this.hei = 30.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int): en.mob.S_Worm {
        var e: en.mob.S_Worm = new en.mob.S_Worm(lvl, x, y, kind, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.idleAnim == null) {
            this.idleAnim = "worm";
        }
        if (this.atkAnim == null) {
            this.atkAnim = "wormAtk";
        }
        if (this.atkLoadAnim == null) {
            this.atkLoadAnim = "wormAtkLoad";
        }
        this.trailColor = 3238995;
        super.initSprite(Assets.gameElements, this.idleAnim, 0.5, cast 1, null, null, null, null);
        this.spr.get_anim().registerStateAnim(this.idleAnim, 0, null, null, true, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var var2: LevelMap;
        var var23: LevelMap;
        var arg0Cx: Int;
        var var25: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var var48: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var var59: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var23 = null;
                } else {
                    var23 = this._level.map;
                }
                arg0Cx = this.cx;
                var25 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var23.wid || var25 < 0 || var25 >= var23.hei || var23.collisions[arg0Cx + var25 * var23.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    if (arg0Yr >= var8.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        return true;
                    }
                }
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                } else {
                    return false;
                }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < var48.wid && arg0Cy >= 0 && arg0Cy < var48.hei) {
                    var59 = var48.collisions[arg0Cx2 + arg0Cy * var48.wid];
                } else {
                    return false;
                }
                return var59 & 512 != 0;
            }
        }
        return false;
    };
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        var var1: en.mob.S_Worm = this;
        var1.dx *= 0.25;
        this.spr.get_anim().play(this.atkLoadAnim, null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var anim: AnimManager = this.spr.get_anim();
        anim.play(this.atkAnim, null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, null, null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        var jump: OldSkill = super.createOldSkill(inf1.id, null);
        jump.dynOnExecute = (this_) -> {
        this.spr.get_anim().play(this.atkLoadAnim, null, null);
        this.get_mvWalk().hJump(this.dir * (cast(inf1.props.distance, Float) + 1.0), 0.7 + Math.random() * 0.30000000000000004, 0.4, true);
        jump.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        jump.useSoundsFromMob(inf1);
        jump.dynOnChargeStart = () -> this.spr.get_anim().play(this.atkAnim, null, null).loop(null);
        jump.dynOnChargeComplete = () -> this.spr.get_anim().stopWithStateAnims();
        jump.dynOnInterrupt = (_arg) -> this.spr.get_anim().stopWithStateAnims();
        jump.setTimers(inf1.charge, inf1.coolDown, null);
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpAbove");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.dynOnExecute = (this_) -> {
        this.get_mvWalk().hJump(this.dir * (cast(inf2.props.distance, Float) + 1.0), 2.0, 0.4, false);
        this.disableRepellingForS(3.0, true);
        s.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        s.useSoundsFromMob(inf2);
        s.dynOnChargeStart = () -> this.spr.get_anim().play(this.atkAnim, null, null).loop(null);
        s.dynOnChargeComplete = () -> this.spr.get_anim().stopWithStateAnims();
        s.dynOnInterrupt = (_arg) -> this.spr.get_anim().stopWithStateAnims();
        s.setTimers(inf2.charge, inf2.coolDown, null);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var s1: OldSkill = super.createOldSkill(inf3.id, function(_arg: Float) {
        var var49: Int;
        this._level.fx.dirtTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 5222535);
        if (this.cx < this.teleportTo.cx) {
            var49 = 1;
        } else {
            if (this.teleportTo.cx < this.cx) {
                var49 = -1;
            } else {
                var49 = this.dir;
            }
        }
        var var54: Int = (var49 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var54) {
            this.onDirChange(var54);
        }
        this.dir = var54;
        this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    });
        s1.setTimers(inf3.charge, inf3.coolDown, null);
        s1.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 9711313);
        s1.dynOnChargeStart = () -> {
        var var65: Float;
        var var67: Float;
        var var76: Float;
        var var92: Float;
        var var31: Bool;
        var eCd: tool.Cooldown;
        var var112: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var1: en.mob.S_Worm = this;
        var1.dx *= 0.25;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 29468) : Array<en.mob.S_Worm>)) {
            if (e != this) {
                if (e == null) {
                    var65 = 99999.0;
                } else {
                    if (e == null) {
                        var67 = 99999.0;
                    } else {
                        var76 = this.cx + this.xr - (e.cx + e.xr);
                        var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var67 = var76 * var76 + var92 * var92;
                    }
                    var65 = Math.sqrt(var67);
                }
                var31 = var65 <= 5.0;
            } else {
                var31 = false;
            }
            if (var31) {
                eCd = e.cd;
                var112 = Math.ffloor(cast(inf3.props.stunTime, Float) * (0.8 + Math.random() * 0.3999999999999999) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2097152000);
                if (get2 != null && var112 < get2.frames && false) {
                    continue;
                }
                if (var112 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var112;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-2097152000, var112);
                        eCd.fastCheck.set(-2097152000, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var13: Bool;
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero) || a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var13 = false;
        } else {
            var random2: Int = Std.random(100);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var13 = random2 < cast(this._infos.props.directHitStunChance, Float) * 100.0;
        }
        if (var13 && a.dmgType == DamageType.Physical) {
            super.setAffectS(8, 0.2 + Math.random() * 0.3, 0.0, null);
        }
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        super.enableRepelling();
    }

    public override function postUpdate(): Void {
        var spr3: HSprite;
        var var13: LevelMap;
        var var54: LevelMap;
        var cx2: Int;
        var var58: Int;
        var yr2: Float;
        var var16: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var85: LevelMap;
        var var87: Int;
        var var88: Int;
        var var134: Float;
        super.postUpdate();
        if (this.oldDir != this.dir) {
            this.volte = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volte >= 0.0) {
            this.volte += 0.15 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var var43: Float = this.dir * (1.0 - 0.45 * Math.sin(3.14 * this.volte));
            spr2.posChanged = true;
            spr2.scaleX = var43;
            if (this.volte < 0.5) {
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.scaleX *= -1.0;
            }
            if (this.volte >= 1.0) {
                this.volte = -1.0;
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            if (var13 != null) {
                if (this._level == null) {
                    var54 = null;
                } else {
                    var54 = this._level.map;
                }
                cx2 = this.cx;
                var58 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var54.wid || var58 < 0 || var58 >= var54.hei || var54.collisions[cx2 + var58 * var54.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var16 = null;
                    } else {
                        var16 = this._level.map;
                    }
                    groundYr = var16.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var85 = null;
                            } else {
                                var85 = this._level.map;
                            }
                            var87 = this.cx;
                            var88 = this.cy;
                            var22 = var87 >= 0 && var87 < var85.wid && var88 >= 0 && var88 < var85.hei && var85.collisions[var87 + var88 * var85.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var85 = null;
                        } else {
                            var85 = this._level.map;
                        }
                        var87 = this.cx;
                        var88 = this.cy;
                        var22 = var87 >= 0 && var87 < var85.wid && var88 >= 0 && var88 < var85.hei && var85.collisions[var87 + var88 * var85.wid] & 512 != 0;
                    } else {
                        var22 = false;
                    }
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        if (var22 && super.isWalking() && this.volte < 0.0) {
            var spr4: HSprite = this.spr;
            var var113: Float = spr4.scaleX + 0.2 * Math.cos(this.scaleDist * 0.3);
            spr4.posChanged = true;
            spr4.scaleX = var113;
            var spr5: HSprite = this.spr;
            var sprScaleX: Float = this.spr.scaleX;
            spr5.posChanged = true;
            spr5.scaleY = 1.0 / (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
            this.scaleDist += super.get_tmod();
        } else {
            this.scaleDist = 0.0;
        }
        var spr6: HSprite = this.spr;
        var rotation2: Float = spr6.rotation;
        if (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            var134 = 0.0;
        } else {
            var134 = -this.dir * 1.6;
        }
        var sprRotation: Float = this.spr.rotation;
        var var137: Float = var134;
        while (var137 < -3.141592653589793) {
            var137 += 6.283185307179586;
        }
        while (var137 > 3.141592653589793) {
            var137 -= 6.283185307179586;
        }
        var var143: Float = sprRotation;
        while (var143 < -3.141592653589793) {
            var143 += 6.283185307179586;
        }
        while (var143 > 3.141592653589793) {
            var143 -= 6.283185307179586;
        }
        var var149: Float = var137 - var143;
        while (var149 < -3.141592653589793) {
            var149 += 6.283185307179586;
        }
        while (var149 > 3.141592653589793) {
            var149 -= 6.283185307179586;
        }
        spr6.posChanged = true;
        spr6.rotation = rotation2 + var149 * 0.4;
    }

    public override function behaviourAi(): Void {
        var var5: LevelMap;
        var var90: LevelMap;
        var cx2: Int;
        var var92: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var114: LevelMap;
        var var116: Int;
        var var117: Int;
        var var132: Bool;
        var var137: LevelMap;
        var var140: LevelMap;
        var cx3: Int;
        var var145: Int;
        var yr3: Float;
        var var165: LevelMap;
        var groundYr2: Float;
        var var196: Bool;
        var var176: LevelMap;
        var var178: Int;
        var var179: Int;
        var aTarget3: Entity;
        var var202: Float;
        var var28: Float;
        var var34: Float;
        var var211: Float;
        var var36: Float;
        var var39: Bool;
        var cd2: tool.Cooldown;
        var var45: Bool;
        var var230: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var244: Bool;
        var pfCells: Array<Int>;
        var pf2: Platform;
        var x: { function hasNext(): Bool; function next(): Int; };
        var x2: Int;
        var dh: tool.DecisionHelper;
        var dhElementsCount: Int;
        var var272: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var56: tool.DecisionHelper.DecisionElement;
        var item2: Dynamic;
        var dhElementsCount2: Int;
        var var296: tool.DecisionHelper.DecisionElement;
        var item3: Dynamic;
        var item4: Int;
        var aTarget4: Entity;
        var var303: Int;
        var var306: tool.DecisionHelper.DecisionElement;
        var dhElementsCount3: Int;
        var var325: tool.DecisionHelper.DecisionElement;
        var item5: Dynamic;
        var item6: Int;
        var aTarget5: Entity;
        var var333: Int;
        var cx4: Int;
        var cx5: Float;
        var var336: Float;
        var cx6: Int;
        var xr2: Float;
        var var342: Bool;
        var aTarget6: Entity;
        var var346: Int;
        var cx7: Int;
        var cx8: Float;
        var var349: Float;
        var cx9: Int;
        var xr3: Float;
        var var57: Bool;
        var var357: tool.DecisionHelper.DecisionElement;
        var dhElementsCount4: Int;
        var var373: tool.DecisionHelper.DecisionElement;
        var item7: Dynamic;
        var item8: Int;
        var aTarget7: Entity;
        var var380: Int;
        var var383: tool.DecisionHelper.DecisionElement;
        var x1: Null<Int>;
        var teleportTo2: tool.CPoint;
        var walkY2: Int;
        var var405: LevelMap;
        var var408: LevelMap;
        var cx10: Int;
        var var413: Int;
        var yr4: Float;
        var var433: LevelMap;
        var var465: Bool;
        var var445: LevelMap;
        var var447: Int;
        var var448: Int;
        var aTarget8: Entity;
        var dir2: Int;
        var var468: Int;
        var var476: Bool;
        var pf3: Platform;
        var cx11: Int;
        var var491: Int;
        var var61: Bool;
        var var504: LevelMap;
        var var507: LevelMap;
        var cx12: Int;
        var var512: Int;
        var yr5: Float;
        var var532: LevelMap;
        var var65: Bool;
        var var544: LevelMap;
        var var546: Int;
        var var547: Int;
        var aTarget9: Entity;
        var dir3: Int;
        var var566: Int;
        var var66: Bool;
        var var575: LevelMap;
        var var579: Int;
        var cy2: Int;
        var var67: Bool;
        var var598: LevelMap;
        var var602: Int;
        var var605: Int;
        var var622: Bool;
        var cd3: tool.Cooldown;
        var cdBaseFps: Float;
        var var69: Bool;
        var var633: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var653: Bool;
        var var660: LevelMap;
        var var663: LevelMap;
        var cx13: Int;
        var var668: Int;
        var yr6: Float;
        var var688: LevelMap;
        var var722: Bool;
        var var702: LevelMap;
        var var704: Int;
        var var705: Int;
        var aTarget10: Entity;
        var dir4: Int;
        var var725: Int;
        var var72: Bool;
        var var738: LevelMap;
        var var742: Int;
        var var745: Int;
        var var762: Bool;
        var var764: LevelMap;
        var var768: Int;
        var var771: Int;
        var var75: Bool;
        var cd4: tool.Cooldown;
        var cdBaseFps2: Float;
        var var76: Bool;
        var var797: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var817: Bool;
        var aTarget11: Entity;
        var dir5: Int;
        var var827: Int;
        var aTarget2: Entity;
        var var841: Float;
        var var843: Float;
        var var851: Float;
        var var864: Float;
        var var874: Bool;
        var pf4: Platform;
        var cx14: Int;
        var var884: Int;
        var var84: Bool;
        var aTarget12: Entity;
        var var897: Float;
        var var899: Float;
        var var909: Float;
        var var924: Float;
        var cx15: Int;
        var pf5: Platform;
        var move2: tool.AutoMove;
        var pf6: Platform;
        var var944: Int;
        var aTargetCx: Int;
        var var947: Int;
        var pf: Platform;
        var move3: tool.AutoMove;
        var left2: Int;
        var aTargetCx2: Int;
        var var958: Int;
        var pf7: Platform;
        if (super.get_pf() != null) {
            if (this._level != null) {
                if (this._level == null) {
                    var5 = null;
                } else {
                    var5 = this._level.map;
                }
                if (var5 != null) {
                    if (this._level == null) {
                        var90 = null;
                    } else {
                        var90 = this._level.map;
                    }
                    cx2 = this.cx;
                    var92 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var90.wid || var92 < 0 || var92 >= var90.hei || var90.collisions[cx2 + var92 * var90.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var114 = null;
                                } else {
                                    var114 = this._level.map;
                                }
                                var116 = this.cx;
                                var117 = this.cy;
                                var21 = var116 >= 0 && var116 < var114.wid && var117 >= 0 && var117 < var114.hei && var114.collisions[var116 + var117 * var114.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var114 = null;
                            } else {
                                var114 = this._level.map;
                            }
                            var116 = this.cx;
                            var117 = this.cy;
                            var21 = var116 >= 0 && var116 < var114.wid && var117 >= 0 && var117 < var114.hei && var114.collisions[var116 + var117 * var114.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            var132 = !var21;
        } else {
            var132 = true;
        }
        if (!var132 && !super.hasSkillCharging()) {
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
            } else {
                if (this._level != null) {
                    if (this._level == null) {
                        var137 = null;
                    } else {
                        var137 = this._level.map;
                    }
                    if (var137 != null) {
                        if (this._level == null) {
                            var140 = null;
                        } else {
                            var140 = this._level.map;
                        }
                        cx3 = this.cx;
                        var145 = this.cy + 1;
                        if (cx3 < 0 || cx3 >= var140.wid || var145 < 0 || var145 >= var140.hei || var140.collisions[cx3 + var145 * var140.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var165 = null;
                            } else {
                                var165 = this._level.map;
                            }
                            groundYr2 = var165.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= groundYr2 && this.dy == 0.0) {
                                var196 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var176 = null;
                                    } else {
                                        var176 = this._level.map;
                                    }
                                    var178 = this.cx;
                                    var179 = this.cy;
                                    var196 = var178 >= 0 && var178 < var176.wid && var179 >= 0 && var179 < var176.hei && var176.collisions[var178 + var179 * var176.wid] & 512 != 0;
                                } else {
                                    var196 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var176 = null;
                                } else {
                                    var176 = this._level.map;
                                }
                                var178 = this.cx;
                                var179 = this.cy;
                                var196 = var178 >= 0 && var178 < var176.wid && var179 >= 0 && var179 < var176.hei && var176.collisions[var178 + var179 * var176.wid] & 512 != 0;
                            } else {
                                var196 = false;
                            }
                        }
                    } else {
                        var196 = false;
                    }
                } else {
                    var196 = false;
                }
                if (var196 && super.get_mvWalk().curJump == null && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf()) {
                    aTarget3 = this.aTarget;
                    if (aTarget3 == null) {
                        var202 = 99999.0;
                    } else {
                        if (aTarget3 == null) {
                            var28 = 99999.0;
                        } else {
                            var34 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var211 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                            var36 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                            var28 = var34 * var34 + (var211 - var36) * (var211 - var36);
                        }
                        var202 = Math.sqrt(var28);
                    }
                    var39 = var202 <= 40.0;
                } else {
                    var39 = false;
                }
                if (var39 && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000)) {
                    cd2 = this.cd;
                    var28 = this.cd.baseFps;
                    if (cd2.fastCheck.exists(-2092957696)) {
                        var45 = true;
                    } else {
                        var230 = Math.ffloor(0.3 * var28 * 1000.0) / 1000.0;
                        get2 = cd2.fastCheck.get(-2092957696);
                        if (get2 == null || var230 >= get2.frames || !false) {
                            if (var230 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var230;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(-2092957696, var230);
                                    cd2.fastCheck.set(-2092957696, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var45 = false;
                    }
                    var244 = !var45;
                } else {
                    var244 = false;
                }
                if (var244 && !super.moveBlocked()) {
                    pfCells = ([] : Array<Int>);
                    pf2 = this.aTarget.get_pf();
                    x = new IntIterator(pf2.left, pf2.left + pf2.wid - 1 + 1);
                    while (x.hasNext()) {
                        x2 = x.next();
                        pfCells.push(x2);
                    }
                    dh = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
                    dhElementsCount = dh.elementsCount;
                    for (var265 in 0...dhElementsCount) {
                        if (!dh.all[var265].out) {
                            var272 = dh.all[var265];
                            score2 = var272.score;
                            var56 = dh.all[var265];
                            item2 = var56.item;
                            var272.score = score2 + (cast(var56.item, Int) == this.aTarget.cx ? -10.0 : 0.0);
                        }
                    }
                    dhElementsCount2 = dh.elementsCount;
                    for (var287 in 0...dhElementsCount2) {
                        if (!dh.all[var287].out) {
                            var296 = dh.all[var287];
                            item3 = var296.item;
                            item4 = cast(var296.item, Int);
                            aTarget4 = this.aTarget;
                            var303 = item4 - this.aTarget.cx;
                            var306 = dh.all[var287];
                            var306.score += ((var303 < 0 ? -var303 : var303) <= 5 ? -5.0 : 0.0);
                        }
                    }
                    dhElementsCount3 = dh.elementsCount;
                    for (var316 in 0...dhElementsCount3) {
                        if (!dh.all[var316].out) {
                            var325 = dh.all[var316];
                            item5 = var325.item;
                            item6 = cast(var325.item, Int);
                            if (this.aTarget.cx < item6) {
                                aTarget5 = this.aTarget;
                                if (aTarget5 == null) {
                                    var333 = this.dir;
                                } else {
                                    cx4 = this.cx;
                                    cx5 = this.cx;
                                    var28 = this.xr;
                                    var336 = cx5 + var28;
                                    cx6 = aTarget5.cx;
                                    var28 = aTarget5.cx;
                                    xr2 = aTarget5.xr;
                                    var28 += aTarget5.xr;
                                    var28 *= 24.0;
                                    var333 = (var28 < var336 * 24.0 ? -1 : 1);
                                }
                                var342 = var333 == -1;
                            } else {
                                var342 = false;
                            }
                            if (!var342) {
                                if (item6 < this.aTarget.cx) {
                                    aTarget6 = this.aTarget;
                                    if (aTarget6 == null) {
                                        var346 = this.dir;
                                    } else {
                                        cx7 = this.cx;
                                        cx8 = this.cx;
                                        var28 = this.xr;
                                        var349 = cx8 + var28;
                                        cx9 = aTarget6.cx;
                                        var28 = aTarget6.cx;
                                        xr3 = aTarget6.xr;
                                        var28 += aTarget6.xr;
                                        var28 *= 24.0;
                                        var346 = (var28 < var349 * 24.0 ? -1 : 1);
                                    }
                                    var57 = var346 == 1;
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = true;
                            }
                            var357 = dh.all[var316];
                            var357.score += (var57 ? 3.0 : 0.0);
                        }
                    }
                    dhElementsCount4 = dh.elementsCount;
                    for (var364 in 0...dhElementsCount4) {
                        if (!dh.all[var364].out) {
                            var373 = dh.all[var364];
                            item7 = var373.item;
                            item8 = cast(var373.item, Int);
                            aTarget7 = this.aTarget;
                            var380 = item8 - this.aTarget.cx;
                            var383 = dh.all[var364];
                            var383.score += -(var380 < 0 ? -var380 : var380);
                        }
                    }
                    x1 = dh.getBest();
                    if (x1 != null) {
                        if (this.teleportTo == null) {
                            this.teleportTo = new tool.CPoint(0, 0);
                        }
                        teleportTo2 = this.teleportTo;
                        walkY2 = this.aTarget.get_pf().walkY;
                        teleportTo2.cx = cast(x1, Int);
                        teleportTo2.cy = walkY2;
                        super.getOldSkill("teleport").prepare(null);
                        return;
                    }
                }
                if (this._level != null) {
                    if (this._level == null) {
                        var405 = null;
                    } else {
                        var405 = this._level.map;
                    }
                    if (var405 != null) {
                        if (this._level == null) {
                            var408 = null;
                        } else {
                            var408 = this._level.map;
                        }
                        cx10 = this.cx;
                        var413 = this.cy + 1;
                        if (cx10 < 0 || cx10 >= var408.wid || var413 < 0 || var413 >= var408.hei || var408.collisions[cx10 + var413 * var408.wid] & 1 != 0) {
                            yr4 = this.yr;
                            if (this._level == null) {
                                var433 = null;
                            } else {
                                var433 = this._level.map;
                            }
                            var28 = var433.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= var28 && this.dy == 0.0) {
                                var465 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var445 = null;
                                    } else {
                                        var445 = this._level.map;
                                    }
                                    var447 = this.cx;
                                    var448 = this.cy;
                                    var465 = var447 >= 0 && var447 < var445.wid && var448 >= 0 && var448 < var445.hei && var445.collisions[var447 + var448 * var445.wid] & 512 != 0;
                                } else {
                                    var465 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var445 = null;
                                } else {
                                    var445 = this._level.map;
                                }
                                var447 = this.cx;
                                var448 = this.cy;
                                var465 = var447 >= 0 && var447 < var445.wid && var448 >= 0 && var448 < var445.hei && var445.collisions[var447 + var448 * var445.wid] & 512 != 0;
                            } else {
                                var465 = false;
                            }
                        }
                    } else {
                        var465 = false;
                    }
                } else {
                    var465 = false;
                }
                if (var465) {
                    aTarget8 = this.aTarget;
                    dir2 = this.dir;
                    if (aTarget8 == null) {
                        var468 = this.dir;
                    } else {
                        var468 = ((aTarget8.cx + aTarget8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var476 = dir2 == var468;
                } else {
                    var476 = false;
                }
                if (var476 && super.get_pf() == this.aTarget.get_pf() && !super.getOldSkill("cc").isReady() && super.getOldSkill("jumpAbove").isReady()) {
                    pf3 = super.get_pf();
                    cx11 = this.cx;
                    if (this.dir == -1) {
                        var491 = cx11 - pf3.left;
                    } else {
                        var491 = pf3.left + pf3.wid - 1 - cx11;
                    }
                    var34 = cast(super.getOldSkillInfos("jumpAbove").props.distance, Float);
                    var61 = var491 >= var34;
                } else {
                    var61 = false;
                }
                if (var61) {
                    super.getOldSkill("jumpAbove").prepare(null);
                } else {
                    if (this._level != null) {
                        if (this._level == null) {
                            var504 = null;
                        } else {
                            var504 = this._level.map;
                        }
                        if (var504 != null) {
                            if (this._level == null) {
                                var507 = null;
                            } else {
                                var507 = this._level.map;
                            }
                            cx12 = this.cx;
                            var512 = this.cy + 1;
                            if (cx12 < 0 || cx12 >= var507.wid || var512 < 0 || var512 >= var507.hei || var507.collisions[cx12 + var512 * var507.wid] & 1 != 0) {
                                yr5 = this.yr;
                                if (this._level == null) {
                                    var532 = null;
                                } else {
                                    var532 = this._level.map;
                                }
                                var34 = var532.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr5 >= var34 && this.dy == 0.0) {
                                    var65 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var544 = null;
                                        } else {
                                            var544 = this._level.map;
                                        }
                                        var546 = this.cx;
                                        var547 = this.cy;
                                        var65 = var546 >= 0 && var546 < var544.wid && var547 >= 0 && var547 < var544.hei && var544.collisions[var546 + var547 * var544.wid] & 512 != 0;
                                    } else {
                                        var65 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var544 = null;
                                    } else {
                                        var544 = this._level.map;
                                    }
                                    var546 = this.cx;
                                    var547 = this.cy;
                                    var65 = var546 >= 0 && var546 < var544.wid && var547 >= 0 && var547 < var544.hei && var544.collisions[var546 + var547 * var544.wid] & 512 != 0;
                                } else {
                                    var65 = false;
                                }
                            }
                        } else {
                            var65 = false;
                        }
                    } else {
                        var65 = false;
                    }
                    if (var65) {
                        aTarget9 = this.aTarget;
                        dir3 = this.dir;
                        if (aTarget9 == null) {
                            var566 = this.dir;
                        } else {
                            var566 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var66 = dir3 == var566;
                    } else {
                        var66 = false;
                    }
                    if (var66) {
                        if (this._level == null) {
                            var575 = null;
                        } else {
                            var575 = this._level.map;
                        }
                        var579 = this.cx + this.dir;
                        cy2 = this.cy;
                        var67 = var579 < 0 || var579 >= var575.wid || cy2 < 0 || cy2 >= var575.hei || var575.collisions[var579 + cy2 * var575.wid] & 1 != 0;
                    } else {
                        var67 = false;
                    }
                    if (var67) {
                        if (this._level == null) {
                            var598 = null;
                        } else {
                            var598 = this._level.map;
                        }
                        var602 = this.cx + this.dir;
                        var605 = this.cy - 1;
                        var622 = !(var602 < 0 || var602 >= var598.wid || var605 < 0 || var605 >= var598.hei || var598.collisions[var602 + var605 * var598.wid] & 1 != 0);
                    } else {
                        var622 = false;
                    }
                    if (var622) {
                        cd3 = this.cd;
                        cdBaseFps = this.cd.baseFps;
                        if (cd3.fastCheck.exists(-2076180480)) {
                            var69 = true;
                        } else {
                            var633 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                            get3 = cd3.fastCheck.get(-2076180480);
                            if (get3 == null || var633 >= get3.frames || !false) {
                                if (var633 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd3.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd3.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var633;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(-2076180480, var633);
                                        cd3.fastCheck.set(-2076180480, cdInst2);
                                        cd3.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var69 = false;
                        }
                        var653 = !var69;
                    } else {
                        var653 = false;
                    }
                    if (var653) {
                        super.bump(this.dir * 0.3, -0.5, null);
                    } else {
                        if (this._level != null) {
                            if (this._level == null) {
                                var660 = null;
                            } else {
                                var660 = this._level.map;
                            }
                            if (var660 != null) {
                                if (this._level == null) {
                                    var663 = null;
                                } else {
                                    var663 = this._level.map;
                                }
                                cx13 = this.cx;
                                var668 = this.cy + 1;
                                if (cx13 < 0 || cx13 >= var663.wid || var668 < 0 || var668 >= var663.hei || var663.collisions[cx13 + var668 * var663.wid] & 1 != 0) {
                                    yr6 = this.yr;
                                    if (this._level == null) {
                                        var688 = null;
                                    } else {
                                        var688 = this._level.map;
                                    }
                                    var36 = var688.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                    if (yr6 >= var36 && this.dy == 0.0) {
                                        var722 = true;
                                    } else {
                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                            if (this._level == null) {
                                                var702 = null;
                                            } else {
                                                var702 = this._level.map;
                                            }
                                            var704 = this.cx;
                                            var705 = this.cy;
                                            var722 = var704 >= 0 && var704 < var702.wid && var705 >= 0 && var705 < var702.hei && var702.collisions[var704 + var705 * var702.wid] & 512 != 0;
                                        } else {
                                            var722 = false;
                                        }
                                    }
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var702 = null;
                                        } else {
                                            var702 = this._level.map;
                                        }
                                        var704 = this.cx;
                                        var705 = this.cy;
                                        var722 = var704 >= 0 && var704 < var702.wid && var705 >= 0 && var705 < var702.hei && var702.collisions[var704 + var705 * var702.wid] & 512 != 0;
                                    } else {
                                        var722 = false;
                                    }
                                }
                            } else {
                                var722 = false;
                            }
                        } else {
                            var722 = false;
                        }
                        if (var722) {
                            aTarget10 = this.aTarget;
                            dir4 = this.dir;
                            if (aTarget10 == null) {
                                var725 = this.dir;
                            } else {
                                var725 = ((aTarget10.cx + aTarget10.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            var72 = dir4 == var725;
                        } else {
                            var72 = false;
                        }
                        if (var72) {
                            if (this._level == null) {
                                var738 = null;
                            } else {
                                var738 = this._level.map;
                            }
                            var742 = this.cx + this.dir;
                            var745 = this.cy + 1;
                            var762 = !(var742 < 0 || var742 >= var738.wid || var745 < 0 || var745 >= var738.hei || var738.collisions[var742 + var745 * var738.wid] & 1 != 0);
                        } else {
                            var762 = false;
                        }
                        if (var762) {
                            if (this._level == null) {
                                var764 = null;
                            } else {
                                var764 = this._level.map;
                            }
                            var768 = this.cx + this.dir;
                            var771 = this.cy + 2;
                            var75 = var768 < 0 || var768 >= var764.wid || var771 < 0 || var771 >= var764.hei || var764.collisions[var768 + var771 * var764.wid] & 1 != 0;
                        } else {
                            var75 = false;
                        }
                        if (var75) {
                            cd4 = this.cd;
                            cdBaseFps2 = this.cd.baseFps;
                            if (cd4.fastCheck.exists(-2076180480)) {
                                var76 = true;
                            } else {
                                var797 = Math.ffloor(cdBaseFps2 * 1000.0) / 1000.0;
                                get4 = cd4.fastCheck.get(-2076180480);
                                if (get4 == null || var797 >= get4.frames || !false) {
                                    if (var797 <= 0.0 && get4 != null) {
                                        if (get4 != null) {
                                            cd4.cdList.remove(get4);
                                            get4.frames = 0.0;
                                            cd4.fastCheck.remove(get4.k);
                                        }
                                    } else {
                                        if (get4 != null) {
                                            get4.frames = var797;
                                        } else {
                                            cdInst3 = new tool.Cooldown.CdInst(-2076180480, var797);
                                            cd4.fastCheck.set(-2076180480, cdInst3);
                                            cd4.cdList.push(cdInst3);
                                        }
                                    }
                                }
                                var76 = false;
                            }
                            var817 = !var76;
                        } else {
                            var817 = false;
                        }
                        if (var817) {
                            super.bump(this.dir * 0.3, -0.2, null);
                        } else {
                            aTarget11 = this.aTarget;
                            dir5 = this.dir;
                            if (aTarget11 == null) {
                                var827 = this.dir;
                            } else {
                                var827 = ((aTarget11.cx + aTarget11.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            if (dir5 == var827) {
                                aTarget2 = this.aTarget;
                                if (aTarget2 == null) {
                                    var841 = 99999.0;
                                } else {
                                    if (aTarget2 == null) {
                                        var843 = 99999.0;
                                    } else {
                                        var851 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                        var864 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                                        var843 = var851 * var851 + var864 * var864;
                                    }
                                    var841 = Math.sqrt(var843);
                                }
                                var874 = var841 >= cast(super.getOldSkillInfos("jump").props.distance, Float);
                            } else {
                                var874 = false;
                            }
                            if (var874 && super.getOldSkill("jump").isReady() && super.get_pf() != null) {
                                pf4 = super.get_pf();
                                cx14 = this.cx;
                                if (this.dir == -1) {
                                    var884 = cx14 - pf4.left;
                                } else {
                                    var884 = pf4.left + pf4.wid - 1 - cx14;
                                }
                                var84 = var884 > 3;
                            } else {
                                var84 = false;
                            }
                            if (var84) {
                                super.getOldSkill("jump").prepare(null);
                            } else {
                                aTarget12 = this.aTarget;
                                if (aTarget12 == null) {
                                    var897 = 99999.0;
                                } else {
                                    if (aTarget12 == null) {
                                        var899 = 99999.0;
                                    } else {
                                        var909 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                                        var924 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget12.cy + aTarget12.yr - 0.020833333333333332 * aTarget12.hei);
                                        var899 = var909 * var909 + var924 * var924;
                                    }
                                    var897 = Math.sqrt(var899);
                                }
                                if (var897 > 2.0) {
                                    if (this.cx < this.aTarget.cx) {
                                        cx15 = this.cx;
                                        pf5 = super.get_pf();
                                        if (cx15 < pf5.left + pf5.wid - 1) {
                                            move2 = this.move;
                                            pf6 = super.get_pf();
                                            var944 = pf6.left + pf6.wid - 1;
                                            aTargetCx = this.aTarget.cx;
                                            if (var944 < aTargetCx) {
                                                var947 = var944;
                                            } else {
                                                var947 = aTargetCx;
                                            }
                                            pf = super.get_pf();
                                            move2.goto(var947, pf.walkY);
                                        }
                                    } else {
                                        if (super.get_pf().left < this.cx) {
                                            move3 = this.move;
                                            left2 = super.get_pf().left;
                                            aTargetCx2 = this.aTarget.cx;
                                            if (aTargetCx2 < left2) {
                                                var958 = left2;
                                            } else {
                                                var958 = aTargetCx2;
                                            }
                                            pf7 = super.get_pf();
                                            move3.goto(var958, pf7.walkY);
                                        }
                                    }
                                } else {
                                    this.move.stop();
                                }
                            }
                        }
                    }
                }
            }
            return;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_Worm.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.S_Worm.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var scaleDist2: Float = this.scaleDist;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), scaleDist2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, scaleDist2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var oldDir2: Int = this.oldDir;
        if (oldDir2 >= 0 && oldDir2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = oldDir2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), oldDir2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("scaleDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oldDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.S_Worm.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.scaleDist = 0.0;
        this.crawl = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.scaleDist = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var12: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.oldDir = var14;
    }
}
