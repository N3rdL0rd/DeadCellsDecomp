// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12165;
class AnchorGuy extends en.Mob {
    public static var __eclids: Array<Int> = [20797, 32068, 38538];
    public var anchorTargetCX: Int = 0;
    public var anchorTargetCY: Int = 0;
    public var hasAnchorTarget: Bool;
    public var chain: tool.Chain;
    public var tenseChainLength: Float = Math.POSITIVE_INFINITY;
    public var runFactor: Float = 1.0;
    public var anchorBullet: en.bu.Anchor = null;
    public var anchorAmmo: en.bu.AnchorAmmo = null;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "AnchorGuy", dmgTier, lifeTier);
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.hei = 44.400000000000006;
        this.radius = 18.240000000000002;
        this.hasAnchorTarget = false;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AnchorGuy {
        var e: en.mob.AnchorGuy = new en.mob.AnchorGuy(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_anchorPointX(): Float {
        if (this.anchorBullet != null) {
            var anchorBullet2: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet2.cx + anchorBullet2.xr) * 24.0;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo2.cx + anchorAmmo2.xr) * 24.0;
        }
        return super.get_headX();
    }

    public function get_anchorPointY(): Float {
        if (this.anchorBullet != null) {
            var anchorBullet2: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet2.cy + anchorBullet2.yr) * 24.0 - anchorBullet2.hei * 0.5;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo2.cy + anchorAmmo2.yr) * 24.0 - anchorAmmo2.hei * 0.5;
        }
        return super.get_headY() + 10.0;
    }

    public override function init(): Void {
        super.init();
        this.oneWayToDestroyCandidates = ([] : Array<en.inter.BreakableOneWay>);
        this.chain = new tool.Chain(null, null, (null : Null<h3d.mat.Texture>));
        this.chain.canCollide = true;
        var chain2: tool.Chain = this.chain;
        var var13: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chain2.init(var13, this._infos.props.chainSegmentCount, this, null);
        this.chain.getEndX = () -> this.get_anchorPointX();
        this.chain.getEndY = () -> this.get_anchorPointY();
        this.chain.getStartX = () -> this.get_headX();
        this.chain.getStartY = () -> this.get_headY() + 10.0;
        this.chain.offsetY = -this.hei * 0.5;
        this.tenseChainLength = this.chain.getNbSegments() * this.chain.segmentLength * 0.9;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.runFactor = cast(this._infos.props.runFactor, Float);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chain != null) {
            this.chain.dispose();
        }
        this.chain = null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AnchorBoy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AnchorBoy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jump", 11, null, function(): Bool {
        if (this.isFalling()) {
            return !this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        if (this.isFalling()) {
            return this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stunAnchor", 8, null, function(): Bool {
        if (this.isStun()) {
            return this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stunNoAnchor", 8, null, function(): Bool {
        if (this.isStun()) {
            return !this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 5, null, function(): Bool {
        if (!this.isAnchorMode()) {
            return this.isWalking();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.isAnchorMode());
        this.spr.get_anim().registerStateAnim("idleNoAnchor", 0, null, () -> !this.isAnchorMode());
        var anim: AnimManager = this.spr.get_anim();
        var var109_src = ["land"];
        var var28: Array<String> = ["idle"];
        for (var109 in var109_src) {
            for (var112 in var28) {
                anim.registerTransition(var109, var112, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public function isStun(): Bool {
        if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15 || this.cd.fastCheck.exists(555745280)) {
            return true;
        }
        var var23: Bool = false;
        if (this._level != null) {
            var var12: LevelMap = (this._level == null ? null : this._level.map);
            if (var12 != null) {
                var var34: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var var38: Int = this.cy + 1;
                var var63: LevelMap;
                var var65: Int;
                var var66: Int;
                if (var34.hasColl(cx2, var38) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var23 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        var63 = null;
                    } else {
                        var63 = this._level.map;
                    }
                    var65 = this.cx;
                    var66 = this.cy;
                    var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = false;
        }
        if (var23) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }

    public function isFalling(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var30: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var32: Int;
                var32 = this.cy + 1;
                var var55: LevelMap;
                var var57: Int;
                var var58: Int;
                if ((cx2 >= 0 && cx2 < var30.wid && var32 >= 0 && var32 < var30.hei ? var30.collisions[cx2 + var32 * var30.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var55 = null;
                        } else {
                            var55 = this._level.map;
                        }
                        var57 = this.cx;
                        var58 = this.cy;
                        var18 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return true;
        }
        var var80: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var80 = 0.0;
            } else {
                var80 = get2.frames;
            }
        } else {
            return false;
        }
        return var80 / this.cd.baseFps >= 0.1;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("anchorThrow");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.triggerDistance, null, null);
        a.addAboveRect(2.0 * inf.radius + cast(inf.props.triggerDistance, Float) / 2.0, cast(inf.props.height, Float) / 2.0, -cast(inf.props.triggerDistance, Float) / 2.0, null);
        a.canUse = this.isAnchorMode;
        a.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        a.playChargeSfx(null, null);
        this.anchorTargetCX = this.aTarget.cx;
        this.anchorTargetCY = this.aTarget.cy;
        return;
    };
        a.dynOnCharging = (this_) -> {
        var propsDelay: Float = cast(inf.props.delay, Float);
        if (propsDelay < this_ && !this.hasAnchorTarget) {
            this.anchorTargetCX = this.aTarget.cx;
            this.anchorTargetCY = this.aTarget.cy;
            this.hasAnchorTarget = true;
        }
        this._level.fx.chargeCaster(this, this_, 16711680);
        return;
    };
        a.dynOnChargeComplete = function(): Void {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                var propsSpeed: Float = cast(inf.props.speed, Float);
                var anchorTargetCX2: Int = this.anchorTargetCX;
                var anchorTargetCY2: Int = this.anchorTargetCY;
                if (this._infos == null) {
                    var get2: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
                if (this._infos == null) {
                    var get3: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                var anchor: en.bu.Anchor = new en.bu.Anchor(this, a, propsSpeed, anchorTargetCX2, anchorTargetCY2, glowInnerColor2, cast(this._infos.glowOuterColor, Int), inf.sfxHit);
                anchor.init();
                this.anchorBullet = anchor;
                var anchorBullet2: en.bu.Anchor = this.anchorBullet;
                var var65: Null<Float> = 2.0;
                if (var65 == null) {
                    var65 = 1.0;
                }
                anchorBullet2.removeAllLights(true);
                anchorBullet2.createLight(16758801, 1.2 * cast(var65, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                this.anchorBullet.maxDist = cast(inf.props.distance, Float) * 24.0;
                if (this._infos == null) {
                    var get4: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get4;
                }
                this.anchorBullet.trailColor1 = cast(this._infos.flesh1, Int);
                if (this._infos == null) {
                    var get5: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get5;
                }
                this.anchorBullet.trailColor2 = cast(this._infos.flesh2, Int);
                this.anchorBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
                this.anchorBullet.onBulletHit = function(this_: Entity, e: tool.atk.AttackData) {
                if (e != null && e.isSuccess()) {
                    this_.bump((this_ == null ? this.dir : ((this.cx + this.xr) * 24.0 > (this_.cx + this_.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
                    var propsDuration: Float = cast(inf.props.duration, Float);
                    this_.setAffectS(8, propsDuration);
                }
            };
                this.anchorBullet.onTouchGroundCallback = function() {
                if (this.chain != null) {
                    this.chain.setMode(tool.ChainMode.InverseKinematic);
                }
                if (this.spr != null) {
                    var spr2: HSprite = this.spr;
                    spr2.rotation = 0.0;
                }
            };
                this.anchorTargetCX = 0;
                this.anchorTargetCY = 0;
                this.hasAnchorTarget = false;
                this.setAffectS(64, 99999.0);
                this.setAffectS(8, cast(inf.props.duration2, Float));
                this.lockAiS(cast(inf.props.duration2, Float));
        };
        a.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null);
        a.playReleaseSfx(null, null);
        return;
    };
        a.dynOnTouchEntity = (e) -> {};
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 20797) : Array<en.mob.AnchorGuy>)) {
            var1.push(var8);
        }
        return var1;
    };
        this.teleJump.chooseDestination = this.getAnchorPosition;
        this.teleJump.onJumpEndCallback = function() {
        if (this.anchorAmmo != null) {
            this.anchorAmmo.destroy();
            this.anchorAmmo = null;
        }
        this.removeAllAffects(64);
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("slash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(inf1.radius, cast(inf1.props.height, Float), null, null, null);
        atk.canUse = this.isAnchorMode;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        for (entity in this._level.listCurrentQuadElements) {
            if (atk.getTouchingAreaFor(entity) != null && Std.is(entity, en.inter.BreakableOneWay)) {
                this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        var var74: (Void -> Array<en.inter.BreakableOneWay>) = () -> {
        this._level.fx.playEnmAnim(inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), false);
        this._level.viewport.shakeS(0.0, 0.4, 0.4);
        this.setAffectS(63, cast(inf1.props.delay, Float));
        for (e in this.oneWayToDestroyCandidates) {
            e.kill();
        }
        var oneWayToDestroyCandidates2: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        return oneWayToDestroyCandidates2;
    };
        var var75: (Void -> Void) = var74;
        atk.dynOnChargeComplete = var75;
        atk.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var97: Bool;
        var var143: LevelMap;
        var var17: LevelMap;
        var var229: LevelMap;
        var var41: Bool;
        var var239: Int;
        var var245: LevelMap;
        var var36: LevelMap;
        var var336: LevelMap;
        var var46: Bool;
        var var350: Int;
        var var355: Bool;
        var var378: LevelMap;
        var var397: Bool;
        var var411: LevelMap;
        var var465: LevelMap;
        var var61: Bool;
        var var479: Int;
        var var494: LevelMap;
        var var516: Bool;
        var var530: LevelMap;
        var var587: LevelMap;
        var var595: Bool;
        var var602: Int;
        var var62: ((Int, Int) -> Bool);
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var var6: Entity = this;
        var doorBlocked: Bool;
        if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
            var doorMap: LevelMap = (this._level == null ? null : this._level.map);
            var doorCx: Int = inf.cx;
            var doorCy: Int = inf.cy;
            doorBlocked = doorMap.hasColl(doorCx, doorCy);
        } else {
            doorBlocked = false;
        }
        var probeResult: Bool;
        if (doorBlocked) {
            probeResult = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
        } else {
        var var104: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var115: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var124: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
        var var135: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
        if (sightSpot != null) {
            var var136: Int = var104;
            var var31: Int = var115;
            var var32: Int = var124;
            var var33: Int = var135;
            var var138: LevelMap = (var6._level == null ? null : var6._level.map);
            var var18: LevelMap;
            var var39: Bool;
            if (!(var104 >= 0 && var104 < var138.wid && var115 >= 0 && var115 < var138.hei) || var138.hasColl(var104, var115) && var138.collisions[var104 + var115 * var138.wid] & 4 == 0) {
                if (sightOneWay) {
                    var18 = (var6._level == null ? null : var6._level.map);
                    var39 = var104 >= 0 && var104 < var18.wid && var115 >= 0 && var115 < var18.hei && (var18.collisions[var104 + var115 * var18.wid] & 8 != 0 && (!(var18.hasColl(var104, var115 + 1)) || ({ var rtIndex = var115 - 1; var104 >= 0 && var104 < var18.wid && rtIndex >= 0 && rtIndex < var18.hei && var18.collisions[var104 + (rtIndex) * var18.wid] & 512 != 0; })));
                } else {
                    var39 = false;
                }
            } else {
                var39 = true;
            }
            var var42: Bool;
            if (!var39) {
                var var224: LevelMap = (var6._level == null ? null : var6._level.map);
                var var226: Int;
                var226 = cast(sightSpot, Int);
                var var229: Int;
                var229 = var104 + var115 * var224.wid;
                if (var229 >= var224.fastSpots.length) {
                    var42 = false;
                } else {
                    var var43: SpotFlags;
                    var43 = var224.fastSpots[var229];
                    if (var43 != null && (var226 > 31 ? var43.high : var43.low) & 1 << var226 != 0) { var42 = true; } else { var42 = false; }
                }
            } else {
                var42 = true;
            }
            var var350: Bool;
            if (var42) {
                var var240: LevelMap = (var6._level == null ? null : var6._level.map);
                var var37: LevelMap;
                var var45: Bool;
                if (!(var124 >= 0 && var124 < var240.wid && var135 >= 0 && var135 < var240.hei) || var240.hasColl(var124, var135) && var240.collisions[var124 + var135 * var240.wid] & 4 == 0) {
                    if (sightOneWay) {
                        var37 = (var6._level == null ? null : var6._level.map);
                        var45 = var124 >= 0 && var124 < var37.wid && var135 >= 0 && var135 < var37.hei && (var37.collisions[var124 + var135 * var37.wid] & 8 != 0 && (!(var37.hasColl(var124, var135 + 1)) || ({ var rtIndex = var135 - 1; var124 >= 0 && var124 < var37.wid && rtIndex >= 0 && rtIndex < var37.hei && var37.collisions[var124 + (rtIndex) * var37.wid] & 512 != 0; })));
                    } else {
                        var45 = false;
                    }
                } else {
                    var45 = true;
                }
                var var46: Bool;
                if (!var45) {
                    var var331: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var333: Int;
                    var333 = cast(sightSpot, Int);
                    var var336: Int;
                    var336 = var124 + var135 * var331.wid;
                    if (var336 >= var331.fastSpots.length) {
                        var46 = false;
                    } else {
                        var var341: SpotFlags;
                        var341 = var331.fastSpots[var336];
                        if (var341 != null && (var333 > 31 ? var341.high : var341.low) & 1 << var333 != 0) { var46 = true; } else { var46 = false; }
                    }
                } else {
                    var46 = true;
                }
                var350 = !var46;
            } else {
                var350 = true;
            }
            if (var350) {
                probeResult = false;
            } else {
            var var353: Int = var135 - var115;
            var var354: Int = var124 - var104;
            var var356: Int = (var353 < 0 ? -var353 : var353);
            var var358: Int = (var354 < 0 ? -var354 : var354);
            var var359: Bool = var356 > var358;
            if (var359) {
                var136 = var115;
                var31 = var104;
                var32 = var135;
                var33 = var124;
            }
            if (var32 < var136) {
                var var360: Int;
                var360 = var136;
                var136 = var32;
                var32 = var360;
                var var361: Int;
                var361 = var31;
                var31 = var33;
                var33 = var361;
            }
            var var362: Int = var32 - var136;
            var var363: Int = var33 - var31;
            var var365: Int = Math.floor(((var363 < 0 ? -var363 : var363) : Int));
            var var369: Int = Math.floor(var362 / 2.0);
            var var50: Int = var31;
            var var51: Int = (var31 < var33 ? 1 : -1);
            var var370: Bool = true;
            if (var359) {
                for (var371 in var136...var32 + 1) {
                    var var373: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var406: LevelMap;
                    var var59: Bool;
                    if (!(var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei) || (var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei ? var373.collisions[var50 + var371 * var373.wid] & 1 != 0 : true) && var373.collisions[var50 + var371 * var373.wid] & 4 == 0) {
                        if (sightOneWay) {
                            var406 = (var6._level == null ? null : var6._level.map);
                            var59 = var50 >= 0 && var50 < var406.wid && var371 >= 0 && var371 < var406.hei && (var406.collisions[var50 + var371 * var406.wid] & 8 != 0 && (!(var406.hasColl(var50, var371 + 1)) || ({ var rtIndex = var371 - 1; var50 >= 0 && var50 < var406.wid && rtIndex >= 0 && rtIndex < var406.hei && var406.collisions[var50 + (rtIndex) * var406.wid] & 512 != 0; })));
                        } else {
                            var59 = false;
                        }
                    } else {
                        var59 = true;
                    }
                    var var61: Bool;
                    if (!var59) {
                        var var460: LevelMap = (var6._level == null ? null : var6._level.map);
                        var var462: Int;
                        var462 = cast(sightSpot, Int);
                        var wid4: Int;
                        var var465: Int;
                        var465 = var50 + var371 * var460.wid;
                        if (var465 >= var460.fastSpots.length) {
                            var61 = false;
                        } else {
                            var var470: SpotFlags;
                            var470 = var460.fastSpots[var465];
                            if (var470 != null && (var462 > 31 ? var470.high : var470.low) & 1 << var462 != 0) { var61 = true; } else { var61 = false; }
                        }
                    } else {
                        var61 = true;
                    }
                    if (!var61) {
                        var370 = false;
                        break;
                    }
                    var var480: Int;
                    var480 = var369 - var365;
                    var369 = var480;
                    if (var480 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            } else {
                for (var487 in var136...var32 + 1) {
                    var var489: LevelMap = (var6._level == null ? null : var6._level.map);
                    var var525: LevelMap;
                    var var580: Bool;
                    if (!(var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei) || (var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei ? var489.collisions[var487 + var50 * var489.wid] & 1 != 0 : true) && var489.collisions[var487 + var50 * var489.wid] & 4 == 0) {
                        if (sightOneWay) {
                            var525 = (var6._level == null ? null : var6._level.map);
                            var580 = var487 >= 0 && var487 < var525.wid && var50 >= 0 && var50 < var525.hei && (var525.collisions[var487 + var50 * var525.wid] & 8 != 0 && (!(var525.hasColl(var487, var50 + 1)) || ({ var rtIndex = var50 - 1; var487 >= 0 && var487 < var525.wid && rtIndex >= 0 && rtIndex < var525.hei && var525.collisions[var487 + (rtIndex) * var525.wid] & 512 != 0; })));
                        } else {
                            var580 = false;
                        }
                    } else {
                        var580 = true;
                    }
                    var var590: Bool;
                    if (!var580) {
                        var var582: LevelMap = (var6._level == null ? null : var6._level.map);
                        var var584: Int;
                        var584 = cast(sightSpot, Int);
                        var wid7: Int;
                        var var587: Int;
                        var587 = var487 + var50 * var582.wid;
                        if (var587 >= var582.fastSpots.length) {
                            var590 = false;
                        } else {
                            var var593: SpotFlags;
                            var593 = var582.fastSpots[var587];
                            if (var593 != null && (var584 > 31 ? var593.high : var593.low) & 1 << var584 != 0) { var590 = true; } else { var590 = false; }
                        }
                    } else {
                        var590 = true;
                    }
                    if (!var590) {
                        var370 = false;
                        break;
                    }
                    var var603: Int;
                    var603 = var369 - var365;
                    var369 = var603;
                    if (var603 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            }
            probeResult = var370;
            }
        } else {
        var var607: Int = var104;
        var var608: Int = var115;
        var var609: Int = var124;
        var var610: Int = var135;
        var var62: ((Int, Int) -> Bool) = (sightOneWay ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var var615: Int;
        var var617: Int;
        if (!(var62(var104, var115) && var62(var124, var135))) {
            probeResult = false;
        } else {
        var var614: Int = var135 - var115;
        var615 = var124 - var104;
        var617 = (var614 < 0 ? -var614 : var614);
        var var619: Int = (var615 < 0 ? -var615 : var615);
        var var620: Bool = var617 > var619;
        if (var620) {
            var607 = var115;
            var608 = var104;
            var609 = var135;
            var610 = var124;
        }
        if (var609 < var607) {
            var var621: Int = var607;
            var607 = var609;
            var609 = var621;
            var var622: Int = var608;
            var608 = var610;
            var610 = var622;
        }
        var var623: Int = var609 - var607;
        var var624: Int = var610 - var608;
        var var628: Int = Math.floor(((var624 < 0 ? -var624 : var624) : Int));
        var var632: Int = Math.floor(var623 / 2.0);
        var var633: Int = var608;
        var var634: Int = (var608 < var610 ? 1 : -1);
        var var635: Bool = true;
        if (var620) {
            for (var639 in var607...var609 + 1) {
                if (!var62(var633, var639)) {
                    var635 = false;
                    break;
                }
                var var642: Int;
                var642 = var632 - var628;
                var632 = var642;
                if (var642 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        } else {
            for (var649 in var607...var609 + 1) {
                if (!var62(var649, var633)) {
                    var635 = false;
                    break;
                }
                var var652: Int;
                var652 = var632 - var628;
                var632 = var652;
                if (var652 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        }
        probeResult = var635;
        }
        }
        }
        var97 = probeResult;
        if (!var97) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), 0.4, null);
        }
        return;
    };
    }

    public override function inDetectArea(e: Entity): Bool {
        var distanceMax: Float = cast 15;
        var var4: Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap = (this._level == null ? null : this._level.map);
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        var var123: Bool;
        if (var4 != null) {
            var var69: Room;
            if (e._level == null) {
                var69 = null;
            } else {
                var var71: LevelMap = (e._level == null ? null : e._level.map);
                var69 = var71.getRoomAt(e.cx, e.cy);
            }
            if (var69 != null) {
                var var77: Int;
                if (this._level == null) {
                    var77 = -1;
                } else {
                    var var79: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var87: Int = (cx2 >= 0 && cx2 < var79.wid && cy2 >= 0 && cy2 < var79.hei ? var79.cellToRoom[cx2 + cy2 * var79.wid] : -1);
                    var77 = var87;
                }
                var var92: Int;
                if (e._level == null) {
                    var92 = -1;
                } else {
                    var var94: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var var106: Int = (eCx >= 0 && eCx < var94.wid && eCy >= 0 && eCy < var94.hei ? var94.cellToRoom[eCx + eCy * var94.wid] : -1);
                    var92 = var106;
                }
                var123 = var77 == var92 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
            } else {
                var123 = false;
            }
        } else {
            var123 = false;
        }
        {
        var var27: Bool;
        if (var123) {
            var var19: Float;
            if (e == null) {
                var19 = 99999.0;
            } else {
                var var124: Float;
                if (e == null) {
                    var124 = 99999.0;
                } else {
                    var var131: Float;
                    var131 = this.cx + this.xr - (e.cx + e.xr);
                    var var144: Float;
                    var144 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var124 = var131 * var131 + var144 * var144;
                }
                var19 = Math.sqrt(var124);
            }
            var27 = var19 <= distanceMax;
        } else {
            var27 = false;
        }
        var var28: Null<Int>;
        var var8: Entity;
        var var31: Bool;
        if (var27) {
            var28 = null;
            var8 = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var152: LevelMap = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var31 = var152.hasColl(eCx2, eCy2);
            } else {
                var31 = false;
            }
        if (var31) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var var193: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var206: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var215: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var228: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var28 != null) {
            var var229: Int = var193;
            var var230: Int = var206;
            var var231: Int = var215;
            var var35: Int = var228;
            var var233: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var var12: LevelMap;
            var var41: Bool;
            if (!(var193 >= 0 && var193 < var233.wid && var206 >= 0 && var206 < var233.hei) || var233.hasColl(var193, var206) && var233.collisions[var193 + var206 * var233.wid] & 4 == 0) {
                var12 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var41 = var193 >= 0 && var193 < var12.wid && var206 >= 0 && var206 < var12.hei && (var12.collisions[var193 + var206 * var12.wid] & 8 != 0 && (!(var12.hasColl(var193, var206 + 1)) || ({ var probeY: Int = var206 - 1; var193 >= 0 && var193 < var12.wid && probeY >= 0 && probeY < var12.hei && var12.collisions[var193 + probeY * var12.wid] & 512 != 0; })));
            } else {
                var41 = true;
            }
            var var44: Bool;
            if (!var41) {
                var var319: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var var321: Int;
                var321 = cast(var28, Int);
                var var324: Int;
                var324 = var193 + var206 * var319.wid;
                if (var324 >= var319.fastSpots.length) {
                    var44 = false;
                } else {
                    var var45: SpotFlags;
                    var45 = var319.fastSpots[var324];
                    if (var45 != null && (var321 > 31 ? var45.high : var45.low) & 1 << var321 != 0) { var44 = true; } else { var44 = false; }
                }
            } else {
                var44 = true;
            }
            var var445: Bool;
            if (var44) {
                var var335: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var var39: LevelMap;
                var var47: Bool;
                if (!(var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) || var335.hasColl(var215, var228) && var335.collisions[var215 + var228 * var335.wid] & 4 == 0) {
                    var39 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var47 = var215 >= 0 && var215 < var39.wid && var228 >= 0 && var228 < var39.hei && (var39.collisions[var215 + var228 * var39.wid] & 8 != 0 && (!(var39.hasColl(var215, var228 + 1)) || ({ var probeY: Int = var228 - 1; var215 >= 0 && var215 < var39.wid && probeY >= 0 && probeY < var39.hei && var39.collisions[var215 + probeY * var39.wid] & 512 != 0; })));
                } else {
                    var47 = true;
                }
                var var48: Bool;
                if (!var47) {
                    var var426: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var428: Int;
                    var428 = cast(var28, Int);
                    var var431: Int;
                    var431 = var215 + var228 * var426.wid;
                    if (var431 >= var426.fastSpots.length) {
                        var48 = false;
                    } else {
                        var var436: SpotFlags;
                        var436 = var426.fastSpots[var431];
                        if (var436 != null && (var428 > 31 ? var436.high : var436.low) & 1 << var428 != 0) { var48 = true; } else { var48 = false; }
                    }
                } else {
                    var48 = true;
                }
                var445 = !var48;
            } else {
                var445 = true;
            }
            if (var445) {
                return false;
            }
            var var448: Int = var228 - var206;
            var var449: Int = var215 - var193;
            var var451: Int = (var448 < 0 ? -var448 : var448);
            var var453: Int = (var449 < 0 ? -var449 : var449);
            var var454: Bool = var451 > var453;
            if (var454) {
                var229 = var206;
                var230 = var193;
                var231 = var228;
                var35 = var215;
            }
            if (var231 < var229) {
                var var455: Int;
                var455 = var229;
                var229 = var231;
                var231 = var455;
                var var456: Int;
                var456 = var230;
                var230 = var35;
                var35 = var456;
            }
            var var457: Int = var231 - var229;
            var var458: Int = var35 - var230;
            var var460T: Int = (var458 < 0 ? -var458 : var458);
            var var460: Int = Math.floor(var460T);
            var var464: Int = Math.floor(var457 / 2.0);
            var var52: Int = var230;
            var var53: Int = (var230 < var35 ? 1 : -1);
            var var465: Bool = true;
            if (var454) {
                for (var466 in var229...var231 + 1) {
                    var var468: LevelMap = (var8._level == null ? null : var8._level.map);
                    var var501: LevelMap;
                    var var61: Bool;
                    if (!(var52 >= 0 && var52 < var468.wid && var466 >= 0 && var466 < var468.hei) || var468.hasColl(var52, var466) && var468.collisions[var52 + var466 * var468.wid] & 4 == 0) {
                        var501 = (var8._level == null ? null : var8._level.map);
                        var61 = var52 >= 0 && var52 < var501.wid && var466 >= 0 && var466 < var501.hei && (var501.collisions[var52 + var466 * var501.wid] & 8 != 0 && (!(var501.hasColl(var52, var466 + 1)) || ({ var probeY: Int = var466 - 1; var52 >= 0 && var52 < var501.wid && probeY >= 0 && probeY < var501.hei && var501.collisions[var52 + probeY * var501.wid] & 512 != 0; })));
                    } else {
                            var61 = true;
                        }
                    var var63: Bool;
                    if (!var61) {
                        var var555: LevelMap = (var8._level == null ? null : var8._level.map);
                        var var557: Int;
                        var557 = cast(var28, Int);
                        var wid4: Int;
                        var var560: Int;
                        var560 = var52 + var466 * var555.wid;
                        if (var560 >= var555.fastSpots.length) {
                            var63 = false;
                        } else {
                            var var565: SpotFlags;
                            var565 = var555.fastSpots[var560];
                            if (var565 != null && (var557 > 31 ? var565.high : var565.low) & 1 << var557 != 0) { var63 = true; } else { var63 = false; }
                        }
                    } else {
                        var63 = true;
                    }
                    if (!var63) {
                        var465 = false;
                        break;
                    }
                    var var575: Int;
                    var575 = var464 - var460;
                    var464 = var575;
                    if (var575 < 0) {
                        var52 += var53;
                        var464 += var457;
                    }
                }
            } else {
                for (var582 in var229...var231 + 1) {
                    var var584: LevelMap = (var8._level == null ? null : var8._level.map);
                    var var620: LevelMap;
                    var var675: Bool;
                    if (!(var582 >= 0 && var582 < var584.wid && var52 >= 0 && var52 < var584.hei) || var584.hasColl(var582, var52) && var584.collisions[var582 + var52 * var584.wid] & 4 == 0) {
                        var620 = (var8._level == null ? null : var8._level.map);
                        var675 = var582 >= 0 && var582 < var620.wid && var52 >= 0 && var52 < var620.hei && (var620.collisions[var582 + var52 * var620.wid] & 8 != 0 && (!(var620.hasColl(var582, var52 + 1)) || ({ var probeY: Int = var52 - 1; var582 >= 0 && var582 < var620.wid && probeY >= 0 && probeY < var620.hei && var620.collisions[var582 + probeY * var620.wid] & 512 != 0; })));
                    } else {
                            var675 = true;
                        }
                    var var685: Bool;
                    if (!var675) {
                        var var677: LevelMap = (var8._level == null ? null : var8._level.map);
                        var var679: Int;
                        var679 = cast(var28, Int);
                        var wid7: Int;
                        var var682: Int;
                        var682 = var582 + var52 * var677.wid;
                        if (var682 >= var677.fastSpots.length) {
                            var685 = false;
                        } else {
                            var var688: SpotFlags;
                            var688 = var677.fastSpots[var682];
                            if (var688 != null && (var679 > 31 ? var688.high : var688.low) & 1 << var679 != 0) { var685 = true; } else { var685 = false; }
                        }
                    } else {
                        var685 = true;
                    }
                    if (!var685) {
                        var465 = false;
                        break;
                    }
                    var var698: Int;
                    var698 = var464 - var460;
                    var464 = var698;
                    if (var698 < 0) {
                        var52 += var53;
                        var464 += var457;
                    }
                }
            }
            return var465;
        }
        var var702: Int = var193;
        var var703: Int = var206;
        var var704: Int = var215;
        var var705: Int = var228;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var var710: Int;
        var var712: Int;
        if (!(isPositionEmptyWithoutOneWay2(var193, var206) && isPositionEmptyWithoutOneWay2(var215, var228))) {
            return false;
        } else {
            var var709: Int = var228 - var206;
            var710 = var215 - var193;
            var712 = (var709 < 0 ? -var709 : var709);
        }
        var var714: Int = (var710 < 0 ? -var710 : var710);
        var var715: Bool = var712 > var714;
        if (var715) {
            var702 = var206;
            var703 = var193;
            var704 = var228;
            var705 = var215;
        }
        if (var704 < var702) {
            var var716: Int = var702;
            var702 = var704;
            var704 = var716;
            var var717: Int = var703;
            var703 = var705;
            var705 = var717;
        }
        var var718: Int = var704 - var702;
        var var719: Int = var705 - var703;
        var var723T: Int = (var719 < 0 ? -var719 : var719);
        var var723: Int = Math.floor(var723T);
        var var727: Int = Math.floor(var718 / 2.0);
        var var728: Int = var703;
        var var729: Int = (var703 < var705 ? 1 : -1);
        var var730: Bool = true;
        if (var715) {
            for (var734 in var702...var704 + 1) {
                if (!isPositionEmptyWithoutOneWay2(var728, var734)) {
                    var730 = false;
                    break;
                }
                var var737: Int;
                var737 = var727 - var723;
                var727 = var737;
                if (var737 < 0) {
                    var728 += var729;
                    var727 += var718;
                }
            }
        } else {
            for (var744 in var702...var704 + 1) {
                if (!isPositionEmptyWithoutOneWay2(var744, var728)) {
                    var730 = false;
                    break;
                }
                var var747: Int;
                var747 = var727 - var723;
                var727 = var747;
                if (var747 < 0) {
                    var728 += var729;
                    var727 += var718;
                }
            }
        }
        return var730;
        }
        }
        return false;
    }

    public function getAnchorPosition(): { var x: Int; var y: Int; } {
        return { x: this.anchorAmmo.cx, y: this.anchorAmmo.cy };
    }

    public function isAnchorMode(): Bool {
        return this.anchorBullet == null && this.anchorAmmo == null;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var2: Float = (!this.isAnchorMode() ? this.runFactor : 1.0);
        return moveSpeedMul * var2;
    }

    public override function behaviourAi(): Void {
		if (this.cd.fastCheck.exists(73400320)) {
			return;
		}
		if (this.canRunToAnchorAmmo()) {
			this.move.goto(this.anchorAmmo.cx, this.cy);
			return;
		}
		var canJump: Bool;
		if (this._level != null) {
			if ((this._level == null ? null : this._level.map) != null) {
				if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
					if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
						canJump = true;
					} else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
						var map: LevelMap = (this._level == null ? null : this._level.map);
						canJump = this.cx >= 0 && this.cx < map.wid && this.cy >= 0 && this.cy < map.hei && map.collisions[this.cx + this.cy * map.wid] & 512 != 0;
					} else {
						canJump = false;
					}
				} else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
					var map: LevelMap = (this._level == null ? null : this._level.map);
					canJump = this.cx >= 0 && this.cx < map.wid && this.cy >= 0 && this.cy < map.hei && map.collisions[this.cx + this.cy * map.wid] & 512 != 0;
				} else {
					canJump = false;
				}
			} else {
				canJump = false;
			}
		} else {
			canJump = false;
		}
		if (canJump && this.anchorAmmo != null && this.anchorBullet == null && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
			super.setAttackTarget(this.anchorAmmo);
			this.teleJump.prepare(null);
			return;
		}
		super.behaviourAi();
	}

    public function canRunToAnchorAmmo(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var28: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var30: Int;
                var30 = this.cy + 1;
                var var53: LevelMap;
                var var55: Int;
                var var56: Int;
                if ((cx2 >= 0 && cx2 < var28.wid && var30 >= 0 && var30 < var28.hei ? var28.collisions[cx2 + var30 * var28.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18 && this.anchorAmmo != null && this.anchorAmmo.get_pf() != null && this.anchorAmmo.get_pf() == super.get_pf() && this.anchorBullet == null) {
            return !super.moveBlocked();
        }
        return false;
    }

    public override function onDie(): Void {
        if (this.anchorAmmo != null) {
            this.anchorAmmo.destroy();
            this.anchorAmmo = null;
        }
        if (this.anchorBullet != null) {
            this.anchorBullet.destroy();
            this.anchorBullet = null;
        }
        super.onDie();
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.chain.setVisible(!this.isOutOfGame && this.visible);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.chain != null) {
            this.chain.update();
            var endX: Float = this.chain.getEndX();
            var endY: Float = this.chain.getEndY();
            var startX: Float = this.chain.getStartX();
            var startY: Float = this.chain.getStartY();
            var chainLength: Float = Math.sqrt((endX - startX) * (endX - startX) + (endY - startY) * (endY - startY));
            if (this.chain.mode == tool.ChainMode.InverseKinematic) {
                if (this.anchorBullet != null && this.tenseChainLength < chainLength) {
                    this.chain.setMode(tool.ChainMode.ForwardKinematic);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(1891631104, 5.0 * this.cd.baseFps, false);
                }
            } else {
                if (chainLength < this.tenseChainLength * 0.8) {
                    this.chain.setMode(tool.ChainMode.InverseKinematic);
                    if (this.spr != null) {
                        var spr2: HSprite;
                        spr2 = this.spr;
                        spr2.rotation = 0.0;
                    }
                } else {
                    if (!this.cd.fastCheck.exists(1891631104)) {
                        this.chain.setMode(tool.ChainMode.InverseKinematic);
                        if (this.spr != null) {
                            var spr3: HSprite;
                            spr3 = this.spr;
                            spr3.rotation = 0.0;
                        }
                        if (this.anchorAmmo != null) {
                            this.anchorAmmo.destroy();
                            this.anchorAmmo = null;
                        }
                        if (this.anchorBullet != null) {
                            this.anchorBullet.destroy();
                            this.anchorBullet = null;
                        }
                    }
                }
            }
        }
        if (this.canRunToAnchorAmmo()) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            var var88: Float;
            if (anchorAmmo2 == null) {
                var88 = 99999.0;
            } else {
                var var90: Float;
                if (anchorAmmo2 == null) {
                    var90 = 99999.0;
                } else {
                    var var100: Float;
                    var100 = this.cx + this.xr - (anchorAmmo2.cx + anchorAmmo2.xr);
                    var var115: Float;
                    var115 = this.cy + this.yr - 0.020833333333333332 * this.hei - (anchorAmmo2.cy + anchorAmmo2.yr - 0.020833333333333332 * anchorAmmo2.hei);
                    var90 = var100 * var100 + var115 * var115;
                }
                var88 = Math.sqrt(var90);
            }
            if (var88 <= 1.0) {
                this.anchorAmmo.destroy();
                this.anchorAmmo = null;
            }
        }
    }

    public override function onLeaveMap(): Void {
        super.kill();
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (var2.hasColl(cx2, cy2)) {
            if (!this.cd.fastCheck.exists(333447168)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(333447168, 99999.0 * this.cd.baseFps, false);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(335544320, this.cd.baseFps, false);
            }
            if (!this.cd.fastCheck.exists(335544320)) {
                super.kill();
            }
        } else {
            if (this.cd.fastCheck.exists(333447168)) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._unsetK(333447168);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AnchorGuy.__eclids;
    }

    @:generated public static function __anon_27311(inf: __ClosureCtx_12165): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).power, null);
        var propsSpeed: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.speed, Float);
        var anchorTargetCX2: Int = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCX;
        var anchorTargetCY2: Int = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCY;
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get2: Rows.MobRow = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get2;
        }
        var glowInnerColor2: Int = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.glowInnerColor, Int);
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get3: Rows.MobRow = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get3;
        }
        var anchor: en.bu.Anchor = new en.bu.Anchor((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }), a, propsSpeed, anchorTargetCX2, anchorTargetCY2, glowInnerColor2, cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.glowOuterColor, Int), (switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).sfxHit);
        anchor.init();
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet = anchor;
        var anchorBullet2: en.bu.Anchor = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet;
        var var65: Null<Float> = 2.0;
        if (var65 == null) {
            var65 = 1.0;
        }
        anchorBullet2.removeAllLights(true);
        anchorBullet2.createLight(16758801, 1.2 * cast(var65, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.maxDist = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.distance, Float) * 24.0;
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get4: Rows.MobRow = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get4;
        }
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.trailColor1 = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.flesh1, Int);
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get5: Rows.MobRow = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get5;
        }
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.trailColor2 = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.flesh2, Int);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.onBulletHit = function(this_: Entity, e: tool.atk.AttackData) {
        var var6: Int;
        var anchor: Float;
        if (e != null && e.isSuccess()) {
            if (this_ == null) {
                var6 = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).dir;
            } else {
                anchor = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).xr;
                var6 = ((this_.cx + this_.xr) * 24.0 < anchor * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.bump, Float);
            this_.bump(var6 * propsBump, 0.1, null);
            var propsDuration: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration, Float);
            this_.setAffectS(8, propsDuration);
        }
    };
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.onTouchGroundCallback = function() {
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).chain != null) {
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).chain.setMode(tool.ChainMode.InverseKinematic);
        }
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).spr != null) {
            var spr2: HSprite = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).spr;
            spr2.rotation = 0.0;
        }
    };
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCX = 0;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCY = 0;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).hasAnchorTarget = false;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).setAffectS(64, 99999.0);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).setAffectS(8, cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration2, Float));
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).lockAiS(cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration2, Float));
    }

}
