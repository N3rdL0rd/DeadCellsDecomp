// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class FlyZombie extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FlyZombie {
        var e: en.mob.FlyZombie = new en.mob.FlyZombie(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [10677, 32068, 38538];

    public var birdCageSkillInfo: Rows.MobSkillRow;
    public var rushSkillInfo: Rows.MobSkillRow;
    @:s public var children: Array<en.mob.S_ZombieFly>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FlyZombie", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        if (Std.random(100) < 20) {
            super.hide(0.4);
        }
    }

    public override function init(): Void {
        this.rushSkillInfo = super.getOldSkillInfos("rush");
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/flyZombie.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/flyZombie0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("walk", 1, this._infos.props.moveSpeedMul, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        en.mob.S_ZombieFly.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.5);
    }

    public override function reveal(): Void {
        super.reveal();
        var play: AnimManager = this.spr.get_anim().play("rise", null, null);
        var speed: Float = 0.6 + Math.random() * 0.09999999999999998;
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = speed;
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_rising.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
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
        if (this.children == null) {
            this.children = new Array();
        }
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("birdCage");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addSurroundingCircle(inf1.radius * 2.0);
        atk1.canUse = () -> this.children.length < cast(inf1.props.count, Int);
        this.birdCageSkillInfo = inf1;
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var p: Float;
        var i: Int = 0;
        var n: Int = (cast(inf1.props.count, Int) : Int) - this.children.length;
        while (i < n) {
            i++;
            var level2: pr.Level = this._level;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var brutalityTier2: Int = this.brutalityTier;
            var this2: en.mob.FlyZombie = this;
            var survivalTier2: Int = this2.survivalTier;
            var n2: Int = brutalityTier2 + survivalTier2;
            var this3: en.mob.FlyZombie = this;
            var tacticTier2: Int = this3.tacticTier;
            var value: Float = (n2 + tacticTier2) / 3.0;
            var value2: Int = Std.int(value);
            var brutalityTier3: Int = this.brutalityTier;
            var this4: en.mob.FlyZombie = this;
            var survivalTier3: Int = this4.survivalTier;
            var n3: Int = brutalityTier3 + survivalTier3;
            var this5: en.mob.FlyZombie = this;
            var tacticTier3: Int = this5.tacticTier;
            var value3 = (n3 + tacticTier3) / 3.0;
            var e: en.mob.S_ZombieFly = new en.mob.S_ZombieFly(level2, cx2, cy2, value2, Std.int(value3));
            e.init();
            e.parent = this;
            e.angle = 0.0;
            var inf3: Rows.MobSkillRow = inf1;
            var radius: Float = inf3.radius;
            e.distance = radius * 24.0;
            var inf4: Rows.MobSkillRow = inf1;
            var props: Rows.MobSkillRowProps = inf4.props;
            e.angSpeedFctr = cast(props.speed, Float);
            e.setAffectS(5, 0.4);
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(377487360, 0.4 * e.cd.baseFps, false);
            var this6: en.mob.FlyZombie = this;
            this6.children.push(e);
            if (this.aTarget != null) {
                e.setNemesisTarget(this.aTarget);
                e.addThreat(this.aTarget, 100.0);
            }
        }
        this.reorganizeFlies();
        for (fly in this.children) {
            p = 0.3 + Math.random() * 0.2;
            fly.bump(Math.cos(fly.angle) * p, Math.sin(fly.angle) * p, null);
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("rush");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.range, Int), 2.0, inf2.props.distance, null, null);
        var toX: Int = 0;
        atk2.canUse = () -> this.children.length > 0;
        atk2.dynOnChargeStart = () -> {
        var distMax: Int = Std.int(cast(inf2.props.distance, Float)) + cast(inf2.props.range, Int);
        var n4: Int = this.cx - this.aTarget.cx;
        var distToTarget: Int = (n4 < 0 ? -n4 : n4);
        toX = (distMax < distToTarget ? distMax : distToTarget);
        this._level.fx.linePreviewFaded((this.cx + this.xr) * 24.0 + this.dir * 0.3 * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.0, this.dir * toX * 24, 0.3, 14540253, null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.cd._setF(1700790272, 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().setStateAnimSpeed("walk", cast(inf2.props.speed, Float));
        var move: tool.AutoMove = this.move;
        move.goto(this.cx + toX * this.dir, this.cy);
        return;
    };
    }

    public function resetBirdCageCooldown(): Void {
        var oldSkill: OldSkill = super.getOldSkill("birdCage");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "birdCage";
        }
        var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (!(0.0 < atk.coolDownF)) {
            atk.startCooldown(null);
        }
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float> = (this.cd.fastCheck.exists(1700790272) ? this.rushSkillInfo.props.speed : cast 1);
        return moveSpeedMul * cast(speed, Float);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var count: Int = this.children.length;
        var oldSkill: OldSkill = super.getOldSkill("birdCage");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "birdCage";
        }
        var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if ((this.queuedOldSkill == null || this.queuedOldSkill.a != atk) && !(0.0 < atk.coolDownF) && count < cast(this.birdCageSkillInfo.props.count, Int) && count > 0) {
            super.queueAttack(atk, false, null);
        }
        if (this.cd.fastCheck.exists(1700790272)) {
            tool.OnionSkin.fromEntity(this, null, null);
            if (!this.move.hasTarget() || super.hasSkillCharging()) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1700790272);
                this.spr.get_anim().setStateAnimSpeed("walk", 1.0);
                this.move.stop();
                var oldSkill2: OldSkill;
                oldSkill2 = super.getOldSkill("cc");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                super.queueAttack(Std.downcast(oldSkill2, tool.skill.OldMobSkill), false, null);
            }
        }
    }

    public override function canUpdateMove(): Bool {
        if (super.canUpdateMove()) {
            return !this.cd.fastCheck.exists(1700790272);
        }
        return false;
    }

    public function removeChildren(fly: en.mob.S_ZombieFly): Void {
        this.children.remove(fly);
        if (this.life > 0 && !this.destroyed && this.oldSkills != null) {
            var oldSkill: OldSkill = super.getOldSkill("birdCage");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "birdCage";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (!(0.0 < atk.coolDownF)) {
                atk.startCooldown(null);
            }
        }
    }

    public function reorganizeFlies(): Void {
        if (this.children.length == 0) {
            return;
        }
        var startFly: en.mob.S_ZombieFly = this.children[0];
        startFly.linked = this.children[this.children.length - 1];
        var startFlyCd: tool.Cooldown = startFly.cd;
        startFlyCd._setF(-2069889024, 0.8 * startFly.cd.baseFps, false);
        if (this.children.length == 2) {
            this.children[1].linked = null;
            return;
        }
        var i: Int = 0;
        var startAngle: Float = startFly.angle;
        var childrenLength: Int = this.children.length;
        for (i in 1...childrenLength) {
            var fly: en.mob.S_ZombieFly;
            fly = this.children[i];
            if (fly.life <= 0) {
                continue;
            }
            fly.angle = startAngle - i * 6.283185307179586 / this.children.length;
            var flyCd: tool.Cooldown;
            flyCd = fly.cd;
            flyCd._setF(-2069889024, 0.8 * fly.cd.baseFps, false);
            fly.linked = this.children[i - 1];
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyZombie.__eclids;
    }
}
