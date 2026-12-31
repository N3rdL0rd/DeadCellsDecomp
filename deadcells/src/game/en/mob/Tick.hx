// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

class Tick extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Tick {
        var e: en.mob.Tick = new en.mob.Tick(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [10536, 32068, 38538];

    @:s public var nextShot: Float;
    @:s public var shotRatio: Float;
    @:s public var sprYOffset: Float;
    @:s public var bossDoors: Array<en.inter.door.BossDoor>;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Tick", dmgTier, lifeTier);
        this.hei = 144.0;
        this.radius = 60.0;
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        this.allowHitOverlapAnims = false;
        super.hide(1.0);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.hidden = false;
        super.enableRepelling();
        this.visible = true;
    }

    public override function init(): Void {
        super.init();
        this.fillBossDoor();
    }

    public function fillBossDoor(): Void {
        this.bossDoors = ([] : Array<en.inter.door.BossDoor>);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            if (d.cx < this.cx) {
                d.closeAndLock(null);
            }
            this.bossDoors.push(d);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxTick: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxTick);
        if (fxTick != null) {
            if (fxTick.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxTick.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/Tick.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Tick0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadSlash1", "idleLoadSlash1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadSlash2", "idleLoadSlash2", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk1", "idleLoadAtk1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk2", "idleLoadAtk2", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadJump1", "idleLoadJump1", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadJump2", "idleLoadJump2", null, null, null);
        this.spr.get_anim().registerTransition("Jump1", "idle", "jump1Idle", null, null, null);
        this.spr.get_anim().registerTransition("Jump2", "idle", "jump2Idle", null, null, null);
    }

