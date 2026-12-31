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
            var anchorBullet: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet.cx + anchorBullet.xr) * 24.0;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo.cx + anchorAmmo.xr) * 24.0;
        }
        return super.get_headX();
    }

    public function get_anchorPointY(): Float {
        if (this.anchorBullet != null) {
            var anchorBullet: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet.cy + anchorBullet.yr) * 24.0 - anchorBullet.hei * 0.5;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo.cy + anchorAmmo.yr) * 24.0 - anchorAmmo.hei * 0.5;
        }
        return super.get_headY() + 10.0;
    }

    public override function init(): Void {
        super.init();
        this.oneWayToDestroyCandidates = ([] : Array<en.inter.BreakableOneWay>);
        this.chain = new tool.Chain(null, null, (null : Null<h3d.mat.Texture>));
        this.chain.canCollide = true;
        var chain: tool.Chain = this.chain;
        var level2: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chain.init(level2, this._infos.props.chainSegmentCount, this, null);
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
        var value = ["land"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public function isStun(): Bool {
        if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15 || this.cd.fastCheck.exists(555745280)) {
            return true;
        }
        var flag: Bool = false;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var n: Int = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    cx = this.cx;
                    cy = this.cy;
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
    }

    public function isFalling(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return true;
        }
        var frames: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
        } else {
            return false;
        }
        return frames / this.cd.baseFps >= 0.1;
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
                var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
                if (this._infos == null) {
                    var get3: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                var anchor: en.bu.Anchor = new en.bu.Anchor(this, a, propsSpeed, anchorTargetCX2, anchorTargetCY2, glowInnerColor, cast(this._infos.glowOuterColor, Int), inf.sfxHit);
                anchor.init();
                this.anchorBullet = anchor;
                var anchorBullet: en.bu.Anchor = this.anchorBullet;
                var value: Null<Float> = 2.0;
                if (value == null) {
                    value = 1.0;
                }
                anchorBullet.removeAllLights(true);
                anchorBullet.createLight(16758801, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
                    var spr: HSprite = this.spr;
                    spr.rotation = 0.0;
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
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 20797) : Array<en.mob.AnchorGuy>)) {
            result.push(item);
        }
        return result;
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
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
        for (entity in this._level.listCurrentQuadElements) {
            if (atk.getTouchingAreaFor(entity) != null && Std.is(entity, en.inter.BreakableOneWay)) {
                this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        var fn: (Void -> Array<en.inter.BreakableOneWay>) = () -> {
        this._level.fx.playEnmAnim(inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), false);
        this._level.viewport.shakeS(0.0, 0.4, 0.4);
        this.setAffectS(63, cast(inf1.props.delay, Float));
        for (e in this.oneWayToDestroyCandidates) {
            e.kill();
        }
        var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates.splice(0, oneWayToDestroyCandidates.length);
        return oneWayToDestroyCandidates;
    };
        var fn2: (Void -> Void) = fn;
        atk.dynOnChargeComplete = fn2;
        atk.dynOnTouchEntity = (inf) -> {
        var flag: Bool;
        var levelMap: LevelMap;
        var probeResult2: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var flag2: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var flag3: Bool;
        var n3: Int;
        var flag4: Bool;
        var levelMap8: LevelMap;
        var flag5: Bool;
        var levelMap10: LevelMap;
        var levelMap11: LevelMap;
        var flag7: Bool;
        var n4: Int;
        var levelMap12: LevelMap;
        var flag8: Bool;
        var levelMap13: LevelMap;
        var levelMap14: LevelMap;
        var flag9: Bool;
        var n6: Int;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var this2: Entity = this;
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
        var n7: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n8: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n9: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
        var n10: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
        if (sightSpot != null) {
            var n11: Int = n7;
            var n12: Int = n8;
            var n13: Int = n9;
            var n2: Int = n10;
            var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
            var levelMap16: LevelMap;
            var flag6: Bool;
            if (!(n7 >= 0 && n7 < levelMap15.wid && n8 >= 0 && n8 < levelMap15.hei) || levelMap15.hasColl(n7, n8) && levelMap15.collisions[n7 + n8 * levelMap15.wid] & 4 == 0) {
                if (sightOneWay) {
                    levelMap16 = (this2._level == null ? null : this2._level.map);
                    flag6 = n7 >= 0 && n7 < levelMap16.wid && n8 >= 0 && n8 < levelMap16.hei && (levelMap16.collisions[n7 + n8 * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(n7, n8 + 1)) || ({ var rtIndex = n8 - 1; n7 >= 0 && n7 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n7 + (rtIndex) * levelMap16.wid] & 512 != 0; })));
                } else {
                    flag6 = false;
                }
            } else {
                flag6 = true;
            }
            var flag11: Bool;
            if (!flag6) {
                var levelMap17: LevelMap = (this2._level == null ? null : this2._level.map);
                var sightSpot2: Int;
                sightSpot2 = cast(sightSpot, Int);
                var levelMap4: Int;
                levelMap4 = n7 + n8 * levelMap17.wid;
                if (levelMap4 >= levelMap17.fastSpots.length) {
                    flag11 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap17.fastSpots[levelMap4];
                    if (fastSpot != null && (sightSpot2 > 31 ? fastSpot.high : fastSpot.low) & 1 << sightSpot2 != 0) { flag11 = true; } else { flag11 = false; }
                }
            } else {
                flag11 = true;
            }
            var n3: Bool;
            if (flag11) {
                var levelMap18: LevelMap = (this2._level == null ? null : this2._level.map);
                var levelMap9: LevelMap;
                var flag12: Bool;
                if (!(n9 >= 0 && n9 < levelMap18.wid && n10 >= 0 && n10 < levelMap18.hei) || levelMap18.hasColl(n9, n10) && levelMap18.collisions[n9 + n10 * levelMap18.wid] & 4 == 0) {
                    if (sightOneWay) {
                        levelMap9 = (this2._level == null ? null : this2._level.map);
                        flag12 = n9 >= 0 && n9 < levelMap9.wid && n10 >= 0 && n10 < levelMap9.hei && (levelMap9.collisions[n9 + n10 * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(n9, n10 + 1)) || ({ var rtIndex = n10 - 1; n9 >= 0 && n9 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n9 + (rtIndex) * levelMap9.wid] & 512 != 0; })));
                    } else {
                        flag12 = false;
                    }
                } else {
                    flag12 = true;
                }
                var flag3: Bool;
                if (!flag12) {
                    var levelMap19: LevelMap = (this2._level == null ? null : this2._level.map);
                    var sightSpot3: Int;
                    sightSpot3 = cast(sightSpot, Int);
                    var levelMap7: Int;
                    levelMap7 = n9 + n10 * levelMap19.wid;
                    if (levelMap7 >= levelMap19.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap19.fastSpots[levelMap7];
                        if (fastSpot2 != null && (sightSpot3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << sightSpot3 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                } else {
                    flag3 = true;
                }
                n3 = !flag3;
            } else {
                n3 = true;
            }
            if (n3) {
                probeResult = false;
            } else {
            var n14: Int = n10 - n8;
            var n15: Int = n9 - n7;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag13: Bool = n16 > n17;
            if (flag13) {
                n11 = n8;
                n12 = n7;
                n13 = n10;
                n2 = n9;
            }
            if (n13 < n11) {
                var n18: Int;
                n18 = n11;
                n11 = n13;
                n13 = n18;
                var n19: Int;
                n19 = n12;
                n12 = n2;
                n2 = n19;
            }
            var n20: Int = n13 - n11;
            var n21: Int = n2 - n12;
            var n22: Int = Math.floor(((n21 < 0 ? -n21 : n21) : Int));
            var n23: Int = Math.floor(n20 / 2.0);
            var n24: Int = n12;
            var n5: Int = (n12 < n2 ? 1 : -1);
            var flag14: Bool = true;
            if (flag13) {
                for (i in n11...n13 + 1) {
                    var levelMap20: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap21: LevelMap;
                    var flag10: Bool;
                    if (!(n24 >= 0 && n24 < levelMap20.wid && i >= 0 && i < levelMap20.hei) || (n24 >= 0 && n24 < levelMap20.wid && i >= 0 && i < levelMap20.hei ? levelMap20.collisions[n24 + i * levelMap20.wid] & 1 != 0 : true) && levelMap20.collisions[n24 + i * levelMap20.wid] & 4 == 0) {
                        if (sightOneWay) {
                            levelMap21 = (this2._level == null ? null : this2._level.map);
                            flag10 = n24 >= 0 && n24 < levelMap21.wid && i >= 0 && i < levelMap21.hei && (levelMap21.collisions[n24 + i * levelMap21.wid] & 8 != 0 && (!(levelMap21.hasColl(n24, i + 1)) || ({ var rtIndex = i - 1; n24 >= 0 && n24 < levelMap21.wid && rtIndex >= 0 && rtIndex < levelMap21.hei && levelMap21.collisions[n24 + (rtIndex) * levelMap21.wid] & 512 != 0; })));
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag7: Bool;
                    if (!flag10) {
                        var levelMap22: LevelMap = (this2._level == null ? null : this2._level.map);
                        var sightSpot4: Int;
                        sightSpot4 = cast(sightSpot, Int);
                        var wid4: Int;
                        var levelMap11: Int;
                        levelMap11 = n24 + i * levelMap22.wid;
                        if (levelMap11 >= levelMap22.fastSpots.length) {
                            flag7 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap22.fastSpots[levelMap11];
                            if (fastSpot3 != null && (sightSpot4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << sightSpot4 != 0) { flag7 = true; } else { flag7 = false; }
                        }
                    } else {
                        flag7 = true;
                    }
                    if (!flag7) {
                        flag14 = false;
                        break;
                    }
                    var n25: Int;
                    n25 = n23 - n22;
                    n23 = n25;
                    if (n25 < 0) {
                        n24 += n5;
                        n23 += n20;
                    }
                }
            } else {
                for (i2 in n11...n13 + 1) {
                    var levelMap23: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap24: LevelMap;
                    var flag15: Bool;
                    if (!(i2 >= 0 && i2 < levelMap23.wid && n24 >= 0 && n24 < levelMap23.hei) || (i2 >= 0 && i2 < levelMap23.wid && n24 >= 0 && n24 < levelMap23.hei ? levelMap23.collisions[i2 + n24 * levelMap23.wid] & 1 != 0 : true) && levelMap23.collisions[i2 + n24 * levelMap23.wid] & 4 == 0) {
                        if (sightOneWay) {
                            levelMap24 = (this2._level == null ? null : this2._level.map);
                            flag15 = i2 >= 0 && i2 < levelMap24.wid && n24 >= 0 && n24 < levelMap24.hei && (levelMap24.collisions[i2 + n24 * levelMap24.wid] & 8 != 0 && (!(levelMap24.hasColl(i2, n24 + 1)) || ({ var rtIndex = n24 - 1; i2 >= 0 && i2 < levelMap24.wid && rtIndex >= 0 && rtIndex < levelMap24.hei && levelMap24.collisions[i2 + (rtIndex) * levelMap24.wid] & 512 != 0; })));
                        } else {
                            flag15 = false;
                        }
                    } else {
                        flag15 = true;
                    }
                    var flag16: Bool;
                    if (!flag15) {
                        var levelMap25: LevelMap = (this2._level == null ? null : this2._level.map);
                        var sightSpot5: Int;
                        sightSpot5 = cast(sightSpot, Int);
                        var wid7: Int;
                        var levelMap14: Int;
                        levelMap14 = i2 + n24 * levelMap25.wid;
                        if (levelMap14 >= levelMap25.fastSpots.length) {
                            flag16 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap25.fastSpots[levelMap14];
                            if (fastSpot4 != null && (sightSpot5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << sightSpot5 != 0) { flag16 = true; } else { flag16 = false; }
                        }
                    } else {
                        flag16 = true;
                    }
                    if (!flag16) {
                        flag14 = false;
                        break;
                    }
                    var n26: Int;
                    n26 = n23 - n22;
                    n23 = n26;
                    if (n26 < 0) {
                        n24 += n5;
                        n23 += n20;
                    }
                }
            }
            probeResult = flag14;
            }
        } else {
        var n27: Int = n7;
        var n28: Int = n8;
        var n29: Int = n9;
        var n30: Int = n10;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (sightOneWay ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var n31: Int;
        var n32: Int;
        if (!(isPositionEmptyWithoutOneWay(n7, n8) && isPositionEmptyWithoutOneWay(n9, n10))) {
            probeResult = false;
        } else {
        var n33: Int = n10 - n8;
        n31 = n9 - n7;
        n32 = (n33 < 0 ? -n33 : n33);
        var n34: Int = (n31 < 0 ? -n31 : n31);
        var flag17: Bool = n32 > n34;
        if (flag17) {
            n27 = n8;
            n28 = n7;
            n29 = n10;
            n30 = n9;
        }
        if (n29 < n27) {
            var n35: Int = n27;
            n27 = n29;
            n29 = n35;
            var n36: Int = n28;
            n28 = n30;
            n30 = n36;
        }
        var n37: Int = n29 - n27;
        var n38: Int = n30 - n28;
        var n39: Int = Math.floor(((n38 < 0 ? -n38 : n38) : Int));
        var n40: Int = Math.floor(n37 / 2.0);
        var n41: Int = n28;
        var n42: Int = (n28 < n30 ? 1 : -1);
        var flag18: Bool = true;
        if (flag17) {
            for (i3 in n27...n29 + 1) {
                if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                    flag18 = false;
                    break;
                }
                var n43: Int;
                n43 = n40 - n39;
                n40 = n43;
                if (n43 < 0) {
                    n41 += n42;
                    n40 += n37;
                }
            }
        } else {
            for (i4 in n27...n29 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                    flag18 = false;
                    break;
                }
                var n44: Int;
                n44 = n40 - n39;
                n40 = n44;
                if (n44 < 0) {
                    n41 += n42;
                    n40 += n37;
                }
            }
        }
        probeResult = flag18;
        }
        }
        }
        probeResult2 = probeResult;
        if (!probeResult2) {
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
                var levelMap3: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap3.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei ? levelMap4.cellToRoom[cx2 + cy2 * levelMap4.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap5: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap5.wid && eCy >= 0 && eCy < levelMap5.hei ? levelMap5.cellToRoom[eCx + eCy * levelMap5.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        {
        var flag2: Bool;
        if (flag) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag2 = value <= distanceMax;
        } else {
            flag2 = false;
        }
        var n3: Null<Int>;
        var this2: Entity;
        var hasColl: Bool;
        if (flag2) {
            n3 = null;
            this2 = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap6.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n6: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n7: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n3 != null) {
            var n8: Int = n4;
            var n9: Int = n5;
            var n10: Int = n6;
            var n11: Int = n7;
            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap2: LevelMap;
            var flag3: Bool;
            if (!(n4 >= 0 && n4 < levelMap7.wid && n5 >= 0 && n5 < levelMap7.hei) || levelMap7.hasColl(n4, n5) && levelMap7.collisions[n4 + n5 * levelMap7.wid] & 4 == 0) {
                levelMap2 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                flag3 = n4 >= 0 && n4 < levelMap2.wid && n5 >= 0 && n5 < levelMap2.hei && (levelMap2.collisions[n4 + n5 * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(n4, n5 + 1)) || ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[n4 + probeY * levelMap2.wid] & 512 != 0; })));
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap8: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var n12: Int;
                n12 = cast(n3, Int);
                var n13: Int;
                n13 = n4 + n5 * levelMap8.wid;
                if (n13 >= levelMap8.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap8.fastSpots[n13];
                    if (fastSpot != null && (n12 > 31 ? fastSpot.high : fastSpot.low) & 1 << n12 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap9: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var levelMap10: LevelMap;
                var flag6: Bool;
                if (!(n6 >= 0 && n6 < levelMap9.wid && n7 >= 0 && n7 < levelMap9.hei) || levelMap9.hasColl(n6, n7) && levelMap9.collisions[n6 + n7 * levelMap9.wid] & 4 == 0) {
                    levelMap10 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    flag6 = n6 >= 0 && n6 < levelMap10.wid && n7 >= 0 && n7 < levelMap10.hei && (levelMap10.collisions[n6 + n7 * levelMap10.wid] & 8 != 0 && (!(levelMap10.hasColl(n6, n7 + 1)) || ({ var probeY: Int = n7 - 1; n6 >= 0 && n6 < levelMap10.wid && probeY >= 0 && probeY < levelMap10.hei && levelMap10.collisions[n6 + probeY * levelMap10.wid] & 512 != 0; })));
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap11: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var n14: Int;
                    n14 = cast(n3, Int);
                    var n15: Int;
                    n15 = n6 + n7 * levelMap11.wid;
                    if (n15 >= levelMap11.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap11.fastSpots[n15];
                        if (fastSpot2 != null && (n14 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n14 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var n16: Int = n7 - n5;
            var n17: Int = n6 - n4;
            var n18: Int = (n16 < 0 ? -n16 : n16);
            var n19: Int = (n17 < 0 ? -n17 : n17);
            var flag8: Bool = n18 > n19;
            if (flag8) {
                n8 = n5;
                n9 = n4;
                n10 = n7;
                n11 = n6;
            }
            if (n10 < n8) {
                var n20: Int;
                n20 = n8;
                n8 = n10;
                n10 = n20;
                var n21: Int;
                n21 = n9;
                n9 = n11;
                n11 = n21;
            }
            var n22: Int = n10 - n8;
            var n23: Int = n11 - n9;
            var n24: Int = (n23 < 0 ? -n23 : n23);
            var n25: Int = Math.floor(n24);
            var n26: Int = Math.floor(n22 / 2.0);
            var n27: Int = n9;
            var n28: Int = (n9 < n11 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                for (i in n8...n10 + 1) {
                    var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap13: LevelMap;
                    var flag9: Bool;
                    if (!(n27 >= 0 && n27 < levelMap12.wid && i >= 0 && i < levelMap12.hei) || levelMap12.hasColl(n27, i) && levelMap12.collisions[n27 + i * levelMap12.wid] & 4 == 0) {
                        levelMap13 = (this2._level == null ? null : this2._level.map);
                        flag9 = n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei && (levelMap13.collisions[n27 + i * levelMap13.wid] & 8 != 0 && (!(levelMap13.hasColl(n27, i + 1)) || ({ var probeY: Int = i - 1; n27 >= 0 && n27 < levelMap13.wid && probeY >= 0 && probeY < levelMap13.hei && levelMap13.collisions[n27 + probeY * levelMap13.wid] & 512 != 0; })));
                    } else {
                            flag9 = true;
                        }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap14: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n29: Int;
                        n29 = cast(n3, Int);
                        var wid4: Int;
                        var n30: Int;
                        n30 = n27 + i * levelMap14.wid;
                        if (n30 >= levelMap14.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap14.fastSpots[n30];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var n31: Int;
                    n31 = n26 - n25;
                    n26 = n31;
                    if (n31 < 0) {
                        n27 += n28;
                        n26 += n22;
                    }
                }
            } else {
                for (i2 in n8...n10 + 1) {
                    var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap16: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap15.wid && n27 >= 0 && n27 < levelMap15.hei) || levelMap15.hasColl(i2, n27) && levelMap15.collisions[i2 + n27 * levelMap15.wid] & 4 == 0) {
                        levelMap16 = (this2._level == null ? null : this2._level.map);
                        flag11 = i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei && (levelMap16.collisions[i2 + n27 * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(i2, n27 + 1)) || ({ var probeY: Int = n27 - 1; i2 >= 0 && i2 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[i2 + probeY * levelMap16.wid] & 512 != 0; })));
                    } else {
                            flag11 = true;
                        }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap17: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n32: Int;
                        n32 = cast(n3, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n27 * levelMap17.wid;
                        if (n33 >= levelMap17.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap17.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n26 - n25;
                    n26 = n34;
                    if (n34 < 0) {
                        n27 += n28;
                        n26 += n22;
                    }
                }
            }
            return result;
        }
        var n35: Int = n4;
        var n36: Int = n5;
        var n37: Int = n6;
        var n38: Int = n7;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n4, n5) && isPositionEmptyWithoutOneWay(n6, n7))) {
            return false;
        } else {
            var n41: Int = n7 - n5;
            n39 = n6 - n4;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag13: Bool = n40 > n42;
        if (flag13) {
            n35 = n5;
            n36 = n4;
            n37 = n7;
            n38 = n6;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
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
        var runFactor: Float = (!this.isAnchorMode() ? this.runFactor : 1.0);
        return moveSpeedMul * runFactor;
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && this.anchorAmmo != null && this.anchorAmmo.get_pf() != null && this.anchorAmmo.get_pf() == super.get_pf() && this.anchorBullet == null) {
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
            var anchorAmmo: en.bu.AnchorAmmo = this.anchorAmmo;
            var value: Float;
            if (anchorAmmo == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (anchorAmmo == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (anchorAmmo.cx + anchorAmmo.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (anchorAmmo.cy + anchorAmmo.yr - 0.020833333333333332 * anchorAmmo.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value <= 1.0) {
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (levelMap.hasColl(cx2, cy2)) {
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
}
