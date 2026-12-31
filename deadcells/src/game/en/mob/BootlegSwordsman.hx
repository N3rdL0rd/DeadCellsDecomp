// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.__ClosureCtx_12588;

class BootlegSwordsman extends en.mob.BootlegBase {
    @:generated public static var __eclids: Array<Int> = [25270, 16926, 32068, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegSwordsman", dmgTier, lifeTier, reveal);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegSwordsman {
        var e: en.mob.BootlegSwordsman = new en.mob.BootlegSwordsman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_isRunning(): Bool {
        return this.cd.fastCheck.exists(199229440);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedSword.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n2: Int;
        var n3: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("rollEnd", 4, 0.6, function(): Bool {
        var get2: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var n4: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap5: LevelMap;
        var n5: Int;
        var n6: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            if (this.affects[3].length > 0) {
                return this.getHighestAffectDurationS(3) <= (this.spr.lib.groups.get("rollEnd") : LibGroup).anim.length / 60.0 * 0.5;
            }
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("rolling", 3, null, function(): Bool {
        if (this.isWalking()) {
            var affect = this.affects[3];
            return affect.length > 0;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("bootlegRun", 2, null, function(): Bool {
        if (this.isWalking()) {
            return this.get_isRunning();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("rollEnd", "run", "rollRun", 0.75, null, null);
        this.spr.get_anim().registerTransition("rolling", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var initMeleeAttack: ((String, String, String) -> tool.skill.OldMobSkill) = function(name: String, fxName: String, queueAttackName: String): tool.skill.OldMobSkill {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(name);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.fxStartFrame = Std.int(cast(inf.props.delay, Float));
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        this.spr.get_anim().stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        return;
        };
        atk.dynOnFxFrame = () -> {
        var fx2: Fx = this._level.fx;
        var value: Float = cast(inf.chargeAnimSpd, Float) * atk.getCastSpeed();
        fx2.playWeaponFx(this, fxName, value, null, null, null);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        if (queueAttackName != null) {
            var oldSkill: OldSkill = this.getOldSkill(queueAttackName);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + queueAttackName;
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, 1);
        }
        return;
        };
        atk.dynOnTouchEntity = function(entity: Entity): Void { tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, entity); };
        return atk;
    };
        var swordAttackA: tool.skill.OldMobSkill = initMeleeAttack("swordAttackA", "fxSaberA", "swordAttackB");
        swordAttackA.canUse = () -> this.cd.fastCheck.exists(1893728256);
        var swordAttackB: tool.skill.OldMobSkill = initMeleeAttack("swordAttackB", "fxSaberB", null);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("roll");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 2.0, null, null, null);
        atk.dynOnChargeComplete = () -> {
        var hero: Entity = pr.Game.ME.hero;
        var heroDir: Int = pr.Game.ME.hero.dir;
        var dir: Int = hero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (hero.cx + hero.xr) * 24.0 ? -1 : 1);
        if (heroDir == dir) {
            atk.interrupt();
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(595591168, 0.01 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            cd3._setF(1893728256, cast(this.getOldSkillInfos("swordAttackA").props.duration, Float) * cd4.baseFps, false);
            this.queueAttack(swordAttackA, true, 0);
            return;
        }
        atk.playReleaseSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        var cd5: tool.Cooldown = this.cd;
        cd5._setF(595591168, cast(inf.props.duration, Float) * this.cd.baseFps, false);
        this.lockAiS(cast(inf.props.duration, Float));
        this.setAffectS(3, cast(inf.props.duration, Float));
        this.disableRepellingForS(cast(inf.props.duration, Float), true);
        this.bump(cast(inf.props.speed, Float) * this.dir, 0.0, null);
        this.queueAttack(swordAttackA, true, 0);
        var cd6: tool.Cooldown = this.cd;
        var cd7: tool.Cooldown = this.cd;
        cd6._setF(1893728256, cast(this.getOldSkillInfos("swordAttackA").props.duration, Float) * cd7.baseFps, false);
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.cd.fastCheck.exists(595591168)) {
            speed = super.getOldSkillInfos("roll").props.speed;
        } else {
            if (this.get_isRunning()) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                speed = this._infos.props.speed;
            } else {
                speed = cast 1;
            }
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            flag = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            flag = false;
        }
        if (flag) {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (this.aTarget != null && this.queuedOldSkill == null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(199229440, 1.5 * this.cd.baseFps, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegSwordsman.__eclids;
    }
}