    public override function eliteAnger(enableBump: Bool = false): Void {
        if (this.affects[35].length > 0) {
            return;
        }
        Boot.ME.slowMo(0.4, 0.2, null, null);
        var value: Float = ((this : Entity).sprScaleX + (this : Entity).sprScaleY) * 0.5;
        (this : Entity).sprScaleX = (this : Entity).sprScaleY = value + 0.05;
        this._level.fx.eliteAnger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.setAffectS(34, 99999.0);
        super.setAffectS(8, 1.0);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (enableBump) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                e1.setAffectS(8, 0.35);
                e1.bumpAwayFrom(this, 1.6, null);
            }
        }
    }

    public function initSlash(id: String, fxId: String, followUp: Bool = false, canTurn: Bool = true): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = cast(inf.props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos(this, w * 0.5 + cast(inf.props.x, Float) * 24.0, this.hei * 0.5 - h * 0.5);
        atk.areas.push(a);
        atk.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        if (canTurn) {
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxTick, fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk.getCastSpeed());
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_).hitResult != HitResult.Miss) {
            if (inf.props.bump != null) {
                if (cast(inf.props.bump, Float) > 0.0) {
                    this_.bump(((this_ == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float) : Float), -0.1 * cast(inf.props.bump, Float), null);
                }
            }
        }
        return;
    };
        if (followUp) {
            atk.dynOnExecute = (this_) -> {
        var str: String = "followUp_" + id;
        var oldSkill: OldSkill = this.getOldSkill(str);
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + str;
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        return;
    };
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, 0.1 * this.cd.baseFps, false);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        super.resetQueuedOldSkill();
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.initSlash("highSlash", "fxTickAtk1", true);
        this.initSlash("followUp_highSlash", "fxTickAtk2", false, false);
        this.initSlash("longSlash", "fxTickSlash1/fxTickSlash1", true);
        this.initSlash("followUp_longSlash", "fxTickSlash2/fxTickSlash2");
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("jumpOver");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var sfx: hxd.res.Sound = hxd.Res.load(inf.sfxCharge).toSound();
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        this.shotRatio = 1.0 / (cast(inf.props.count, Int) + 1) * cast(inf.props.tick, Float);
        atk.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this.lookAt(this.aTarget);
        this.setAffectS(63, 99999.0);
        this._level.lAudio.playEvent(sfx, null, null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this.get_mvWalk().hJump(this.dir * cast(inf.props.distance, Float), cast(inf.props.height, Float), cast(inf.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1956642816, 99999.0 * this.cd.baseFps, false);
        this.nextShot = this.shotRatio;
        return;
    };
        atk.dynOnInterrupt = function(_arg: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(1956642816);
    };
        atk.canUse = () -> {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            value = 99999.0;
        } else {
            if (aTarget == null) {
                value2 = 99999.0;
            } else {
                value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        return value > cast(inf.props.range, Int);
    };
    }

    public function shoot(power: Dynamic, speed: Float, ang: Float): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
        var bullet: en.bu.PoisonSpit = new en.bu.PoisonSpit(this, atk, ang, 16573697, 9967360, 11518754, 13887744, 10192384, 11837440);
        bullet.init();
        var loadCache: hxd.res.Resource = ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound); });
        bullet.hitSound = bullet.blockSound = (cast loadCache : hxd.res.Sound);
        bullet.maxDist = (cast 11) * 1.5 * 24.0;
        this._level.fx.playAnimOld("shot", (bullet.cx + bullet.xr) * 24.0, (bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5, this.dir, null, null, null);
        this._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, 7819992);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1956642816);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.cd.fastCheck.exists(1956642816)) {
            var mvWalk: tool.mv.MobWalk = super.get_mvWalk();
            var ratio: Float = (mvWalk.curJump != null ? mvWalk.curJump.ratio : -1.0);
            flag = ratio >= this.nextShot;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var mvWalk2: tool.mv.MobWalk = super.get_mvWalk();
            var ratio2: Float = (mvWalk2.curJump != null ? mvWalk2.curJump.ratio : -1.0);
            flag2 = ratio2 <= 0.8;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.nextShot += this.shotRatio;
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("jumpOver");
            this.shoot(inf.power, cast(inf.props.speed, Float), Math.PI / 2.0);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (this.hidden) {
            return;
        }
        super.onDamage(a);
    }

    public override function reveal(): Void {
        var dir: Int;
        var frames: Float;
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer: Entity = this.revealer;
            if (revealer == null) {
                dir = this.dir;
            } else {
                dir = ((revealer.cx + revealer.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            super.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        super.lockAiS(this.revealDurationS);
        this.spr.get_anim().play("appear", null, null);
        pr.Game.ME.curLevel.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_tick_rising.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(262144000);
        if (get2 == null) {
            frames = 0.0;
        } else {
            frames = get2.frames;
        }
        cd2._setF(260046848, frames / this.cd.baseFps * 0.75 * cd3.baseFps, false);
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        super.onDetectRevealer(h);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            var children: Array<Room>;
            children = roomAt.children;
            var indexOf: Int;
            indexOf = children.indexOf((d._level == null ? null : (d._level == null ? null : d._level.map).getRoomAt(d.cx, d.cy)), null);
            if (indexOf == -1) {
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                var parent: Room;
                parent = roomAt2.parent;
                var roomAt3: Room;
                if (d._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (d._level == null ? null : d._level.map);
                    roomAt3 = levelMap3.getRoomAt(d.cx, d.cy);
                }
                if (parent != roomAt3) {
                    continue;
                }
            }
            d.closeAndLock(null);
        }
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var value: Float;
        if (!h.destroyed) {
            if (h == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr - (h.cx + h.xr);
                var value3: Float;
                value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                value = value2 * value2 + value3 * value3;
            }
        } else {
            return false;
        }
        return value <= 400.0;
    }

    public override function onDie(): Void {
        super.onDie();
        Boot.ME.slowMo(0.5, 0.5, null, null);
        if (this.bossDoors == null || this.bossDoors.length == 0) {
            this.fillBossDoor();
        }
        for (d in this.bossDoors) {
            var roomAt: Room;
            if (d._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (d._level == null ? null : d._level.map);
                roomAt = levelMap.getRoomAt(d.cx, d.cy);
            }
            d.openAndUnlock(roomAt.parent.rGroup == 71 && (d._level == null ? null : (d._level == null ? null : d._level.map).getRoomAt(d.cx, d.cy)).parent.rType == "Combat" ? 1 : -1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Tick.__eclids;
    }
}
