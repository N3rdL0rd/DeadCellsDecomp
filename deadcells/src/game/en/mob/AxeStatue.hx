// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import shader.Stone;

class AxeStatue extends en.Mob {
    public static var __eclids: Array<Int> = [22484, 32068, 38538];

    @:s public var isAwake: Bool;
    public var awakeningDistance: Float = 3.0;
    public var antichamber: en.inter.zdoor.TumulusAntichamberZDoor;
    public var hideSpr: HSprite;
    public var isRevealed: Bool;
    public var glowShader: GlowKey;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "AxeStatue", dmgTier, lifeTier);
        this.hei = 144.0;
        this.radius = 36.0;
        this.useRectHitbox = true;
        this.isAwake = false;
        this.isRevealed = false;
        this.disableDeathSplatter = true;
        super.disableAllPhysics(true);
        super.hide(0.8);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AxeStatue {
        var e: en.mob.AxeStatue = new en.mob.AxeStatue(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function init(): Void {
        super.init();
        for (zDoor in this._level.getEntities(en.inter.zdoor.TumulusAntichamberZDoor)) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = this.getLevelMap();
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            var roomAt2: Room;
            if (zDoor._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = zDoor.getLevelMap();
                roomAt2 = levelMap2.getRoomAt(zDoor.cx, zDoor.cy);
            }
            if (roomAt == roomAt2) {
                this.antichamber = zDoor;
                break;
            }
        }
    }

    public function enablePhysics(): Void {
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.baseWeight = cast(this.infos.weight, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Statue4.atlas");
        super.initSprite(lib, "inactive", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Statue40_n));
        this.sprScaleX = 1.0;
        this.sprScaleY = 1.0;
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.isAwake) {
            if (this.cd != null && this.cd.has("tempDeath")) {
                return true;
            }
            return this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this.isAwake) {
            var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = this.getLevelMap(); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            flag3 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag3;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var cx2: Int;
        var cx: Int;
        var flag: Bool;
        if (this.isAwake) {
            flag = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value2 = this.getLevelMap(); var cx2 = this.cx; var cx = this.cy; cx2 >= 0 && cx2 < value2.wid && cx >= 0 && cx < value2.hei && value2.collisions[cx2 + cx * value2.wid] & 512 != 0; });
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 2, null, function(): Bool {
        var cx2: Int;
        var cx: Int;
        var flag: Bool;
        if (this.isAwake) {
            flag = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value2 = this.getLevelMap(); var cx2 = this.cx; var cx = this.cy; cx2 >= 0 && cx2 < value2.wid && cx >= 0 && cx < value2.hei && value2.collisions[cx2 + cx * value2.wid] & 512 != 0; });
        } else {
            flag = false;
        }
        var flag4: Bool;
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag4 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.001;
        } else {
            flag4 = false;
        }
        if (flag4 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 1, null, () -> this.isAwake);
        this.spr.get_anim().registerStateAnim("inactive", 0, null, () -> !this.isAwake);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        if (this.hidden) {
            this.hideSpr = Assets.getSprMob("AxeStatue", false);
            this.hideSpr.get_anim().play("inactive", null, null);
            this.hideSpr.setFrame(0);
            this.hideSpr.get_anim().stopWithoutStateAnims(null, null);
            (cast this.hideSpr.addShader(new Stone(3.0, 1.25)) : Stone);
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: cast(this.infos.props.color, Int) }];
            this.glowShader = new GlowKey(colorsData);
            (cast this.hideSpr.addShader(this.glowShader) : GlowKey);
            this._level.scroller.addChildAt(this.hideSpr, Const.DP_ROOM_BACK_FX);
            this.hideSpr.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.hideSpr, "MainProps");
            var hideSpr: HSprite = this.hideSpr;
            hideSpr.x = (this.cx + this.xr) * 24.0;
            hideSpr.y = (this.cy + this.yr) * 24.0;
        }
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.lastAtkData != null) {
            this._level.fx.axeStatueDeath(this.lastAtkData.getHitX(), this.lastAtkData.getHitY(), this.radius * 2.0, this.hei, this.lastAtkData.dirSourceToTarget(), (this.cy + this.yr) * 24.0);
        }
        this._level.viewport.shakeS(1.2, 1.2, 0.5);
        if (this.antichamber != null) {
            this.antichamber.decrementNbOfDefenders();
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.aTarget != null ? 1.8 : 1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.isRevealed = true;
        this.hidden = false;
        this.visible = true;
        this.isAwake = true;
        this.hideSpr.set_visible(false);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.isAwake;
    }

    public override function canApplyRepelling(): Bool {
        if (this.isAwake) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("stomp");
        var stompOffset: Float = -inf.radius * 0.5 + 3.0;
        var stomp: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        stomp.addFrontRect(inf.radius, cast(inf.props.height, Float), stompOffset, inf.props.distance, false);
        stomp.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).setSpeed(cast(inf.chargeAnimSpd, Float)).play("loadAtkA", 99999, true);
        stomp.playChargeSfx(null, null);
        return;
    };
        stomp.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        play.setSpeed(cast(inf.execAnimSpd, Float));
        play.play("atkALoadIdle", 1, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        stomp.dynOnExecute = function(_arg): Void { stomp.playReleaseSfx(null, null); };
        stomp.dynOnChargeComplete = () -> {
        var stompCenterX: Float = (this.cx + this.xr) * 24.0 - stompOffset * 24.0 * this.dir;
        var stompRadius: Float = (inf.radius + 2.0) * 24.0;
        this._level.fx.axeStatueStomp(stompCenterX, (this.cy + 1) * 24, stompRadius, 8945266);
        this._level.viewport.shakeS(0.0, 1.0, 0.5);
        return;
    };
        stomp.dynOnTouchEntity = (e) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            e.bump((e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
            e.setAffectS(8, cast(inf.props.duration, Float));
        }
        return;
    };
        stomp.applyOnTouchOtherMobsMethod = true;
        stomp.dynOnTouchOtherMobs = (e) -> {
        var mob: en.mob.AxeStatue = Std.downcast(e, en.mob.AxeStatue);
        if (mob == null) {
            e.bump((e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
            var propsDuration: Float = cast(inf.props.duration, Float);
            e.setAffectS(8, propsDuration);
        }
        return;
    };
        var slashOffset: Int = 3;
        var inf2: Data.Mob_skill = super.getOldSkillInfos("slash");
        var slash: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        slash.addFrontRect(inf2.radius, cast(inf2.props.height, Float), (slashOffset : Float), inf2.props.distance, false);
        slash.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).setSpeed(cast(inf2.chargeAnimSpd, Float)).play("loadAtkB", 99999, true);
        slash.playChargeSfx(null, null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 24 * 2.8, (this.cy + this.yr) * 24.0 - 72.0, inf2.charge, 10862801);
        return;
    };
        slash.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        play.setSpeed(cast(inf2.execAnimSpd, Float));
        play.playCustomSequence("atkBLoadIdle", 0, 31, true);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float) * 2.0;
        }
        return;
    };
        slash.dynOnChargeComplete = () -> {
        slash.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("FxStatueAtkB/fxStatueAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 7.0, this.dir, cast 1, 1.25 * slash.getCastSpeed(), true, 0.8);
        return;
    };
        slash.dynOnTouchEntity = (inf) -> {
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var flag: Bool;
        flag = this.sightCheck(inf);
        if (!flag || inf.cd.has("slashHit" + this.__uid)) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        a.addTag(22);
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess()) {
            inf.bump((inf == null ? this.dir : ((this.cx + this.xr) * 24.0 > (inf.cx + inf.xr) * 24.0 ? -1 : 1)) * cast(inf2.props.bump, Float), 0.0, null);
            var infCd: tool.Cooldown = inf.cd;
            var n57: Int = 1923088384 | (this.__uid & 2097151);
            infCd._setF(n57, 0.5 * inf.cd.baseFps, false);
        }
        return;
    };
    }

    public override function playDamageSounds(a: tool.atk.AttackData): Void {
        if (this.life <= 0) {
            this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_statue_die, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var dotCd: Float = 0.25;
            var enumIndex: Int = Type.enumIndex(a.dmgType);
            var snd: hxd.res.Sound;
            switch (enumIndex) {
                case 2, 11:
                    if (!this.cd.hasSetS("bleedSfx", dotCd, false)) {
                        snd = hxd.Res.sfx.weapon.hit_blood;
                    } else {
                        snd = null;
                    }
                case 3:
                    if (!this.cd.hasSetS("poisonSfx", dotCd, false)) {
                        snd = hxd.Res.sfx.weapon.hit_poison;
                    } else {
                        snd = null;
                    }
                case 5:
                    if (!this.cd.hasSetS("fireSfx", dotCd, false)) {
                        snd = hxd.Res.sfx.weapon.hit_fire;
                    } else {
                        snd = null;
                    }
                default:
                    snd = hxd.Res.sfx.enm.enm_zmb_dmg;
            }
            if (snd != null) {
                this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function behaviourAi(): Void {
        if (this.isAwake) {
            super.behaviourAi();
            var flag: Bool;
            if (this.aTarget != null) {
                var aTarget2: Entity = this.aTarget;
                var dir: Int;
                dir = this.dir;
                var dir3: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                flag = dir == dir3;
            } else {
                flag = false;
            }
            var inRange: Bool;
            if (flag && super.get_pf() == this.aTarget.get_pf()) {
                var aTarget3: Entity = this.aTarget;
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                inRange = dist <= 4.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                this.move.stop();
            }
        }
    }

    public override function getSkillSpeedMul(): Float {
        return (this.elite ? 1.4 : 1.0);
    }

    public override function reveal(): Void {
        if (this.isRevealed) {
            return;
        }
        this.isRevealed = true;
        this._level.cm.create({
            this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_statue_wake, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            this.changeStatueGlowColor(cast(this.infos.glowInnerColor, Int), cast(this.infos.glowOuterColor, Int));
            this._level.viewport.shakeS(1.2, 1.2, 2.0);
        });
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var cellX: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var ceilY: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(cellX * 24.0, ceilY, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var cellX: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var ceilY: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(cellX * 24.0, ceilY, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var cellX: Float = this.cx + this.xr;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var ceilY: Int = levelMap.getCeilY(this.cx, this.cy, null, null) * 24;
        var value2: Float = this.radius / 2.0;
        fx2.lightningBolt(cellX * 24.0, ceilY, (this.cx + this.xr) * 24.0 + Math.random() * value2 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.75, 5.0 + Math.random() * 5.0, 16711680, 16744448, null, null, null);
    }, 0, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 50), 0, null);
        this._level.cm.__add(function(): Void {
        }, 400, null);
        this._level.cm.__add(() -> this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, 200), 0, null);
        this._level.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        this.tw.createMs(this.hideSpr.alpha, 0.0, 400.0);
    }, 0, null);
        this._level.cm.__add(function(): Void {
        }, 200, null);
        this._level.cm.__add(function(): Void { this.hidden = false; }, 0, null);
        this._level.cm.__add(() -> this.enableRepelling(), 0, null);
        if (this.revealer != null) {
            this._level.cm.__add(function() {
        var arg0Revealer: Entity = this.revealer;
        var dir: Int = this.dirTo(arg0Revealer);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
    }, 0, null);
            this._level.cm.__add(() -> this.addThreat(this.revealer, 100.0), 0, null);
        }
        this._level.cm.__add(function(): Void { this.visible = true; }, 0, null);
        this._level.cm.__add(() -> this.lockAiS(this.revealDurationS), 0, null);
        this._level.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd.setF("risingImmunity", (this.cd.getF("rising")) / this.cd.baseFps * 0.75 * arg0Cd2.baseFps, false);
    }, 0, null);
        this._level.cm.__add(function(): Void { this.isAwake = true; }, 0, null);
        this._level.cm.__add(() -> this.enablePhysics(), 0, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("rising") && !this.cd.hasSetF("riseFx", 0.06 * this.cd.baseFps, false)) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd.getRatio("rising"), null);
        }
        if (!super.aiLocked() && !super.hasSkillCharging() && (this.spr.groupName == "atk" || this.spr.groupName == "hit" || this.spr.groupName == "atkLoad")) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function changeStatueGlowColor(inner: Int, outer: Int): Void {
        if (this.glowShader != null) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: inner, outer: outer }];
            this.glowShader.setGlowDatas(colorsData);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AxeStatue.__eclids;
    }
}
