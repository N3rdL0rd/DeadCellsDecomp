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
        tool.EntityHelper.EntityInit.spawn(e);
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
        chain.init(level2, this.infos.props.chainSegmentCount, this, null);
        this.chain.getEndX = () -> this.get_anchorPointX();
        this.chain.getEndY = () -> this.get_anchorPointY();
        this.chain.getStartX = () -> this.get_headX();
        this.chain.getStartY = () -> this.get_headY() + 10.0;
        this.chain.offsetY = -this.hei * 0.5;
        this.tenseChainLength = this.chain.getNbSegments() * this.chain.segmentLength * 0.9;
        this.runFactor = cast(this.infos.props.runFactor, Float);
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
        this.spr.get_anim().registerTransitions(["land"], ["idle"], "rise");
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public function isStun(): Bool {
        if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15 || this.cd.has("crouching")) {
            return true;
        }
        var flag: Bool = false;
        if (this._level != null) {
            var levelMap: LevelMap = this.getLevelMap();
            if (levelMap != null) {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if (levelMap2.hasColl(cx2, belowCy) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    levelMap3 = this.getLevelMap();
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
            var levelMap: LevelMap = this.getLevelMap();
            if (levelMap != null) {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
            frames = this.cd.getF("teleJumping");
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
        var inf: Data.Mob_skill = super.getOldSkillInfos("anchorThrow");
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
                    var mobData = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
                if (this._infos == null) {
                    var mobData = Data.mob.byId.get(this.type);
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
                    var mobData = Data.mob.byId.get(this.type);
                    this._infos = mobData;
                }
                this.anchorBullet.trailColor1 = cast(this._infos.flesh1, Int);
                if (this._infos == null) {
                    var mobData = Data.mob.byId.get(this.type);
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
        for (item in this._level.getEntities(en.mob.AnchorGuy)) {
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
        var inf2: Data.Mob_skill = super.getOldSkillInfos("slash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontRect(inf2.radius, cast(inf2.props.height, Float), null, null, null);
        atk.canUse = this.isAnchorMode;
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null).setSpeed(cast(inf2.chargeAnimSpd, Float));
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
        this.spr.get_anim().play(inf2.execAnim, null, null).setSpeed(cast(inf2.execAnimSpd, Float));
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
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var probeResult2: Bool;
        var probeResult: Bool;
        probeResult = this.sightCheck(inf);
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
        var distanceMax: Float = cast Const.value0("DetectRange");
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = this.getLevelMap();
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap3: LevelMap = e.getLevelMap();
                roomAt2 = levelMap3.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap4: LevelMap = this.getLevelMap();
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei ? levelMap4.cellToRoom[cx2 + cy2 * levelMap4.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (e._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap5: LevelMap = e.getLevelMap();
                    var eCx: Int = e.cx;
                    var eCy: Int = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap5.wid && eCy >= 0 && eCy < levelMap5.hei ? levelMap5.cellToRoom[eCx + eCy * levelMap5.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom || this.getRoom().isConnected(e.getRoom());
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
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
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
        if (flag2) {
            n3 = null;
            entity = this;
            return this.sightCheck(e, true);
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
			if (this.getLevelMap() != null) {
				if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
					if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
						canJump = true;
					} else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
						var levelMap: LevelMap = this.getLevelMap();
						canJump = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
					} else {
						canJump = false;
					}
				} else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
					var levelMap: LevelMap = this.getLevelMap();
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
            var levelMap: LevelMap = this.getLevelMap();
            if (levelMap != null) {
                var levelMap2: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var belowCy: Int = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
                    var cd2: tool.Cooldown = this.cd;
                    cd2.setF("draggedByAnchor", 5.0 * this.cd.baseFps, false);
                }
            } else {
                if (chainLength < this.tenseChainLength * 0.8) {
                    this.chain.setMode(tool.ChainMode.InverseKinematic);
                    if (this.spr != null) {
                        var spr2: HSprite = this.spr;
                        spr2.rotation = 0.0;
                    }
                } else {
                    if (!this.cd.has("draggedByAnchor")) {
                        this.chain.setMode(tool.ChainMode.InverseKinematic);
                        if (this.spr != null) {
                            var spr3: HSprite = this.spr;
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
                    var dx: Float = this.cx + this.xr - (anchorAmmo.cx + anchorAmmo.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (anchorAmmo.cy + anchorAmmo.yr - 0.020833333333333332 * anchorAmmo.hei);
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
        var levelMap: LevelMap = this.getLevelMap();
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (levelMap.hasColl(cx2, cy2)) {
            if (!this.cd.has("inWall")) {
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("inWall", 99999.0 * this.cd.baseFps, false);
                var cd3: tool.Cooldown = this.cd;
                cd3.setF("inWallTolerance", this.cd.baseFps, false);
            }
            if (!this.cd.has("inWallTolerance")) {
                super.kill();
            }
        } else {
            if (this.cd.has("inWall")) {
                var cd4: tool.Cooldown = this.cd;
                cd4.unset("inWall");
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AnchorGuy.__eclids;
    }
}
