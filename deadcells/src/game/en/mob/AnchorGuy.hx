// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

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
        var lib: SpriteLib = Assets.lib.get("atlas/AnchorBoy.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.AnchorBoy0_n));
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
        if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15 || this.cd.has("crouching")) {
            return true;
        }
        var flag: Bool = false;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if (levelMap2.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            return this.cd.has("land");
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
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (this.cd.has("teleJumping")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("teleJumping"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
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
        a.dynOnCharging = (r) -> {
        var propsDelay: Float = cast(inf.props.delay, Float);
        if (propsDelay < r && !this.hasAnchorTarget) {
            this.anchorTargetCX = this.aTarget.cx;
            this.anchorTargetCY = this.aTarget.cy;
            this.hasAnchorTarget = true;
        }
        this._level.fx.chargeCaster(this, r, 16711680);
        return;
    };
        a.dynOnChargeComplete = function(): Void {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                var propsSpeed: Float = cast(inf.props.speed, Float);
                var anchorTargetCX2: Int = this.anchorTargetCX;
                var anchorTargetCY2: Int = this.anchorTargetCY;
                if (this._infos == null) {
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
                if (this._infos == null) {
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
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
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                this.anchorBullet.trailColor1 = cast(this._infos.flesh1, Int);
                if (this._infos == null) {
                    var mobData: Rows.MobRow = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                this.anchorBullet.trailColor2 = cast(this._infos.flesh2, Int);
                this.anchorBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
                this.anchorBullet.onBulletHit = function(r: Entity, e: tool.atk.AttackData) {
                if (e != null && e.isSuccess()) {
                    r.bump((r == null ? this.dir : ((this.cx + this.xr) * 24.0 > (r.cx + r.xr) * 24.0 ? -1 : 1)) * cast(inf.props.bump, Float), 0.1, null);
                    var propsDuration: Float = cast(inf.props.duration, Float);
                    r.setAffectS(8, propsDuration);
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
        for (item in (cast this._level.entitiesByClass.get(20797) : Array<en.mob.AnchorGuy>)) {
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
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("slash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontRect(inf2.radius, cast(inf2.props.height, Float), null, null, null);
        atk.canUse = this.isAnchorMode;
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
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
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        var fn: (Void -> Array<en.inter.BreakableOneWay>) = () -> {
        this._level.fx.playEnmAnim(inf2.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), false);
        this._level.viewport.shakeS(0.0, 0.4, 0.4);
        this.setAffectS(63, cast(inf2.props.delay, Float));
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
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var infCx: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
        var infCenterCy: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
        if (sightSpot != null) {
            var n11: Int = cx;
            var n12: Int = centerCy;
            var n13: Int = infCx;
            var n2: Int = infCenterCy;
            var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
            var levelMap16: LevelMap;
            var flag6: Bool;
            if (!(cx >= 0 && cx < levelMap15.wid && centerCy >= 0 && centerCy < levelMap15.hei) || levelMap15.hasColl(cx, centerCy) && levelMap15.collisions[cx + centerCy * levelMap15.wid] & 4 == 0) {
                if (sightOneWay) {
                    levelMap16 = (this2._level == null ? null : this2._level.map);
                    flag6 = cx >= 0 && cx < levelMap16.wid && centerCy >= 0 && centerCy < levelMap16.hei && (levelMap16.collisions[cx + centerCy * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(cx, centerCy + 1)) || ({ var rtIndex = centerCy - 1; cx >= 0 && cx < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[cx + (rtIndex) * levelMap16.wid] & 512 != 0; })));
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
                levelMap4 = cx + centerCy * levelMap17.wid;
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
                if (!(infCx >= 0 && infCx < levelMap18.wid && infCenterCy >= 0 && infCenterCy < levelMap18.hei) || levelMap18.hasColl(infCx, infCenterCy) && levelMap18.collisions[infCx + infCenterCy * levelMap18.wid] & 4 == 0) {
                    if (sightOneWay) {
                        levelMap9 = (this2._level == null ? null : this2._level.map);
                        flag12 = infCx >= 0 && infCx < levelMap9.wid && infCenterCy >= 0 && infCenterCy < levelMap9.hei && (levelMap9.collisions[infCx + infCenterCy * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(infCx, infCenterCy + 1)) || ({ var rtIndex = infCenterCy - 1; infCx >= 0 && infCx < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[infCx + (rtIndex) * levelMap9.wid] & 512 != 0; })));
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
                    levelMap7 = infCx + infCenterCy * levelMap19.wid;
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
            var diff: Int = infCenterCy - centerCy;
            var diff2: Int = infCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag13: Bool = absDiff > absDiff2;
            if (flag13) {
                n11 = centerCy;
                n12 = cx;
                n13 = infCenterCy;
                n2 = infCx;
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
            var diff3: Int = n13 - n11;
            var diff4: Int = n2 - n12;
            var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
            var n23: Int = Math.floor(diff3 / 2.0);
            var n24: Int = n12;
            var n5: Int = (n12 < n2 ? 1 : -1);
            var probeResult2: Bool = true;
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
                        probeResult2 = false;
                        break;
                    }
                    var diff: Int;
                    diff = n23 - absDiff3;
                    n23 = diff;
                    if (diff < 0) {
                        n24 += n5;
                        n23 += diff3;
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
                        probeResult2 = false;
                        break;
                    }
                    var diff: Int;
                    diff = n23 - absDiff3;
                    n23 = diff;
                    if (diff < 0) {
                        n24 += n5;
                        n23 += diff3;
                    }
                }
            }
            probeResult = probeResult2;
            }
        } else {
        var n27: Int = cx;
        var n28: Int = centerCy;
        var n29: Int = infCx;
        var n30: Int = infCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (sightOneWay ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var diff: Int;
        var absDiff2: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(infCx, infCenterCy))) {
            probeResult = false;
        } else {
        var diff2: Int = infCenterCy - centerCy;
        diff = infCx - cx;
        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag17: Bool = absDiff2 > absDiff;
        if (flag17) {
            n27 = centerCy;
            n28 = cx;
            n29 = infCenterCy;
            n30 = infCx;
        }
        if (n29 < n27) {
            var n35: Int = n27;
            n27 = n29;
            n29 = n35;
            var n36: Int = n28;
            n28 = n30;
            n30 = n36;
        }
        var diff: Int = n29 - n27;
        var diff3: Int = n30 - n28;
        var absDiff2: Int = Math.floor(((diff3 < 0 ? -diff3 : diff3) : Int));
        var n40: Int = Math.floor(diff / 2.0);
        var n41: Int = n28;
        var n42: Int = (n28 < n30 ? 1 : -1);
        var probeResult2: Bool = true;
        if (flag17) {
            for (i3 in n27...n29 + 1) {
                if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                    probeResult2 = false;
                    break;
                }
                var diff2: Int;
                diff2 = n40 - absDiff2;
                n40 = diff2;
                if (diff2 < 0) {
                    n41 += n42;
                    n40 += diff;
                }
            }
        } else {
            for (i4 in n27...n29 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                    probeResult2 = false;
                    break;
                }
                var diff2: Int;
                diff2 = n40 - absDiff2;
                n40 = diff2;
                if (diff2 < 0) {
                    n41 += n42;
                    n40 += diff;
                }
            }
        }
        probeResult = probeResult2;
        }
        }
        }
        probeResult2 = probeResult;
        if (!probeResult2) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf2.props.bump, Float), 0.4, null);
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
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei ? levelMap4.cellToRoom[cx2 + cy2 * levelMap4.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (e._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap5: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap5.wid && eCy >= 0 && eCy < levelMap5.hei ? levelMap5.cellToRoom[eCx + eCy * levelMap5.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected(e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        {
        var flag2: Bool;
        if (flag) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag2 = dist <= distanceMax;
        } else {
            flag2 = false;
        }
        var n3: Null<Int>;
        var entity: Entity;
        var hasColl: Bool;
        if (flag2) {
            n3 = null;
            entity = this;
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
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n3 != null) {
            var n8: Int = cx;
            var n9: Int = centerCy;
            var n10: Int = eCx;
            var n11: Int = eCenterCy;
            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap2: LevelMap;
            var flag3: Bool;
            if (!(cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) || levelMap7.hasColl(cx, centerCy) && levelMap7.collisions[cx + centerCy * levelMap7.wid] & 4 == 0) {
                levelMap2 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                flag3 = cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei && (levelMap2.collisions[cx + centerCy * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(cx, centerCy + 1)) || ({ var probeY: Int = centerCy - 1; cx >= 0 && cx < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[cx + probeY * levelMap2.wid] & 512 != 0; })));
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap8: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var n12: Int;
                n12 = cast(n3, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap8.wid;
                if (cellIdx >= levelMap8.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap8.fastSpots[cellIdx];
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
                if (!(eCx >= 0 && eCx < levelMap9.wid && eCenterCy >= 0 && eCenterCy < levelMap9.hei) || levelMap9.hasColl(eCx, eCenterCy) && levelMap9.collisions[eCx + eCenterCy * levelMap9.wid] & 4 == 0) {
                    levelMap10 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    flag6 = eCx >= 0 && eCx < levelMap10.wid && eCenterCy >= 0 && eCenterCy < levelMap10.hei && (levelMap10.collisions[eCx + eCenterCy * levelMap10.wid] & 8 != 0 && (!(levelMap10.hasColl(eCx, eCenterCy + 1)) || ({ var probeY: Int = eCenterCy - 1; eCx >= 0 && eCx < levelMap10.wid && probeY >= 0 && probeY < levelMap10.hei && levelMap10.collisions[eCx + probeY * levelMap10.wid] & 512 != 0; })));
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap11: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var n14: Int;
                    n14 = cast(n3, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap11.wid;
                    if (cellIdx >= levelMap11.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap11.fastSpots[cellIdx];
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
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
                n8 = centerCy;
                n9 = cx;
                n10 = eCenterCy;
                n11 = eCx;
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
            var diff3: Int = n10 - n8;
            var diff4: Int = n11 - n9;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n26: Int = Math.floor(diff3 / 2.0);
            var n27: Int = n9;
            var n28: Int = (n9 < n11 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                for (i in n8...n10 + 1) {
                    var levelMap12: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap13: LevelMap;
                    var flag9: Bool;
                    if (!(n27 >= 0 && n27 < levelMap12.wid && i >= 0 && i < levelMap12.hei) || levelMap12.hasColl(n27, i) && levelMap12.collisions[n27 + i * levelMap12.wid] & 4 == 0) {
                        levelMap13 = (entity._level == null ? null : entity._level.map);
                        flag9 = n27 >= 0 && n27 < levelMap13.wid && i >= 0 && i < levelMap13.hei && (levelMap13.collisions[n27 + i * levelMap13.wid] & 8 != 0 && (!(levelMap13.hasColl(n27, i + 1)) || ({ var probeY: Int = i - 1; n27 >= 0 && n27 < levelMap13.wid && probeY >= 0 && probeY < levelMap13.hei && levelMap13.collisions[n27 + probeY * levelMap13.wid] & 512 != 0; })));
                    } else {
                            flag9 = true;
                        }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap14: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n29: Int;
                        n29 = cast(n3, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n27 + i * levelMap14.wid;
                        if (cellIdx >= levelMap14.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap14.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n26 - absDiff4;
                    n26 = diff;
                    if (diff < 0) {
                        n27 += n28;
                        n26 += diff3;
                    }
                }
            } else {
                for (i2 in n8...n10 + 1) {
                    var levelMap15: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap16: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap15.wid && n27 >= 0 && n27 < levelMap15.hei) || levelMap15.hasColl(i2, n27) && levelMap15.collisions[i2 + n27 * levelMap15.wid] & 4 == 0) {
                        levelMap16 = (entity._level == null ? null : entity._level.map);
                        flag11 = i2 >= 0 && i2 < levelMap16.wid && n27 >= 0 && n27 < levelMap16.hei && (levelMap16.collisions[i2 + n27 * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(i2, n27 + 1)) || ({ var probeY: Int = n27 - 1; i2 >= 0 && i2 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[i2 + probeY * levelMap16.wid] & 512 != 0; })));
                    } else {
                            flag11 = true;
                        }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap17: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n32: Int;
                        n32 = cast(n3, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n27 * levelMap17.wid;
                        if (cellIdx >= levelMap17.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap17.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n26 - absDiff4;
                    n26 = diff;
                    if (diff < 0) {
                        n27 += n28;
                        n26 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag13: Bool = absDiff4 > absDiff;
        if (flag13) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...n37 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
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
		if (this.cd.has("teleJumping")) {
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
						var levelMap: LevelMap = (this._level == null ? null : this._level.map);
						canJump = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
					} else {
						canJump = false;
					}
				} else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
					var levelMap: LevelMap = (this._level == null ? null : this._level.map);
					canJump = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
				} else {
					canJump = false;
				}
			} else {
				canJump = false;
			}
		} else {
			canJump = false;
		}
		if (canJump && this.anchorAmmo != null && this.anchorBullet == null && !super.moveBlocked() && !this.cd.has("tJumpLock") && this.teleJump.isReady()) {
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
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            return !this.cd.has("teleJumping");
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("leavePf", 10.0 * this.cd.baseFps, false);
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
                    cd2.setF("draggedByAnchor", 5.0 * this.cd.baseFps, false);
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
                    if (!this.cd.has("draggedByAnchor")) {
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
            var dist: Float;
            if (anchorAmmo == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (anchorAmmo == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (anchorAmmo.cx + anchorAmmo.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (anchorAmmo.cy + anchorAmmo.yr - 0.020833333333333332 * anchorAmmo.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist <= 1.0) {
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
            if (!this.cd.has("inWall")) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.setF("inWall", 99999.0 * this.cd.baseFps, false);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3.setF("inWallTolerance", this.cd.baseFps, false);
            }
            if (!this.cd.has("inWallTolerance")) {
                super.kill();
            }
        } else {
            if (this.cd.has("inWall")) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4.unset("inWall");
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AnchorGuy.__eclids;
    }
}
