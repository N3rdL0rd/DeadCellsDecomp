// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.misc.Lib;
import shader.GlowKey;

class Earthquaker extends en.Mob {
    public static var FOOT_GROUND_F0: Int = 10;
    public static var FOOT_GROUND_F1: Int = 35;
    public static var __eclids: Array<Int> = [37815, 32068, 38538];

    @:s public var fallCxs: Array<Int>;
    @:s public var fallCy: Int;
    public var lastFrame: Int = -1;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Earthquaker", dmgTier, lifeTier);
        this.hei = 108.0;
        this.radius = 48.0;
        this.pfEndMinDist = 2;
        super.setAffectResist(8, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Earthquaker {
        var e: en.mob.Earthquaker = new en.mob.Earthquaker(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/earthquaker.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.earthquaker0_n));
        this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var levelMap: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("delayedRocks");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            if (this.getLevelMap() != null) {
                if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap = this.getLevelMap();
                    flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        anim.registerStateAnim("walk", 1, this.infos.props.walkAnimSpeed, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", super.getOldSkillInfos("cc1").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkA", "idle", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "idle", "atkCIdle", 1.5, null, null);
        this.spr.get_anim().registerTransition("*", "atkDLoad", "idleAtkDLoad", super.getOldSkillInfos("cc4").props.speed, null, null);
        this.spr.get_anim().registerTransition("atkD", "idle", "atkDIdle", null, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spikeBlink") {
            var glowInnerColor: Null<Int> = this.infos.glowInnerColor;
            super.setGlowColor(cast(glowInnerColor, Int), this.infos.glowOuterColor, null, null);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.has("spikeBlink")) {
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: 16777215, outer: (5359871 : Null<Int>) };
                var colorsData = hl.types.ArrayObj.alloc(nativeArray);
                ((cast this.spr.getShader(GlowKey) : GlowKey)).setGlowDatas((cast colorsData));
                this.cd.setS("spikeBlink", 0.06, false);
            }
            if (!this.cd.hasSetS("blockedBlink", 0.1, false)) {
                super.colorBlink(16777215, 0.45, 0.1);
            }
            if (a.source != null && Std.is(a.source, en.Hero)) {
                this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.weapon_shield_block, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var aSource: Entity = a.source;
                a.source.bump(((aSource == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource.cx + aSource.xr) * 24.0 ? -1 : 1))) * 0.09, 0.0, null);
                a.source.setAffectS(8, 0.15);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("cc1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null).setSpeed(cast(inf.chargeAnimSpd, Float));
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk.getCastSpeed(), null);
        };
        atk.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        this.spr.get_anim().play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
        atk.playReleaseSfx(null, null);
        var bump: Float = cast(inf.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(value3: Float): Void {
            atk.playHitSfx(null, null);
            this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf.radius * 0.5, (this.cy + this.yr) * 24.0, true);
            var oldSkill: OldSkill = this.getOldSkill("cc2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
        };
        atk.dynOnTouchEntity = (e) -> {
        var value5: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(e);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        }
        return;
    };
        var inf1: Data.Mob_skill = super.getOldSkillInfos("cc2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(inf1.radius, 3.0, null, null, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null).setSpeed(cast(inf1.chargeAnimSpd, Float));
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkB/fxEarthQuakerAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        };
        atk1.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        this.spr.get_anim().play(inf1.execAnim, null, null).setSpeed(cast(inf1.execAnimSpd, Float));
        atk1.playReleaseSfx(null, null);
        var bump: Float = cast(inf1.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        atk1.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf1.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var value5: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        }
        return;
    };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("cc3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 3.0, null, null, null);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null).setSpeed(cast(inf2.chargeAnimSpd, Float));
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkA/FxEarthQuakerAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        };
        atk2.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        this.spr.get_anim().play(inf2.execAnim, null, null).setSpeed(cast(inf2.execAnimSpd, Float));
        atk2.playReleaseSfx(null, null);
        var bump: Float = cast(inf2.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left : Float));
            }
            if (value2 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        atk2.playHitSfx(null, null);
        this.legHitAt((this.cx + this.xr) * 24.0 + (this.dir * 24) * inf2.radius * 0.5, (this.cy + this.yr) * 24.0, true);
        var oldSkill: OldSkill = this.getOldSkill("cc4");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc4";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        this._level.viewport.shakeS(0.2, 0.75, 1.0);
        this._level.viewport.bumpAng(1.57, cast 1);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var value5: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        }
        return;
    };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("cc4");
        var bodyOff: Int = Std.int(cast(inf3.props.x, Float));
        var len: Float = cast(inf3.props.distance, Float) - bodyOff;
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var a: tool.Area = new tool.Area((len - 1.0) * 24.0, cast 48);
        a.setRelativePos(this, (len * 0.5 + bodyOff) * 24.0, 24.0);
        atk3.areas.push(a);
        atk3.dynOnChargeStart = () -> {
        var d: Int;
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null).setSpeed(cast(inf3.chargeAnimSpd, Float));
        atk3.playChargeSfx(null, null);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var value2: Int = Std.int(len + 0.5);
            d = (value2 < len ? value2 + 1 : value2);
        } else {
            if (len < 0.0) {
                var n53: Int = Std.int(len - 0.5);
                d = (n53 < len ? n53 + 1 : n53);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!(this.getLevelMap().hasColl(x, this.cy)) ? this.getLevelMap().hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var n54: Int = d;
            d--;
            if (n54 <= 0) {
                break;
            }
            this._level.fx.groundAreaAnnounce((x + 0.5) * 24.0, (this.cy + 1) * 24, 16724787, 0.0, inf3.charge);
            x += this.dir;
        }
        return;
    };
        atk3.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("fxEarthQuakerAtkC/fxEarthQuakerAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        };
        atk3.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf3.execAnim, null, null).setSpeed(cast(inf3.execAnimSpd, Float));
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var absDiff: Float;
        var left2: Int;
        var pf: Platform;
        var d: Int;
        atk3.playHitSfx(null, null);
        var bump: Float = cast(inf3.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var n: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                absDiff = hxd.Math.abs((cellX - left2 : Float));
            }
            if (n < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * 3, (this.cy + this.yr) * 24.0, true);
        var x: Int = this.cx + this.dir * bodyOff;
        if (len > 0.0) {
            var n56: Int = Std.int(len + 0.5);
            d = (n56 < len ? n56 + 1 : n56);
        } else {
            if (len < 0.0) {
                var n57: Int = Std.int(len - 0.5);
                d = (n57 < len ? n57 + 1 : n57);
            } else {
                d = 0;
            }
        }
        while (true) {
            if (!(!(this.getLevelMap().hasColl(x, this.cy)) ? this.getLevelMap().hasColl(x, this.cy + 1) : false)) {
                break;
            }
            var n58: Int = d;
            d--;
            if (n58 <= 0) {
                break;
            }
            this._level.fx.groundExplosion((x + 0.5) * 24.0, (this.cy + 1) * 24, 15620369, Math.random() * 0.15);
            x += this.dir;
        }
        this._level.viewport.bumpAng(1.57, cast 2);
        this._level.viewport.shakeS(0.2, 1.0, 1.2);
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> {
        var value5: ((Int, Int) -> Bool);
        var this2: Entity = this;
        var tr0_var361_2: Bool;
        tr0_var361_2 = this.sightCheck(inf);
        if (tr0_var361_2) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            a.addTag(7);
            a.addTag(9);
            tool.atk.AttackUtils.hit(a, inf);
        }
        return;
    };
        var inf4: Data.Mob_skill = super.getOldSkillInfos("earthquake");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        a = new tool.Area(inf4.radius * 2.0 * 24.0, cast 96);
        a.setRelativePos(this, 0.0, 0.0);
        atk4.areas.push(a);
        atk4.dynOnChargeStart = () -> {
        var n59: Int;
        this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null).setSpeed(cast(inf4.chargeAnimSpd, Float));
        atk4.playChargeSfx(null, null);
        this.fallCxs = ([] : Array<Int>);
        this.fallCy = this.cy;
        var r: Int = Std.int(inf4.radius);
        for (x in this.cx - r...this.cx + r) {
            var flag2: Bool;
            if (!(this.getLevelMap().hasColl(x, this.fallCy))) {
                var value7: Float = this.cy - this.getLevelMap().getCeilY(x, this.fallCy, null, null);
                flag2 = (value7 < 0.0 ? -value7 : value7) <= 7.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.fallCxs.push(x);
            }
        }
        Lib.shuffleArray((cast this.fallCxs : Array<Dynamic>), Std.random);
        var fallCxs: Array<Int> = this.fallCxs;
        var value8: Float = this.fallCxs.length * cast(inf4.props.chance, Float);
        if (value8 > 0.0) {
            var n60: Int = Std.int(value8 + 0.5);
            n59 = (n60 < value8 ? n60 + 1 : n60);
        } else {
            if (value8 < 0.0) {
                var n57: Int = Std.int(value8 - 0.5);
                n59 = (n57 < value8 ? n57 + 1 : n57);
            } else {
                n59 = 0;
            }
        }
        this.fallCxs = (cast fallCxs.splice(0, n59) : Array<Int>);
        return;
    };
        atk4.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf4.execAnim, null, null).setSpeed(cast(inf4.execAnimSpd, Float));
        atk4.playReleaseSfx(null, null);
        return;
    };
        atk4.dynOnExecute = (inf) -> {
        var fallCy: Int;
        var props: Data.Mob_skill_props;
        this.legHitAt((this.cx + this.xr) * 24.0 + 60.0 * this.dir, (this.cy + this.yr) * 24.0, true);
        atk4.playHitSfx(null, null);
        this._level.viewport.bumpAng(0.0, cast 3);
        this._level.viewport.shakeS(1.0, 0.2, 1.0);
        for (x in this.fallCxs) {
            this._level.fx.wallFragmentAnnounce((x + 0.5) * 24.0, this.getLevelMap().getCeilY(x, this.fallCy, null, null) * 24, cast(inf4.props.delay, Float), 4146016);
        }
        this._level.game.delayer.addS(null, this.fallRocks, cast(inf4.props.delay, Float));
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var flag: Bool;
        if (this.spr.groupName == "walk") {
            var diff: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F0;
            if ((diff < 0 ? -diff : diff) > 1) {
                var diff: Int = this.spr.frame - en.mob.Earthquaker.FOOT_GROUND_F1;
                flag = (diff < 0 ? -diff : diff) <= 1;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        return moveSpeedMul * (flag ? 0.34 : 1.0);
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.03;
    }

    public function legHitAt(x: Float, y: Float, isHeavy: Bool): Void {
        var hcx: Int = Std.int(x / 24.0);
        var hcy: Int = Std.int((y - 5.0) / 24.0);
        var levelMap: LevelMap = this.getLevelMap();
        if (levelMap.hasColl(hcx, hcy + 1) && !(this.getLevelMap().hasColl(hcx, hcy))) {
            this._level.fx.earthquakerLeg(x, y, isHeavy, 1711940, 11376235);
        }
    }

    public function fallRocks(): Void {
        var inf: Data.Mob_skill = super.getOldSkillInfos("earthquake");
        for (x in this.fallCxs) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
            var b: en.bu.WallFragment = new en.bu.WallFragment(this, atk, 1.57, cast(inf.props.speed, Float) * (0.8 + Math.random() * 0.3999999999999999), 4146016);
            b.init();
            var x2: Float = (x + (0.3 + Math.random() * 0.5)) * 24.0;
            var levelMap: LevelMap = this.getLevelMap();
            b.initOrigin(x2, levelMap.getCeilY(x, this.fallCy, null, null) * 24);
            var fx2: Fx = this._level.fx;
            var bCx: Int = b.cx;
            var bCx2: Float = b.cx;
            var bXr: Float = b.xr;
            var value2: Float = bCx2 + b.xr;
            var bCy: Int = b.cy;
            var bCy2: Float = b.cy;
            var bYr: Float = b.yr;
            var value3: Float = (bCy2 + b.yr) * 24.0;
            var bHei: Float = b.hei;
            var y: Float = value3 - b.hei * 0.5;
            var bCy3: Int = b.cy;
            var bCy4: Float = b.cy;
            var bYr2: Float = b.yr;
            var value5: Float = bCy4 + b.yr;
            var bHei2: Float = b.hei;
            fx2.wallFragmentExplosion(value2 * 24.0, y, value5 * 24.0 - b.hei * 0.5 - 15.0, b.color);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "walk" && this.spr.frame != this.lastFrame && (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 || this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F1)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var value5: Float = 1.0 - dist / 20.0;
            var int: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
            this.legHitAt((this.cx + this.xr) * 24.0 + this.dir * 24 * (this.spr.frame == en.mob.Earthquaker.FOOT_GROUND_F0 ? 2.1 : 1.1), (this.cy + this.yr) * 24.0, false);
            this._level.viewport.bumpAng(-1.57, int);
            this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_turret_heavy, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.6, null, null);
        }
        this.lastFrame = this.spr.frame;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.setAffectS(97, 3.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Earthquaker.__eclids;
    }
}
