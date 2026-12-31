// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12192;
import tool.Cooldown.__ClosureCtx_12199;

class Arbiter extends en.Mob {
    public static var __eclids: Array<Int> = [41524, 32068, 38538];

    public var dodge: OldSkill;
    @:s public var distAngMax: Float = 0.2617916666666667;
    @:s public var vShootDir: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Arbiter", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Arbiter {
        var e: en.mob.Arbiter = new en.mob.Arbiter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/arbiter_tracks.json", hxd.res.Resource); }));
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/arbiter.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/arbiter0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.2, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value2 = ["land"];
        var list: Array<String> = ["idle", "walk"];
        for (item in value2) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.animationTracks = null;
    }

    public override function get_shootX(): Float {
        if (this.spr.groupName != "atkLoad" && this.spr.groupName != "atkA" && this.spr.groupName != "atkUpA" && this.spr.groupName != "atkDownA") {
            if (this.spr.groupName != "atkB" && this.spr.groupName != "atkUpB" && this.spr.groupName != "atkDownB") {
                if (this.spr.groupName != "atkC" && this.spr.groupName != "atkUpC" && this.spr.groupName != "atkDownC") {
                    return super.get_shootX();
                }
                return this.getTrackX("Bip001 Head") + this.dir * 5;
            }
            return this.getTrackX("Bip001 R Hand") + this.dir * 5;
        }
        return this.getTrackX("Bip001 L Hand") + this.dir * 5;
    }

    public override function get_shootY(): Float {
        if (this.spr.groupName == "atkLoad") {
            return this.getTrackY("Bip001 L Hand") - 16.0;
        }
        if (this.spr.groupName != "atkA" && this.spr.groupName != "atkUpA" && this.spr.groupName != "atkDownA") {
            if (this.spr.groupName != "atkB" && this.spr.groupName != "atkUpB" && this.spr.groupName != "atkDownB") {
                if (this.spr.groupName != "atkC" && this.spr.groupName != "atkUpC" && this.spr.groupName != "atkDownC") {
                    return super.get_shootY();
                }
                return this.getTrackY("Bip001 Head") - 8.0;
            }
            return this.getTrackY("Bip001 R Hand") - 8.0;
        }
        return this.getTrackY("Bip001 L Hand") - 8.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var shootId: Int = 0;
        var angDelta: Float = 0.0;
        var baseAng: Null<Float> = null;
        var baseDir: Int = this.dir;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot0");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.canUse = () -> !this.cd.fastCheck.exists(-2128609280);
        atk.dynOnChargeStart = () -> {
        var value: Float;
        var distAngMax: Null<Float>;
        var dir2: Int;
        var dir3: Int;
        var n: Int;
        var value3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var flag2: Bool;
        var eCd: tool.Cooldown;
        var frames: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        var aTarget2: Entity = this.aTarget;
        if (!(aTarget2 != null && aTarget2.life > 0 && !aTarget2.destroyed)) {
            distAngMax = null;
        } else {
            var value7: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX()));
            var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
            var value8: Float = (dir == 1 ? 0.0 : 3.14);
            var value9: Float = value7;
            while (value9 < -3.141592653589793) {
                value9 += 6.283185307179586;
            }
            while (value9 > 3.141592653589793) {
                value9 -= 6.283185307179586;
            }
            var value10: Float = value8;
            while (value10 < -3.141592653589793) {
                value10 += 6.283185307179586;
            }
            while (value10 > 3.141592653589793) {
                value10 -= 6.283185307179586;
            }
            var value11: Float = value9 - value10;
            while (value11 < -3.141592653589793) {
                value11 += 6.283185307179586;
            }
            while (value11 > 3.141592653589793) {
                value11 -= 6.283185307179586;
            }
            if ((value11 < 0.0 ? -value11 : value11) < this.distAngMax) {
                distAngMax = value7;
            } else {
                if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    dir2 = this.dir;
                    if (dir2 == 1) {
                        distAngMax = -this.distAngMax;
                    } else {
                        distAngMax = 3.14 + this.distAngMax;
                    }
                } else {
                    dir3 = this.dir;
                    if (dir3 == 1) {
                        distAngMax = this.distAngMax;
                    } else {
                        distAngMax = 3.14 - this.distAngMax;
                    }
                }
            }
        }
        baseAng = distAngMax;
        var aTarget3: Entity = this.aTarget;

        baseDir = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
        shootId = 0;
        atk.playChargeSfx(null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 41524) : Array<en.mob.Arbiter>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    value3 = 99999.0;
                } else {
                    if (e == null) {
                        value4 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        value5 = this.cx + this.xr - (e.cx + e.xr);
                        value6 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                        value4 = value5 * value5 + value6 * value6;
                    }
                    value3 = Math.sqrt(value4);
                }
                flag2 = value3 <= 30.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                eCd = e.cd;
                frames = Math.ffloor(cast(inf.props.lock, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2128609280);
                if (!(get2 != null && frames < get2.frames && false)) {
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(-2128609280, frames);
                            eCd.fastCheck.set(-2128609280, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        this.setAffectS(16, 1.0);
        return;
    };
        atk.dynOnCharging = (r) -> {};
        atk.dynOnAttackAnim = () -> {
        var execAnim2: String;
        var baseAng2: Float = cast(baseAng, Float);
        while (baseAng2 < -3.141592653589793) {
            baseAng2 += 6.283185307179586;
        }
        while (baseAng2 > 3.141592653589793) {
            baseAng2 -= 6.283185307179586;
        }
        var value12: Float = -1.57;
        while (value12 < -3.141592653589793) {
            value12 += 6.283185307179586;
        }
        while (value12 > 3.141592653589793) {
            value12 -= 6.283185307179586;
        }
        var value13: Float = baseAng2 - value12;
        while (value13 < -3.141592653589793) {
            value13 += 6.283185307179586;
        }
        while (value13 > 3.141592653589793) {
            value13 -= 6.283185307179586;
        }
        if ((value13 < 0.0 ? -value13 : value13) <= 1.2) {
            this.vShootDir = -1;
        } else {
            var baseAng3: Float = cast(baseAng, Float);
            while (baseAng3 < -3.141592653589793) {
                baseAng3 += 6.283185307179586;
            }
            while (baseAng3 > 3.141592653589793) {
                baseAng3 -= 6.283185307179586;
            }
            var value14: Float = 1.57;
            while (value14 < -3.141592653589793) {
                value14 += 6.283185307179586;
            }
            while (value14 > 3.141592653589793) {
                value14 -= 6.283185307179586;
            }
            var value15: Float = baseAng3 - value14;
            while (value15 < -3.141592653589793) {
                value15 += 6.283185307179586;
            }
            while (value15 > 3.141592653589793) {
                value15 -= 6.283185307179586;
            }
            if ((value15 < 0.0 ? -value15 : value15) <= 1.2) {
                this.vShootDir = 1;
            } else {
                this.vShootDir = 0;
            }
        }
        var vShootDir: Int = this.vShootDir;
        if (vShootDir == 0) {
            execAnim2 = inf.execAnim;
        } else {
            execAnim2 = (this.vShootDir == -1 ? "atkUpA" : "atkDownA");
        }
        var play: AnimManager = this.spr.get_anim().play(execAnim2, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        return;
    };
        atk.dynOnAnnounce = () -> {
        var value16: Float;
        var newAng: Null<Float>;
        var dir2: Int;
        var dir3: Int;
        var value17: Float;
        var flag: Bool;
        var value18: Null<Float>;
        var oldSkillInfos: Rows.MobSkillRow;
        var props2: Rows.MobSkillRowProps;
        var value3: Float;
        var inf4: Rows.MobSkillRow;
        var props3: Rows.MobSkillRowProps;
        var ad: Float;
        var this2: en.mob.Arbiter;
        var level2: pr.Level;
        var this3: en.mob.Arbiter;
        var level3: pr.Level;
        var aTarget2: Entity = this.aTarget;
        if (!(aTarget2 != null && aTarget2.life > 0 && !aTarget2.destroyed)) {
            newAng = null;
        } else {
            var value2: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX()));
            var dir4: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
            var value19: Float = (dir4 == 1 ? 0.0 : 3.14);
            var value20: Float = value2;
            while (value20 < -3.141592653589793) {
                value20 += 6.283185307179586;
            }
            while (value20 > 3.141592653589793) {
                value20 -= 6.283185307179586;
            }
            var value21: Float = value19;
            while (value21 < -3.141592653589793) {
                value21 += 6.283185307179586;
            }
            while (value21 > 3.141592653589793) {
                value21 -= 6.283185307179586;
            }
            var dir: Float = value20 - value21;
            while (dir < -3.141592653589793) {
                dir += 6.283185307179586;
            }
            while (dir > 3.141592653589793) {
                dir -= 6.283185307179586;
            }
            if ((dir < 0.0 ? -dir : dir) < this.distAngMax) {
                newAng = value2;
            } else {
                if ((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5) {
                    dir2 = this.dir;
                    if (dir2 == 1) {
                        newAng = -this.distAngMax;
                    } else {
                        newAng = 3.14 + this.distAngMax;
                    }
                } else {
                    dir3 = this.dir;
                    if (dir3 == 1) {
                        newAng = this.distAngMax;
                    } else {
                        newAng = 3.14 - this.distAngMax;
                    }
                }
            }
        }
        if (newAng != null) {
            var aTarget3: Entity = this.aTarget;
            var baseDir2: Int = baseDir;
            var dir5: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
            flag = baseDir2 == dir5;
        } else {
            flag = false;
        }
        baseAng = (flag ? newAng : baseAng);
        this._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng, Float)) * 20.0, this.get_shootY() + Math.sin(cast(baseAng, Float)) * 20.0, cast(baseAng, Float), 240.0, 0.5, 15745551, null);
        var rtCounter = 1;
        var propsCount: Null<Int> = inf.props.count;
        while (rtCounter < cast(propsCount, Int)) {
            var i = rtCounter++;
            value3 = 0.5 * cast(this.getOldSkillInfos("shoot0").props.ang, Float) * i;
            inf4 = inf;
            ad = value3 / ((cast(inf4.props.count, Int) : Int) - 1);
            this2 = this;
            this2._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng, Float) - ad) * 20.0, this.get_shootY() + Math.sin(cast(baseAng, Float) - ad) * 20.0, cast(baseAng, Float) - ad, 240.0, 0.5, 15745551, i * 0.35);
            this3 = this;
            this3._level.fx.linePreviewFaded(this.get_shootX() + Math.cos(cast(baseAng, Float) + ad) * 20.0, this.get_shootY() + Math.sin(cast(baseAng, Float) + ad) * 20.0, cast(baseAng, Float) + ad, 240.0, 0.5, 15745551, i * 0.35);
        }
        return;
    };
        atk.dynOnExecute = function(value22: Float) {
            atk.playReleaseSfx(null, null);
            this.shoot(inf, cast(baseAng, Float), cast(baseAng, Float));
            var value12: Int = ++shootId;
            var propsCount: Int = cast(this.getOldSkillInfos("shoot0").props.count, Int);
            if (value12 < propsCount) {
                var oldSkill: OldSkill = this.getOldSkill("shoot1");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot1";
                }
                var downcast2: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast2, false, null);
            }
        };
        atk.canUseOn = function(e: Entity): Bool {
        var ang: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX()));
        var dir6: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        var value23: Float = (dir6 == 1 ? 0.0 : 3.14);
        var ang2: Float = ang;
        while (ang2 < -3.141592653589793) {
            ang2 += 6.283185307179586;
        }
        while (ang2 > 3.141592653589793) {
            ang2 -= 6.283185307179586;
        }
        var value24: Float = value23;
        while (value24 < -3.141592653589793) {
            value24 += 6.283185307179586;
        }
        while (value24 > 3.141592653589793) {
            value24 -= 6.283185307179586;
        }
        var value25: Float = ang2 - value24;
        while (value25 < -3.141592653589793) {
            value25 += 6.283185307179586;
        }
        while (value25 > 3.141592653589793) {
            value25 -= 6.283185307179586;
        }
        return (value25 < 0.0 ? -value25 : value25) < this.distAngMax * 3.0;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("shoot1");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(cast 11);
        atk1.dynOnChargeStart = () -> {
        atk1.playChargeSfx(null, null);
        var value26: Float = 0.5 * cast(this.getOldSkillInfos("shoot0").props.ang, Float) * shootId / ((cast(this.getOldSkillInfos("shoot0").props.count, Int) : Int) - 1);
        angDelta = value26;
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var vShootDir: Int = this.vShootDir;
        var execAnim: String = (vShootDir == 0 ? inf1.execAnim : (this.vShootDir == -1 ? "atkUpB" : "atkDownB"));
        var play: AnimManager = this.spr.get_anim().play(execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        return;
    };
        atk1.dynOnExecute = function(value22: Float) {
            atk1.playReleaseSfx(null, null);
            this.shoot(inf1, cast(baseAng, Float), cast(baseAng, Float) - angDelta);
            this.shoot(inf1, cast(baseAng, Float), cast(baseAng, Float) + angDelta);
            var value19: Int = ++shootId;
            var propsCount: Int = cast(this.getOldSkillInfos("shoot0").props.count, Int);
            if (value19 < propsCount) {
                var oldSkill: OldSkill = this.getOldSkill("shoot2");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot2";
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, null);
            }
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("shoot2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(cast 11);
        atk2.dynOnChargeStart = () -> {
        atk2.playChargeSfx(null, null);
        var value26: Float = 0.5 * cast(this.getOldSkillInfos("shoot0").props.ang, Float) * shootId / ((cast(this.getOldSkillInfos("shoot0").props.count, Int) : Int) - 1);
        angDelta = value26;
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var vShootDir: Int = this.vShootDir;
        var execAnim: String = (vShootDir == 0 ? inf2.execAnim : (this.vShootDir == -1 ? "atkUpC" : "atkDownC"));
        var play: AnimManager = this.spr.get_anim().play(execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        return;
    };
        atk2.dynOnExecute = function(value22: Float) {
            atk2.playReleaseSfx(null, null);
            this.shoot(inf2, cast(baseAng, Float), cast(baseAng, Float) - angDelta);
            this.shoot(inf2, cast(baseAng, Float), cast(baseAng, Float) + angDelta);
            var value19: Int = ++shootId;
            var propsCount: Int = cast(this.getOldSkillInfos("shoot0").props.count, Int);
            if (value19 < propsCount) {
                var oldSkill: OldSkill = this.getOldSkill("shoot2");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot2";
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, null);
            }
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        this.dodge = new OldSkill(inf3.id, this, null);
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
        this.dodge.dynOnExecute = (this_) -> {
        this._level.fx.dash(this, cast(this.dodge.data, Int), 7628951);
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        mvWalk.hJump(cast(this.dodge.data, Int) * cast(inf3.props.distance, Float), 0.5, 2.0, false);
        this.dodge.playReleaseSfx(null, null);
        return;
    };
    }

    public function getTrackX(id: String): Float {
        if (this.life > 0 && !this.destroyed) {
            return this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir + ((this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(id) : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        }
        return (this.cx + this.xr) * 24.0;
    }

    public function getTrackY(id: String): Float {
        if (this.life > 0 && !this.destroyed) {
            return this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY + ((this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(id) : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public function shoot(inf: Rows.MobSkillRow, baseAng: Float, ang: Float): Void {
        var c: Int = 6840522;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var b: en.bu.MagicBall = new en.bu.MagicBall(this, atk, ang, cast(inf.props.speed, Float), c);
        b.init();
        if (!this.cd._hasSetF(-2126512128, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.sonicShootStart(this.get_shootX(), this.get_shootY(), baseAng, c);
        }
        this._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, c);
        b.maxDist = (cast 11) * 1.5 * 24.0;
        b.tail = en.BulletTail.Line(c, 1.0, null);
        var bSpr: HSprite = b.spr;
        bSpr.scaleX = 1.0;
        bSpr.scaleY = 1.0;
        b.ignoreWalls = true;
    }

    public override function onDie(): Void {
        super.onDie();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("deathGift");
        var charge: Null<Float> = inf.charge;
        if (charge == null) {
            charge = 3.0;
        }
        var g: en.Grenade = new en.Grenade(this, charge);
        g.init();
        var t: Float = 0.3;
        if (inf.sfxRelease != null) {
            this._level.lAudio.playEventAt(hxd.Res.load(inf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        g.explodeSound = (cast loader.loadCache("sfx/enm/enm_arbiter_grenade.wav", hxd.res.Sound) : hxd.res.Sound);
        g.onFixedUpdate = () -> {
        var flag: Bool;
        var this2: Float;
        var get3: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        var ang: Float;
        var grenade: en.Grenade;
        var level2: pr.Level;
        var fx2: Fx;
        var grenade2: en.Grenade;
        var cx2: Int;
        var cx3: Float;
        var grenade3: en.Grenade;
        var xr2: Float;
        var value: Float;
        var grenade4: en.Grenade;
        var cy2: Int;
        var cy3: Float;
        var grenade5: en.Grenade;
        var yr2: Float;
        var value2: Float;
        var grenade6: en.Grenade;
        var hei: Float;
        var get2: tool.Cooldown.ToolCdInst = g.cd.fastCheck.get(369098752);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        var value3: Float = frames / g.cd.baseFps;
        if (t >= value3) {
            var cd2: tool.Cooldown = g.cd;
            var value4: Float = 99999.0 * g.cd.baseFps;
            if (cd2.fastCheck.exists(-2124414976)) {
                flag = true;
            } else {
                this2 = Math.ffloor(value4 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(-2124414976);
                if (get3 == null || !(this2 < get3.frames) || !false) {
                    if (this2 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = this2;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(-2124414976, this2);
                            cd2.fastCheck.set(-2124414976, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                flag = false;
            }
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var n: Null<Int> = inf.props.count;
            for (i in 0...cast(n, Int)) {
                ang = 6.28 * i / cast(n, Int);
                grenade = g;
                level2 = grenade._level;
                fx2 = grenade._level.fx;
                grenade2 = g;
                cx2 = grenade2.cx;
                cx3 = grenade2.cx;
                grenade3 = g;
                xr2 = grenade3.xr;
                value = cx3 + grenade3.xr;
                grenade4 = g;
                cy2 = grenade4.cy;
                cy3 = grenade4.cy;
                grenade5 = g;
                yr2 = grenade5.yr;
                value2 = cy3 + grenade5.yr;
                grenade6 = g;
                hei = grenade6.hei;
                fx2.linePreview(value * 24.0, value2 * 24.0 - grenade6.hei * 0.5, ang, 144.0, t, 15745551, null);
            }
        }
        return;
    };
        g.onTrigger = () -> {
        var this2: en.mob.Arbiter;
        var inf2: Rows.MobSkillRow;
        var power: Dynamic;
        var a: tool.atk.AttackData;
        var ang: Float;
        var grenade7: en.Grenade;
        var inf3: Rows.MobSkillRow;
        var props: Rows.MobSkillRowProps;
        var b: en.bu.MagicBall;
        var bSpr: HSprite;
        var c: Int = 6840522;
        this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, 60.0, c, null);
        var n: Null<Int> = inf.props.count;
        for (i in 0...cast(n, Int)) {
            this2 = this;
            inf2 = inf;
            power = inf2.power;
            a = tool.atk.AttackUtils.createFromMob(this2, inf2.power, null);
            ang = 6.28 * i / cast(n, Int);
            grenade7 = g;
            inf3 = inf;
            props = inf3.props;
            b = new en.bu.MagicBall(grenade7, a, ang, cast(inf3.props.speed, Float), c);
            b.init();
            b.canHit = (e) -> !e.cd.fastCheck.exists(-2122317824);
            b.onBulletHit = function(e: Entity, a: tool.atk.AttackData): Void {
                var eCd: tool.Cooldown = e.cd;
                eCd._setF(-2122317824, 0.4 * e.cd.baseFps, false);
            };
            b.maxDist = (cast 11) * 24.0;
            b.tail = en.BulletTail.Line(c, 1.0, null);
            bSpr = b.spr;
            bSpr.scaleX = 1.0;
            bSpr.scaleY = 1.0;
            b.ignoreWalls = true;
        }
        return;
    };
    }

    public override function inDetectArea(e: Entity): Bool {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var value: Float;
        if (flag) {
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }

        var value5: Float;
        if (this.affects[33].length > 0) {
            var value6: Float = this.cy - e.cy;
            value5 = ((value6 < 0.0 ? -value6 : value6) <= 3.0 ? 0.75 : 0.4);
        } else {
            value5 = 1.0;
        }
        return value <= (cast 15) * value5;
        } else {
            return false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (!this.cd._hasSetF(-2134900736, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag || this.queuedOldSkill != null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var aTarget3: Entity = this.aTarget;
            var value: Float;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if ((cast 11) >= value) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("shoot0");
                var a: tool.skill.OldMobSkill;
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot0";
                }
                a = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                var flag2: Bool;
                if (a.getTouchingAreaFor(this.aTarget) != null && !a.canUseOn(this.aTarget) && super.get_pf() != null) {
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    var cx3: Int;
                    cx3 = this.cx;
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var dir: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                    var n: Int = (-dir == -1 ? cx3 - pf2.left : pf2.left + pf2.wid - 1 - cx3);
                    flag2 = n > 2;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var dodge2: OldSkill;
                    dodge2 = this.dodge;
                    dodge2.prepare(-(aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1)));
                }
                this.move.stop();
                var inf: Rows.MobSkillRow;
                inf = super.getOldSkillInfos("dodge");
                var aTarget6: Entity;
                aTarget6 = this.aTarget;
                var value5: Float;
                if (aTarget6 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (aTarget6 == null) {
                        value6 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value7: Float;
                        value7 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                var flag3: Bool;
                if ((cast 11) - cast(inf.props.distance, Float) >= value5) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var dir2: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                    var value9: Float;
                    if (super.get_pf() == null) {
                        value9 = 0.0;
                    } else {
                        var value10: Float;
                        value10 = this.cx + this.xr;
                        var left: Int;
                        if (dir2 == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = super.get_pf();
                            left = pf3.left + pf3.wid - 1 + 1;
                        }
                        var value11: Float;
                        value11 = value10 - left;
                        value9 = (value11 < 0.0 ? -value11 : value11);
                    }
                    flag3 = value9 < cast(inf.props.distance, Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var dodge3: OldSkill;
                    dodge3 = this.dodge;
                    dodge3.prepare(-(aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1)));
                } else {
                    super.lookAtDelayed(this.aTarget);
                }
            } else {
                var aTarget8: Entity;
                aTarget8 = this.aTarget;
                var dir3: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                var value12: Float;
                if (super.get_pf() == null) {
                    value12 = 0.0;
                } else {
                    var value13: Float;
                    value13 = this.cx + this.xr;
                    var left2: Int;
                    if (dir3 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf4: Platform;
                        pf4 = super.get_pf();
                        left2 = pf4.left + pf4.wid - 1 + 1;
                    }
                    var value14: Float;
                    value14 = value13 - left2;
                    value12 = (value14 < 0.0 ? -value14 : value14);
                }
                if (value12 <= 1.0) {
                    super.lookAtDelayed(this.aTarget);
                    super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                } else {
                    var move: tool.AutoMove;
                    move = this.move;
                    var pf5: Platform;
                    pf5 = super.get_pf();
                    var aTarget9: Entity;
                    aTarget9 = this.aTarget;
                    move.goto(((aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.aiLocked()) {
            if (this.affects[23].length <= 0 && !super.hasSkillCharging() && (this.spr.groupName == "atkC" || this.spr.groupName == "atkUpC" || this.spr.groupName == "atkDownC")) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Arbiter.__eclids;
    }
}
