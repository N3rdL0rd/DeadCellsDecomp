// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class WormZombie extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.WormZombie {
        var e: en.mob.WormZombie = new en.mob.WormZombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [1243, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "WormZombie", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (Std.random(100) < 20) {
            super.hide(0.6);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/zombieWorm.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/zombieWorm0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.moveSpeedMul, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.5);
    }

    public override function reveal(): Void {
        super.reveal();
        var play2: AnimManager = this.spr.get_anim().play("rise", null, null);
        var var31: Float = 0.6 + Math.random() * 0.09999999999999998;
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var31;
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_rising.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 24;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 22.0;
    }

    public override function inDetectArea(e: Entity): Bool {
        if (!super.inDetectArea(e)) {
            var oldSkill: OldSkill = super.getOldSkill("hurl");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "hurl";
            }
            var skill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (skill.getTouchingAreaFor(e) != null) {
                if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != null) {
                    if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) != (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))) {
                        return (e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).isConnected(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy));
                    } else {
                        return true;
                    }
                } else {
                    return false;
                }
            } else {
                return false;
            }
        }
        return true;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        if (inf != null) {
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.addFrontCircle(inf.radius, false, null);
            atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
            atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null);
        return;
    };
            atk.dynOnChargeComplete = function(): Void {
                this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
            };
            atk.dynOnTouchEntity = function(this_): Void {
                tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            };
        }
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("hurl");
        if (inf1 != null) {
            var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            var range: Int = Std.int(cast 11);
            atk1.addFrontRect(range, 3.0, inf1.props.distance, null, null);
            atk1.addAboveRect(range, 8.0, cast 2, true);
            atk1.canUse = () -> {
        var var9: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var14: Float;
        var var70: LevelMap;
        var var74: Int;
        var var76: Int;
        var var19: Bool;
        if ((this._level != null) && ((this._level == null ? null : this._level.map) != null)) {
            var19 = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                var slopeX: Int = this.cx;
                var slopeY: Int = this.cy;
                slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
            });
        } else {
            var19 = false;
        }
        return var19 && this.countChildren() < cast(inf1.props.max, Int);
    };
            atk1.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk1.playChargeSfx(null, null);
        return;
    };
            atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
            atk1.dynOnCharging = function(_arg: Float) {
        var owner9442 = this.aTarget;
        var var19: Int = (((this.cx + this.xr) * 24.0 > (owner9442.cx + owner9442.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var19) {
            this.onDirChange(var19);
        }
        @:bypassAccessor this.dir = var19;
    };
            atk1.dynOnExecute = (inf) -> {
        var g: en.gr.EnemyGrenadeWorm = new en.gr.EnemyGrenadeWorm(this, null);
        g.init();
        g.cancelVelocities();
        g.throwUsingFakePhysics(this.aTarget.cx, this.aTarget.cy);
        g.triggerOnWall = true;
        g.triggerOnGround = true;
        g.triggerOnTouchOpponent = true;
        g.onTrigger = () -> {
        var var32: Bool;
        var var84: Float;
        var var92: Float;
        var var104: Float;
        var var110: Float;
        var var118: Float;
        var dir: Int;
        var worm: en.mob.S_Worm = new en.mob.S_Worm(this._level, g.cx, g.cy, "S_Worm", Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        worm.init();
        worm.parent = this;
        if (this.aTarget != null) {
            worm.setNemesisTarget(this.aTarget);
        }
        if (worm._infos == null) {
            worm._infos = Data.mob.byId.get(worm.type);
        }
        var mInf: Rows.MobRow = worm._infos;
        this._level.fx.dirtExplosion((worm.cx + worm.xr) * 24.0, (worm.cy + worm.yr) * 24.0 - worm.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        var hero2: en.Hero = pr.Game.ME.hero;
        if (hero2 == null) {
            var32 = false;
        } else {
            if (hero2 == null) {
                var84 = 99999.0;
            } else {
                var92 = (g.cx + g.xr) * 24.0;
                var104 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                var110 = (hero2.cx + hero2.xr) * 24.0;
                var118 = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
                var84 = (var92 - var110) * (var92 - var110) + (var104 - var118) * (var104 - var118);
            }
            var32 = var84 <= (g.radius + hero2.radius) * (g.radius + hero2.radius);
        }
        if (var32) {
            var hero3: en.Hero = pr.Game.ME.hero;
            if (hero3 == null) {
                dir = g.dir;
            } else {
                dir = ((hero3.cx + hero3.xr) * 24.0 < (g.cx + g.xr : Float) * 24.0 ? -1 : 1);
            }
            pr.Game.ME.hero.bump(dir * cast(inf1.props.bump, Float), -0.1, null);
            worm.bump(-dir * cast(inf1.props.bump, Float), -0.1, null);
        }
        return;
        };
        return;
    };
            atk1.dynNeedFacing = function(): Bool {
        var var16: Float;
        var var4: Float = this.aTarget.cy - this.cy;
        if ((var4 < 0.0 ? -var4 : var4) >= 2.0) {
            var var15: Float = this.cx - this.aTarget.cx;
            var16 = (var15 < 0.0 ? -var15 : var15);
            return var16 >= 2.0;
        }
        return false;
    };
        }
    }

    public function countChildren(): Int {
        var count: Int = 0;
        for (worm in (cast pr.Level.inlineL41(this._level.entitiesByClass, 29468) : Array<en.mob.S_Worm>)) {
            if (worm.parent == this) {
                count++;
            }
        }
        return count;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.WormZombie.__eclids;
    }
}
