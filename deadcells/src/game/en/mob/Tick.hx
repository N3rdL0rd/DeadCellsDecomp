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
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var26: LevelMap = (this._level == null ? null : this._level.map);
                if (var26.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var51: LevelMap = (this._level == null ? null : this._level.map);
                    var var53: Int = this.cx;
                    var var54: Int = this.cy;
                    var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        var var71: Bool;
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var26: LevelMap = (this._level == null ? null : this._level.map);
                if (var26.hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var51: LevelMap = (this._level == null ? null : this._level.map);
                    var var53: Int = this.cx;
                    var var54: Int = this.cy;
                    var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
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
        var var41: Float = ((this : Entity).sprScaleX + (this : Entity).sprScaleY) * 0.5;
        (this : Entity).sprScaleX = (this : Entity).sprScaleY = var41 + 0.05;
        this._level.fx.eliteAnger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.setAffectS(34, 99999.0);
        super.setAffectS(8, 1.0);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (enableBump) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var67: tool.Team;
                var67 = this._team;
                e = var67.opponentsIterator.reset(var67);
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
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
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
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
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
        var var11: String = "followUp_" + id;
        var oldSkill: OldSkill = this.getOldSkill(var11);
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + var11;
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
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.lookAt(this.aTarget);
        this.setAffectS(63, 99999.0);
        this._level.lAudio.playEvent(sfx, null, null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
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
        var var3: Float;
        var var16: Float;
        var var24: Float;
        var var40: Float;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var3 = 99999.0;
        } else {
            if (aTarget2 == null) {
                var16 = 99999.0;
            } else {
                var24 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                var40 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                var16 = var24 * var24 + var40 * var40;
            }
            var3 = Math.sqrt(var16);
        }
        return var3 > cast(inf.props.range, Int);
    };
    }

    public function shoot(power: Dynamic, speed: Float, ang: Float): Void {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
        var bullet: en.bu.PoisonSpit = new en.bu.PoisonSpit(this, atk, ang, 16573697, 9967360, 11518754, 13887744, 10192384, 11837440);
        bullet.init();
        var loadCache2: hxd.res.Resource = ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound); });
        bullet.hitSound = bullet.blockSound = (cast loadCache2 : hxd.res.Sound);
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
        var var7: Bool;
        if (this.cd.fastCheck.exists(1956642816)) {
            var mvWalk: tool.mv.MobWalk = super.get_mvWalk();
            var var8: Float = (mvWalk.curJump != null ? mvWalk.curJump.ratio : -1.0);
            var7 = var8 >= this.nextShot;
        } else {
            var7 = false;
        }
        var var11: Bool;
        if (var7) {
            var mvWalk2: tool.mv.MobWalk = super.get_mvWalk();
            var var23: Float = (mvWalk2.curJump != null ? mvWalk2.curJump.ratio : -1.0);
            var11 = var23 <= 0.8;
        } else {
            var11 = false;
        }
        if (var11) {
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
        var var5: Int;
        var var58: Float;
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer2: Entity = this.revealer;
            if (revealer2 == null) {
                var5 = this.dir;
            } else {
                var5 = ((revealer2.cx + revealer2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var47: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var47) {
                this.onDirChange(var47);
            }
            @:bypassAccessor this.dir = var47;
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
            var58 = 0.0;
        } else {
            var58 = get2.frames;
        }
        cd2._setF(260046848, var58 / this.cd.baseFps * 0.75 * cd3.baseFps, false);
    }

    public override function onDetectRevealer(h: en.Hero): Void {
        super.onDetectRevealer(h);
        for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            var var13: Room;
            if (this._level == null) {
                var13 = null;
            } else {
                var var14: LevelMap = (this._level == null ? null : this._level.map);
                var13 = var14.getRoomAt(this.cx, this.cy);
            }
            var children2: Array<Room>;
            children2 = var13.children;
            var indexOf2: Int;
            indexOf2 = children2.indexOf((d._level == null ? null : (d._level == null ? null : d._level.map).getRoomAt(d.cx, d.cy)), null);
            if (indexOf2 == -1) {
                var var35: Room;
                if (this._level == null) {
                    var35 = null;
                } else {
                    var var37: LevelMap = (this._level == null ? null : this._level.map);
                    var35 = var37.getRoomAt(this.cx, this.cy);
                }
                var parent2: Room;
                parent2 = var35.parent;
                var var16: Room;
                if (d._level == null) {
                    var16 = null;
                } else {
                    var var44: LevelMap = (d._level == null ? null : d._level.map);
                    var16 = var44.getRoomAt(d.cx, d.cy);
                }
                if (parent2 != var16) {
                    continue;
                }
            }
            d.closeAndLock(null);
        }
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        var var3: Float;
        if (!h.destroyed) {
            if (h == null) {
                var3 = 99999.0;
            } else {
                var var16: Float;
                var16 = this.cx + this.xr - (h.cx + h.xr);
                var var29: Float;
                var29 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var3 = var16 * var16 + var29 * var29;
            }
        } else {
            return false;
        }
        return var3 <= 400.0;
    }

    public override function onDie(): Void {
        super.onDie();
        Boot.ME.slowMo(0.5, 0.5, null, null);
        if (this.bossDoors == null || this.bossDoors.length == 0) {
            this.fillBossDoor();
        }
        for (d in this.bossDoors) {
            var var15: Room;
            if (d._level == null) {
                var15 = null;
            } else {
                var var17: LevelMap = (d._level == null ? null : d._level.map);
                var15 = var17.getRoomAt(d.cx, d.cy);
            }
            d.openAndUnlock(var15.parent.rGroup == 71 && (d._level == null ? null : (d._level == null ? null : d._level.map).getRoomAt(d.cx, d.cy)).parent.rType == "Combat" ? 1 : -1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Tick.__eclids;
    }
}
