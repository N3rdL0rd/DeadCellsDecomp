// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_12071;
import tool.Cooldown.__ClosureCtx_12108;
import tool.Cooldown.__ClosureCtx_12121;
import tool.Cooldown.__ClosureCtx_12125;
import tool.Cooldown.__ClosureCtx_12139;
import tool.Cooldown.__ClosureCtx_12151;
import tool.Cooldown.__ClosureCtx_6337;
class AmazonTactic extends en.mob.AmazonBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AmazonTactic);
    public static var __eclids: Array<Int> = [52880, 31269, 32068, 38538];

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleportPhase: Bool;
    public var forcedTp: Bool;
    public var currentSpot: tool.CPoint;
    public var curTarget: tool.CPoint;
    public var curTargetEntity: Entity;
    public var spawnSpots: Array<tool.CPoint>;
    public var tryToPreventDeathBool: Bool;
    public var startHolding: Bool;
    public var airShoot: Bool;
    public var airShootIsDownAnim: Bool;
    public var curTargetIsHero: Bool;
    public var needResetFromPos: Bool;
    public var nextIsTpOnTopOfHero: Bool;
    public var angle: Float;
    public var shootStarsFx: Array<HParticle>;
    public var targetedShootWidth: Float;
    public var curTargetedShootX: Float;
    public var curTargetedShootY: Float;
    public var curTargetedShootAngle: Float;
    public var amazonTargetFxBig: HParticle;
    public var amazonTargetFxMedium: HParticle;
    public var amazonTargetFxLittle: HParticle;
    public var amazonTargetMediumScale: Float;
    public var amazonTargetMediumAlpha: Float;
    public var amazonTargetMediumDist: Int;
    public var amazonTargetLittleScale: Float;
    public var amazonTargetLittleAlpha: Float;
    public var amazonTargetLittleDist: Int;
    public var amazonTargetedShootArrowFx: HParticle;
    public var airShootTargetX: Float;
    public var airShootTargetY: Float;
    public var amazonAirShootArrowFx: HParticle;
    public var secondBossFightPotionTaken: Bool;
    public var dirOnShootChargeStart: Int;
    public var isChargingTargetedShoot: Bool;
    public var targetedShootRowCounter: Int;
    public var targetedShootMaxRow: Int;
    public var acrossBossRoomAirShootChance: Float;
    public var acrossBossRoomAirShootVertical: Bool;
    public var acrossBossRoomAirShootStartSpot: Marker;
    public var acrossBossRoomAirShootTargetSpot: Marker;
    public var acrossBossRoomAirShootForced: Bool;
    public var acrossBossRoomAirShootForcedFromTp: Bool;
    public var acrossBossRoomAirShootPlayed: Bool;
    public var telejumping: Bool;
    public var bossRoomHitBeforeJump: Int;
    public var bossRoomHitCount: Int;
    public var bossRoomJumpAway: Bool;
    public var tacticBossRushModifiers: { var airShootArrowCount: Int; var shootChargeMultiplier: Float; var shootChargeTriggerDelay: Float; };
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        this.bossRoomJumpAway = false;
        this.bossRoomHitCount = 0;
        this.bossRoomHitBeforeJump = 0;
        this.telejumping = false;
        this.acrossBossRoomAirShootPlayed = false;
        this.acrossBossRoomAirShootForcedFromTp = false;
        this.acrossBossRoomAirShootForced = false;
        this.acrossBossRoomAirShootTargetSpot = null;
        this.acrossBossRoomAirShootStartSpot = null;
        this.acrossBossRoomAirShootVertical = false;
        this.acrossBossRoomAirShootChance = 0.0;
        this.targetedShootMaxRow = 0;
        this.targetedShootRowCounter = 0;
        this.isChargingTargetedShoot = false;
        this.secondBossFightPotionTaken = false;
        this.amazonTargetLittleDist = -72;
        this.amazonTargetLittleAlpha = 0.5;
        this.amazonTargetLittleScale = 0.5;
        this.amazonTargetMediumDist = -42;
        this.amazonTargetMediumAlpha = 0.7;
        this.amazonTargetMediumScale = 0.7;
        this.targetedShootWidth = 2.0;
        this.nextIsTpOnTopOfHero = false;
        this.needResetFromPos = false;
        this.curTargetIsHero = false;
        this.airShootIsDownAnim = false;
        this.airShoot = false;
        this.startHolding = false;
        this.tryToPreventDeathBool = false;
        this.spawnSpots = ([] : Array<tool.CPoint>);
        this.currentSpot = new tool.CPoint(0, 0);
        this.forcedTp = false;
        this.teleportPhase = false;
        super(lvl, x, y, "AmazonTactic", dmgTier, lifeTier, reveal);
        this.hei = 57.599999999999994;
        this.isAlwaysUpdated = true;
        super.setAffectResist(8, 1.0);
        this.tacticBossRushModifiers = { shootChargeMultiplier: 1.0, shootChargeTriggerDelay: 0.0, airShootArrowCount: 3 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonTactic {
        var e: en.mob.AmazonTactic = new en.mob.AmazonTactic(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_avoidLookTowardHero(): Bool {
        if (!this.isChargingTargetedShoot && !this.cd.fastCheck.exists(2097152)) {
            return this.cd.fastCheck.exists(4194304);
        }
        return true;
    }

    public override function get_shootX(): Float {
        if (!this.airShoot) {
            return (this.cx + this.xr) * 24.0 + this.dir * 18;
        }
        if (this.airShootIsDownAnim) {
            return (this.cx + this.xr) * 24.0 - this.dir * 5;
        }
        return (this.cx + this.xr) * 24.0 + this.dir * 28;
    }

    public override function get_shootY(): Float {
        if (!this.airShoot) {
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 8.0;
        }
        if (this.airShootIsDownAnim) {
            return (this.cy + this.yr) * 24.0 - 12.0;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 38.0;
    }

    public function get_shootStartX(): Int {
        return Std.int(this.get_shootX());
    }

    public function get_shootStartY(): Int {
        return Std.int(this.get_shootY());
    }

    public override function registerToManager(): Void {
        this.manager.amazonTactic = this;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxServante: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxServante);
        if (fxServante != null) {
            if (fxServante.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxServante.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/ServanteB.atlas");
        var var49: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var49, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ServanteB0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("ServanteB", "default", null);
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("jumpUp", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (!var18 && this.dy < 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.fastCheck.exists(2097152);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("jumpDown", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (!var18 && this.dy >= 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.fastCheck.exists(2097152);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 9, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        if (var18 && this.cd.fastCheck.exists(65011712)) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 1, 1.75, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var loader: Bool;
        if (var18) {
            var arg0Dx: Float = this.dx;
            loader = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            loader = false;
        }
        if (loader && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        var var18: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var49: LevelMap = (this._level == null ? null : this._level.map);
                    var var51: Int = this.cx;
                    var var52: Int = this.cy;
                    var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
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
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().play("wait", null, null).loop(null);
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var oldSkill: OldSkill;
        switch (k) {
            case "prepareTeleJump":
                this.teleJump.prepare(null);
            case "tpAway":
                super.removeAllAffects(8);
                this.teleJump.interrupt();
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                this.unlockAi();
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case "tpInsideBossRoom":
                if (!this.cd.fastCheck.exists(1048576000) && !super.insideRoom()) {
                    this.teleJump.interrupt();
                    this.unlockAi();
                    oldSkill = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
        }
    }

    public override function unlockAi(): Void {
        if (this.tryToPreventDeathBool == false) {
            super.unlockAi();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        super.setAffectS(64, 99999.0);
        for (r in (this._level==null?null:this._level.map).rooms) {
            if(r.tplName=="LH_AmazonTacticBossRoom" || r.tplName=="LH_AmazonBrutalBossRoom") continue;
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "SpawnSpot") {
                    this.spawnSpots.push(new tool.CPoint(r.x + m.cx, r.y + m.cy));
                }
            }
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = this.teleportIf;
        atk.ignoreUnconsciousness = true;
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
            var var225: LevelMap;
            var var343: LevelMap;
            var cd2: tool.Cooldown;
            var get2: tool.Cooldown.CdInst;
            var cd3: tool.Cooldown;
            var cdInst: tool.Cooldown.CdInst;
            var newPos: { var x: Int; var y: Int; };
            var cdInst2: tool.Cooldown.CdInst;
            if(!this.cd.fastCheck.exists(-1746927616)){
                this.tpResistance(true);
                this.hasGravity = true;
                this.baseWeight = 1.0;
                this.frict = 0.3;
                this.collisionMode = CollisionMode.Normal;
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                if(this.fledChase){
                    this.startHolding = false;
                    var teleportTo2: tool.CPoint = this.teleportTo;
                    var chaseFleeSpotX: Int = this.manager.getChaseFleeSpotX(1);
                    var chaseFleeSpotY: Int = this.manager.getChaseFleeSpotY(1);
                    teleportTo2.cx = chaseFleeSpotX;
                    teleportTo2.cy = chaseFleeSpotY;
                } else {
                    if(this.tpAwayFromHeroBool){
                        this.startHolding = false;
                        this.pickASpotToTP(this.endBossFightBool);
                        this.endBossFightBool = false;
                        this.acrossBossRoomAirShootForced = false;
                    } else {
                        var var1546: en.AmazonManager;
                        var var1551: String;
                        if(this.inBossRoom() && this.manager.currentHeroRoom!=null && this.manager.currentHeroRoom.rType=="Boss" && !this.cd.fastCheck.exists(1042284544)){
                            var pickAcrossRoomAirShoot: Bool = false;
                            var activeAmazonLength: Int = this.manager.activeAmazon.length;
                            if (activeAmazonLength > 1) {
                                pickAcrossRoomAirShoot = Math.random() <= this.acrossBossRoomAirShootChance;
                            }
                            if (!pickAcrossRoomAirShoot) {
                                this.dx = 0.0;
                                this.dy = 0.0;
                                var checkX:Int=this._level.game.hero.cx;var checkY:Int=this._level.game.hero.cy;
                                var ceilY: Int = checkY;
                                var foundOneWay: Bool = false;
                                var foundCeiling: Bool = false;
                                var pickSecureSpot = () -> {
                                    var safeMarker: Marker = this.currentBossRoom.getMarker("CustomSpot", "tacticSecureTp");
                                    checkX=this.currentBossRoom.x+safeMarker.cx;checkY=this.currentBossRoom.y+safeMarker.cy;
                                    return;
                                };
                                var groundCheckRoom:Room=(this._level==null?null:this._level.map).getRoomAt(checkX,(this._level==null?null:this._level.map).getGroundY(checkX,checkY));
                                if(groundCheckRoom==null||groundCheckRoom.rType!="Boss")pickSecureSpot();else {
                                    var var179: LevelMap;
                                    if (this._level == null) {
                                        var179 = null;
                                    } else {
                                        var179 = this._level.map;
                                    }
                                    var var189: Int = checkX - 1;
                                    var var332:Bool;var blockedLeft:Bool;
                                    if(var189>=0&&var189<var179.wid&&checkY>=0&&checkY<var179.hei)blockedLeft=var179.collisions[var189+checkY*var179.wid]&1!=0;else blockedLeft=true;if(blockedLeft){
                                        if (this._level == null) {
                                            var225 = null;
                                        } else {
                                            var225 = this._level.map;
                                        }
                                        var var235: Int = checkX - 1;
                                        var var42:Bool;                                            if (var235 >= 0 && var235 < var225.wid && checkY >= 0 && checkY < var225.hei) {
                                            if (var235 >= 0 && var235 < var225.wid && checkY >= 0 && checkY < var225.hei) {
                                                if (var225.collisions[var235 + checkY * var225.wid] & 8 != 0) {
                                                    var var292: Int = checkY + 1;
                                                    if(var225.hasColl(var235,var292)){
                                                        var var316: Int = checkY - 1;
                                                        var42 = var235 >= 0 && var235 < var225.wid && var316 >= 0 && var316 < var225.hei && var225.collisions[var235 + var316 * var225.wid] & 512 != 0;
                                                    } else {
                                                        var42 = true;
                                                    }
                                                } else {
                                                    var42 = false;
                                                }
                                            } else {
                                                var42 = false;
                                            }
                                        } else {
                                            var42 = false;
                                        }
                                        var332 = !var42;
                                    } else {
                                        var332 = false;
                                    }
                                    if (var332) {
                                        checkX++;
                                    } else {
                                        if (this._level == null) {
                                            var343 = null;
                                        } else {
                                            var343 = this._level.map;
                                        }
                                        var var353: Int = checkX + 1;
                                        var var388: Bool;
                                        if (var353 >= 0 && var353 < var343.wid && checkY >= 0 && checkY < var343.hei) {
                                            var388 = var343.collisions[var353 + checkY * var343.wid] & 1 != 0;
                                        } else {
                                            var388 = true;
                                        }
                                        var var500: Bool;
                                        if (var388) {
                                            var var39: LevelMap;
                                            if (this._level == null) {
                                                var39 = null;
                                            } else {
                                                var39 = this._level.map;
                                            }
                                            var var400: Int = checkX + 1;
                                            var var499: Bool;
                                            if (var400 >= 0 && var400 < var39.wid && checkY >= 0 && checkY < var39.hei) {
                                                if (var400 >= 0 && var400 < var39.wid && checkY >= 0 && checkY < var39.hei) {
                                                    if (var39.collisions[var400 + checkY * var39.wid] & 8 != 0) {
                                                        var var458: Int = checkY + 1;
                                                        if (var39.hasColl(var400, var458)) {
                                                            var var483: Int = checkY - 1;
                                                            var499 = var400 >= 0 && var400 < var39.wid && var483 >= 0 && var483 < var39.hei && var39.collisions[var400 + var483 * var39.wid] & 512 != 0;
                                                        } else {
                                                            var499 = true;
                                                        }
                                                    } else {
                                                        var499 = false;
                                                    }
                                                } else {
                                                    var499 = false;
                                                }
                                            } else {
                                                var499 = false;
                                            }
                                            var500 = !var499;
                                        } else {
                                            var500 = false;
                                        }
                                        if (var500) {
                                            checkX--;
                                        }
                                    }
                                    var i = 0;
                                    while (i < 30) {
                                        i++;
                                        checkY--;
                                        var var519: LevelMap;
                                        if (this._level == null) {
                                            var519 = null;
                                        } else {
                                            var519 = this._level.map;
                                        }
                                        var checkRoom: Room = var519.getRoomAt(checkX, checkY);
                                        if(checkRoom==null||checkRoom.rType!="Boss"){pickSecureSpot();break;}else {
                                            var var538: LevelMap;
                                            if (this._level == null) {
                                                var538 = null;
                                            } else {
                                                var538 = this._level.map;
                                            }
                                            var var593: Bool;
                                            if (checkX >= 0 && checkX < var538.wid && checkY >= 0 && checkY < var538.hei) {
                                                var593 = var538.collisions[checkX + checkY * var538.wid] & 1 != 0;
                                            } else {
                                                var593 = true;
                                            }
                                            if (var593) {
                                                var var596: LevelMap;
                                                if (this._level == null) {
                                                    var596 = null;
                                                } else {
                                                    var596 = this._level.map;
                                                }
                                                var var764: Bool;
                                                if (checkX >= 0 && checkX < var596.wid && checkY >= 0 && checkY < var596.hei) {
                                                    if (checkX >= 0 && checkX < var596.wid && checkY >= 0 && checkY < var596.hei) {
                                                        if (var596.collisions[checkX + checkY * var596.wid] & 8 != 0) {
                                                            var var686: Int = checkY + 1;
                                                            if(var596.hasColl(checkX,var686)){
                                                                var var729: Int = checkY - 1;
                                                                var764 = checkX >= 0 && checkX < var596.wid && var729 >= 0 && var729 < var596.hei && var596.collisions[checkX + var729 * var596.wid] & 512 != 0;
                                                            } else {
                                                                var764 = true;
                                                            }
                                                        } else {
                                                            var764 = false;
                                                        }
                                                    } else {
                                                        var764 = false;
                                                    }
                                                } else {
                                                    var764 = false;
                                                }
                                                if (var764) {
                                                    var foundCorrectSpot: Bool = false;
                                                    var baseCheckX: Int = checkX;
                                                    var j: Int = 0;
                                                    while (j < 30) {
                                                        j++;
                                                        checkX--;
                                                        var var45: LevelMap;
                                                        if (this._level == null) {
                                                            var45 = null;
                                                        } else {
                                                            var45 = this._level.map;
                                                        }
                                                        var var833: Bool;
                                                        if (checkX >= 0 && checkX < var45.wid && checkY >= 0 && checkY < var45.hei) {
                                                            var833 = var45.collisions[checkX + checkY * var45.wid] & 1 != 0;
                                                        } else {
                                                            var833 = true;
                                                        }
                                                        if (var833) {
                                                            var var50: LevelMap;
                                                            if (this._level == null) {
                                                                var50 = null;
                                                            } else {
                                                                var50 = this._level.map;
                                                            }
                                                            var var1054: Bool;
                                                            if (checkX >= 0 && checkX < var50.wid && checkY >= 0 && checkY < var50.hei) {
                                                                if(var50.hasCollEq(checkX,checkY,225,1)){
                                                                    var var51: Bool;
                                                                    if (checkX >= 0 && checkX < var50.wid && checkY >= 0 && checkY < var50.hei) {
                                                                        if (var50.collisions[checkX + checkY * var50.wid] & 8 != 0) {
                                                                            var var978: Int = checkY + 1;
                                                                            if(var50.hasColl(checkX,var978)){
                                                                                var var1020: Int = checkY - 1;
                                                                                var51 = checkX >= 0 && checkX < var50.wid && var1020 >= 0 && var1020 < var50.hei && var50.collisions[checkX + var1020 * var50.wid] & 512 != 0;
                                                                            } else {
                                                                                var51 = true;
                                                                            }
                                                                        } else {
                                                                            var51 = false;
                                                                        }
                                                                    } else {
                                                                        var51 = false;
                                                                    }
                                                                    var1054 = !var51;
                                                                } else {
                                                                    var1054 = false;
                                                                }
                                                            } else {
                                                                var1054 = false;
                                                            }
                                                            if (var1054) {
                                                                break;
                                                            }
                                                        } else {
                                                            foundCorrectSpot = true;
                                                            break;
                                                        }
                                                    }
                                                    if(foundCorrectSpot)break;
                                                    checkX = baseCheckX;
                                                    var j = 0;
                                                    while (j < 30) {
                                                        j++;
                                                        checkX++;
                                                        var var1073: LevelMap;
                                                        if (this._level == null) {
                                                            var1073 = null;
                                                        } else {
                                                            var1073 = this._level.map;
                                                        }
                                                        var var1128: Bool;
                                                        if (checkX >= 0 && checkX < var1073.wid && checkY >= 0 && checkY < var1073.hei) {
                                                            var1128 = var1073.collisions[checkX + checkY * var1073.wid] & 1 != 0;
                                                        } else {
                                                            var1128 = true;
                                                        }
                                                        if(var1128){
                                                            var var1131: LevelMap;
                                                            if (this._level == null) {
                                                                var1131 = null;
                                                            } else {
                                                                var1131 = this._level.map;
                                                            }
                                                            var var1354: Bool;
                                                            if (checkX >= 0 && checkX < var1131.wid && checkY >= 0 && checkY < var1131.hei) {
                                                                if(var1131.hasCollEq(checkX,checkY,225,1)){
                                                                    var var1352: Bool;
                                                                    if (checkX >= 0 && checkX < var1131.wid && checkY >= 0 && checkY < var1131.hei) {
                                                                        if (var1131.collisions[checkX + checkY * var1131.wid] & 8 != 0) {
                                                                            var var1274: Int = checkY + 1;
                                                                            if(var1131.hasColl(checkX,var1274)){
                                                                                var var1317: Int = checkY - 1;
                                                                                var1352 = checkX >= 0 && checkX < var1131.wid && var1317 >= 0 && var1317 < var1131.hei && var1131.collisions[checkX + var1317 * var1131.wid] & 512 != 0;
                                                                            } else {
                                                                                var1352 = true;
                                                                            }
                                                                        } else {
                                                                            var1352 = false;
                                                                        }
                                                                    } else {
                                                                        var1352 = false;
                                                                    }
                                                                    var1354 = !var1352;
                                                                } else {
                                                                    var1354 = false;
                                                                }
                                                            } else {
                                                                var1354 = false;
                                                            }
                                                            if (var1354) {
                                                                break;
                                                            }
                                                        }else break;} } else {foundCeiling=true;} break;}}}}
                                if (foundCeiling) {
                                    ceilY = checkY;
                                } else {
                                    var var1366: LevelMap;
                                    if (this._level == null) {
                                        var1366 = null;
                                    } else {
                                        var1366 = this._level.map;
                                    }
                                    ceilY = var1366.getCeilY(checkX, checkY, true, null);
                                }
                                var minDistFromCeil: Int = 3;
                                var maxDistFromCeil: Int = 7;
                                this.teleportTo.cx = checkX;
                                var var1400: Int = Std.int(this._level.game.hero.get_headY() * 0.041666666666666664) - 1 - ceilY;
                                this.teleportTo.cy=ceilY+(var1400<minDistFromCeil?minDistFromCeil:maxDistFromCeil<var1400?maxDistFromCeil:var1400);
                                var var1407: LevelMap;
                                if (this._level == null) {
                                    var1407 = null;
                                } else {
                                    var1407 = this._level.map;
                                }
                                var var1420: Int = var1407.getGroundY(this.teleportTo.cx, this.teleportTo.cy) - this.teleportTo.cy;
                                if (var1420 <= 1) {
                                    var teleportTo4: tool.CPoint = this.teleportTo;
                                    teleportTo4.cy--;
                                }
                                cd2 = this.cd;
                                get2 = cd2.fastCheck.get(-1744830464);
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                                cd3 = this.cd;
                                cd3._unsetK(-1746927616);
                                this.cd._setF(-1742733312,this.cd.baseFps,false);
                                this.hasGravity = false;
                                this.gravity = 0.0;
                                this.baseWeight = 0.0;
                            } else {
                                this.dx = 0.0;
                                this.dy = 0.0;
                                this.acrossBossRoomAirShootForced = true;
                                this.acrossBossRoomAirShootForcedFromTp = true;
                                var pickLeft: Bool = Math.random() < 0.5;
                                this.acrossBossRoomAirShootStartSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootLeft" : "airShootRight"));
                                this.acrossBossRoomAirShootTargetSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootRight" : "airShootLeft"));
                                this.teleportTo.cx=this.manager.currentHeroRoom.x+this.acrossBossRoomAirShootStartSpot.cx;this.teleportTo.cy=this.manager.currentHeroRoom.y+this.acrossBossRoomAirShootStartSpot.cy;
                                var cd5: tool.Cooldown = this.cd;
                                cd5._unsetK(-1744830464);
                                var cd6: tool.Cooldown = this.cd;
                                cd6._unsetK(-1746927616);
                            }
                        } else if (!this.tpAwayFromHeroBool) {    if (!this.inBossRoom() && this.manager.currentHeroRoom!=null && this.manager.currentHeroRoom.rType!="Boss"){newPos=this.getSpotPosition();       if(newPos==null)this.teleportCloseToHero();else{this.teleportTo.cx=newPos.x;this.teleportTo.cy=newPos.y;}    } else this.teleportCloseToHero();}
                    }
                }
            } else {
                var cd7: tool.Cooldown = this.cd;
                cd7._unsetK(1044381696);
            }
            if (this.inBossRoom()) {
                this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
            }
            this.forcedTp = false;
            this.cd._setF(1061158912,this.cd.baseFps,false);
            var var1711: Bool;
            if(this._level!=null&&(this._level==null?null:this._level.map)!=null){
                var var1638: LevelMap;
                if (this._level == null) {
                    var1638 = null;
                } else {
                    var1638 = this._level.map;
                }
                var cx2 = this.cx;
                var var1646: Int = this.cy + 1;
                if (!(var1638.hasColl(cx2,var1646) && this.yr >= (this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var1688:LevelMap;                        if (this._level == null) {
                            var1688 = null;
                        } else {
                            var1688 = this._level.map;
                        }
                        var var1692 = this.cx;
                        var var1694 = this.cy;
                        var1711 = var1692 >= 0 && var1692 < var1688.wid && var1694 >= 0 && var1694 < var1688.hei && var1688.collisions[var1692 + var1694 * var1688.wid] & 512 != 0;
                    } else {
                        var1711 = false;
                    }
                }else var1711=true;
            } else {
                var1711 = false;
            }
            if (var1711) {
                this.spr.get_anim().play(inf.chargeAnim, null, null);
            }
            atk.playChargeSfx(null, null);
            this.targetedShootRowCounter = 0;
            this.bossRoomHitCount = 0;
            this.bossRoomJumpAway = false;
            this.acrossBossRoomAirShootPlayed = false;
            var oldSkill: OldSkill = this.getOldSkill("shoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shoot";
            }
            var shootAtk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (shootAtk.chargeF > 0.0) {
                shootAtk.interrupt();
            }
            return;
        };
        atk.dynOnInterrupt = function(_arg: Float) {
            this.tpResistance(false);
            this.forcedTp = false;
            this.bossRoomJumpAway = false;
            this.acrossBossRoomAirShootForced = false;
            this.acrossBossRoomAirShootForcedFromTp = false;
        };
        atk.dynOnCharging = (this_) -> {
            var var17: Bool;
            var var42: Float;
            var get2: tool.Cooldown.CdInst;
            var cdInst: tool.Cooldown.CdInst;
            if (this_ > 0.3) {
                this.spr.get_anim().play(inf.execAnim, null, null);
            }
            if (this_ >= 0.4 && !this.cd._hasSetF(-1740636160, this.cd.baseFps,false)) {
                var var59: en.mob.AmazonTactic = this;
                var o: tool.OnionSkin = tool.OnionSkin.fromEntity(var59, null, 16776960, cast 1, inf.charge*0.8, false);
                var var71: Float = (this.teleportTo.cx + 0.5) * 24.0;
                var var77: Int = (this.teleportTo.cy + 1) * 24;
                o.posChanged = true;
                o.x = var71;
                o.posChanged = true;
                o.y = var77;
                if (!this.inBossRoom()) {
                    this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
                }
            }
            this._level.fx.chargeCaster(this, this_, 15286550);
            return;
        };
        atk.dynOnChargeComplete = function(): Void {
            this.needResetFromPos = true;
            if(this.tpAwayFromHeroBool || this.fledChase){
                atk.playReleaseSfx(null, null);
                this._level.fx.entityTeleport((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.teleportTo.cx*24,(this.teleportTo.cy+1)*24-this.hei*0.5,16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                this.tpAwayFromHeroBool = false;
            } else {
                this._level.fx.entityTeleport((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.teleportTo.cx*24,(this.teleportTo.cy+1)*24-this.hei*0.5,16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                atk.playReleaseSfx(null, null);
            }
            this.teleJump.interrupt();
            var teleJump2: tool.skill.mobSkill.TeleJump = this.teleJump;
            if (teleJump2.jumpData != null) {
                this.teleJump.jumpData.jumpFrom = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
                this.teleJump.jumpData.jumpTo = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
            }
            this.tpResistance(false);
            if (this.cd.fastCheck.exists(1056964608)) {
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(1056964608);
            }
            var aTarget2: Entity = this.aTarget;
            var var201 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            var var217: Int = (var201 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var217) {
                this.onDirChange(var217);
            }
            this.dir = var217;
            if (this.cd.fastCheck.exists(-1746927616)) {
                this.spr.get_anim().play("weak", null, null).loop(null);
            } else {
                this.spr.get_anim().play(inf.execAnim, null, null).onEnd(() -> this.spr.get_anim().stopWithStateAnims());
            }
            this.bossRoomJumpAway = false;
            if (!this.acrossBossRoomAirShootForcedFromTp) {
                this.acrossBossRoomAirShootForced = false;
            } else {
                this.acrossBossRoomAirShootForcedFromTp = false;
            }
            if(this.inSecondBossFight||this.inThirdBossFight)this.cd._unsetK(1061158912);
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var var79: Float = (this.bossRushModifiers.modifiersEnabled && this.tacticBossRushModifiers.shootChargeTriggerDelay > 0.0 ? this.tacticBossRushModifiers.shootChargeTriggerDelay : cast(inf1.props.triggerDelay, Float));
        this.targetedShootMaxRow = Std.int(var79);
        atk1.addFrontRect(cast(inf1.props.range, Int), 3.0, null, null, null);
        var targetedShootArrowFxStarted: Bool = false;
        var killTargetedShootFx: (Void -> Void) = function() {
            if (this.amazonTargetedShootArrowFx != null) {
                this.amazonTargetedShootArrowFx.kill();
                this.amazonTargetedShootArrowFx.resetAnimCursor();
            }
            this.amazonTargetFxBig.kill();
            this.amazonTargetFxBig.resetAnimCursor();
            this.amazonTargetFxMedium.kill();
            this.amazonTargetFxMedium.resetAnimCursor();
            this.amazonTargetFxLittle.kill();
            this.amazonTargetFxLittle.resetAnimCursor();
            if (this.shootStarsFx != null) {
                for (p in this.shootStarsFx) {
                    p.kill();
                    p.resetAnimCursor();
                }
            }
            this.amazonTargetedShootArrowFx = null;
            this.shootStarsFx = null;
        };
        atk1.dynOnChargeStart = () -> {
            if (this.curTarget == null) {
                return;
            }
            var var5: tool.skill.OldMobSkill = atk1;
            var5.setChargeMul(this.bossRushModifiers.modifiersEnabled?this.tacticBossRushModifiers.shootChargeMultiplier:1.0);
            this.airShootIsDownAnim = false;
            this.startHolding = false;
            targetedShootArrowFxStarted=false;
            this.dirOnShootChargeStart = this.dir;
            atk1.playChargeSfx(null, null);
            this.airShoot = false;
            this.spr.get_anim().play(inf1.chargeAnim, null, null).onEnd(this.holdBeforeShot);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
            }
            this.lookAt(this.aTarget);
            this.curTargetedShootX = this.get_shootStartX();
            this.curTargetedShootY = this.get_shootStartY();
            var var117: Int = this.get_shootStartY() - this.curTarget.cy;
            var var122: Int = this.get_shootStartX() - this.curTarget.cx;
            this.angle = Math.atan2(var117, var122);
            this.curTargetedShootAngle = this.angle;
            var fx2: Fx = this._level.fx;
            var sbFx2: HSpriteBatch = this.sbFx;
            var curTargetedShootX2: Float = this.curTargetedShootX;
            var curTargetedShootY4: Float = this.curTargetedShootY;
            var dir4: Int = this.dir;
            var var138: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxBig = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX2, curTargetedShootY4, dir4, false, true, 90, 1.0, var138);
            var fx3: Fx = this._level.fx;
            var sbFx3: HSpriteBatch = this.sbFx;
            var curTargetedShootX3: Float = this.curTargetedShootX;
            var curTargetedShootY2: Float = this.curTargetedShootY;
            var dir2: Int = this.dir;
            var var151: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxMedium = fx3.playDynamicAtlasAnim(sbFx3, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX3, curTargetedShootY2, dir2, false, true, 90, 1.0, var151);
            this.amazonTargetFxMedium.a = this.amazonTargetMediumAlpha;
            var amazonTargetFxMedium3: HParticle = this.amazonTargetFxMedium;
            var amazonTargetFxMedium2: HParticle = this.amazonTargetFxMedium;
            var var168: en.mob.AmazonTactic = this;
            amazonTargetFxMedium3.scaleX = amazonTargetFxMedium2.scaleY = var168.amazonTargetMediumScale;
            var fx4: Fx = this._level.fx;
            var sbFx4: HSpriteBatch = this.sbFx;
            var curTargetedShootX4: Float = this.curTargetedShootX;
            var curTargetedShootY3: Float = this.curTargetedShootY;
            var dir3: Int = this.dir;
            var var178: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxLittle = fx4.playDynamicAtlasAnim(sbFx4, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX4, curTargetedShootY3, dir3, false, true, 90, 1.0, var178);
            this.amazonTargetFxLittle.a = this.amazonTargetLittleAlpha;
            var amazonTargetFxLittle2: HParticle = this.amazonTargetFxLittle;
            var amazonTargetFxLittle3: HParticle = this.amazonTargetFxLittle;
            var var196: en.mob.AmazonTactic = this;
            amazonTargetFxLittle2.scaleX = amazonTargetFxLittle3.scaleY = var196.amazonTargetLittleScale;
            var fx5: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            this.shootStarsFx = fx5.chargeStarFree(shootX, shootY, inf1.charge, 11836390);
            this.isChargingTargetedShoot = true;
            var var207: en.mob.AmazonTactic = this;
            var207.targetedShootRowCounter++;
            return;
        };
        atk1.dynOnCharging = (atk) -> {
            var fx2: Fx;
            var sbFx2: HSpriteBatch;
            var dir2: Int;
            var castSpeed: Float;
            if (atk <= 0.66) {
                var curTargetEntity2: Entity = this.curTargetEntity;
                var targetX: Float = (curTargetEntity2.cx + curTargetEntity2.xr) * 24.0;
                var curTargetEntity3: Entity = this.curTargetEntity;
                var targetY: Float = (curTargetEntity3.cy + curTargetEntity3.yr) * 24.0 - curTargetEntity3.hei * 0.5;
                var var62: en.mob.AmazonTactic = this;
                var curTargetedShootX3: Float = var62.curTargetedShootX;
                var var64: Float = targetX - this.curTargetedShootX;
                var62.curTargetedShootX = curTargetedShootX3 + var64 / 15.0;
                var var68: en.mob.AmazonTactic = this;
                var curTargetedShootY2: Float = var68.curTargetedShootY;
                var var72: Float = targetY - this.curTargetedShootY;
                var68.curTargetedShootY = curTargetedShootY2 + var72 / 15.0;
                var shootStartY: Float = this.get_shootStartY();
                var var81: Float = shootStartY - this.curTargetedShootY;
                var shootStartX: Float = this.get_shootStartX();
                var var87: Float = shootStartX - this.curTargetedShootX;
                this.angle = Math.atan2(var81, var87);
                this.curTargetedShootAngle = this.angle;
                this.amazonTargetFxBig.x = this.curTargetedShootX;
                this.amazonTargetFxBig.y = this.curTargetedShootY;
                this.amazonTargetFxBig.rotation = this.angle;
                var otherTargetsDistRatio: Float = atk * 2.0;
                if (otherTargetsDistRatio > 1.0) {
                    otherTargetsDistRatio = 1.0;
                }
                var curTargetedShootX2: Float = this.curTargetedShootX;
                var var112: Int = Std.int(Math.cos(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
                this.amazonTargetFxMedium.x = curTargetedShootX2 - var112;
                var curTargetedShootY3: Float = this.curTargetedShootY;
                var var124: Int = Std.int(Math.sin(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
                this.amazonTargetFxMedium.y = curTargetedShootY3 - var124;
                this.amazonTargetFxMedium.rotation = this.angle;
                var curTargetedShootX4: Float = this.curTargetedShootX;
                var var20: Int = Std.int(Math.cos(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
                this.amazonTargetFxLittle.x = curTargetedShootX4 - var20;
                var curTargetedShootY4: Float = this.curTargetedShootY;
                var var151: Int = Std.int(Math.sin(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
                this.amazonTargetFxLittle.y = curTargetedShootY4 - var151;
                this.amazonTargetFxLittle.rotation = this.angle;
                var var167: Float = this.curTargetedShootX - (this.cx + this.xr) * 24.0;
                var tempDiff: Int = (var167 > 0.0 ? 1 : (var167 < 0.0 ? -1 : 0));
                if (tempDiff != 0) {
                    var var29: Int = (tempDiff >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var29) {
                        this.onDirChange(var29);
                    }
                    this.dir = var29;
                }
            }
            if (atk >= 0.2) {
                if(!targetedShootArrowFxStarted){
                    targetedShootArrowFxStarted=true;
                    fx2 = this._level.fx;
                    sbFx2 = this.sbFx;
                    var var192: Float = (this.cx + this.xr)*24.0;
                    var var200: Float = (this.cy + this.yr)*24.0;
                    dir2 = this.dir;
                    var csNow = atk1.getCastSpeed();
                    this.amazonTargetedShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxServanteBAtkALoad", var192, var200, dir2, false, true, 90, 1.0, csNow);
                    this._level.fx.attachToEntity(this.amazonTargetedShootArrowFx, this, null, null);
                }
            }
            return;
        };
        atk1.dynOnExecute = (inf) -> {
            var var178: Float;
            var var180: Float;
            var var225: Float;
            var dir2: Int;
            var cdInst: tool.Cooldown.CdInst;
            var hero: en.Hero = this._level.game.hero;
            this.spr.get_anim().play(inf1.execAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
            this.startHolding = false;
            if (inf1.fxId != null) {
                var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, atk1.getCastSpeed());
                this._level.fx.attachToEntity(p, this, null, null);
            }
            var ang: Float = this.curTargetedShootAngle;
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 16711680);
            var shootStartX: Float = this.get_shootStartX();
            var shootStartY: Float = this.get_shootStartY();
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
            a.addTag(14);
            a.addTag(19);
            var arBarrel: Array<en.inter.ExplosiveBarrel> = cast pr.Level.inlineL41(this._level.entitiesByClass, 51275);
            for (barrel in arBarrel) {
                if (barrel != null && barrel.isOnScreen) {
                    var var164: Float = (barrel.cx + barrel.xr) * 24.0;
                    var var172: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                    var var52: Float = shootStartX + Math.cos(ang);
                    var var173: Float = shootStartY + Math.sin(ang);
                    var178 = (var164 - shootStartX) * (var52 - shootStartX) + (var172 - shootStartY) * (var173 - shootStartY);
                    var180 = shootStartX + var178 * (var52 - shootStartX); var hitY = shootStartY + var178 * (var173 - shootStartY);
                    var barrelTouchesLine: Bool = Math.sqrt((var164 - var180) * (var164 - var180) + (var172 - hitY) * (var172 - hitY)) <= barrel.radius + this.targetedShootWidth;
                    if (barrelTouchesLine) {
                        tool.atk.AttackUtils.hit(a, barrel);
                    }
                }
            }
            var arPulley: Array<en.ltrap.Pulley> = cast pr.Level.inlineL41(this._level.entitiesByClass, 29422);
            for (pulley in arPulley) {
                if (this.inBossRoom()) {
                    break;
                }
                if (pulley != null) {
                    var pulleyPlate: en.inter.PulleyAttachPoint = pulley.triggerPlate;
                    if(!pulleyPlate.active)continue; if(pulleyPlate!=null&&pulleyPlate.isOnScreen){
                        var var213: Float = (pulleyPlate.cx + pulleyPlate.xr) * 24.0;
                        var var223: Float = (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5;
                        var225 = shootStartX + Math.cos(ang);
                        var var227: Float = shootStartY + Math.sin(ang);
                        var var234: Float = (var213 - shootStartX) * (var225 - shootStartX) + (var223 - shootStartY) * (var227 - shootStartY);
                        var var237: Float = shootStartX + var234 * (var225 - shootStartX); var hitY = shootStartY + var234 * (var227 - shootStartY);
                        var pulleyTouchesLine: Bool = Math.sqrt((var213 - var237) * (var213 - var237) + (var223 - hitY) * (var223 - hitY)) <= pulleyPlate.radius + this.targetedShootWidth;
                        if (pulleyTouchesLine) {
                            tool.atk.AttackUtils.hit(a, pulleyPlate);
                            pulley.overrideSuspendedWeightSource(this);
                            var var268: Float = (pulleyPlate.cx + pulleyPlate.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                            var hitDir: Int = (var268 > 0.0 ? 1 : (var268 < 0.0 ? -1 : 0));
                            this._level.fx.pulleyExplosion((pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, 14063996, 16776960);
                            this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 50, hitDir);
                            var audioTmp1 = this._level.lAudio;
                            var loaderTmp1 = hxd.Res.get_loader();
                            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, null, null, null);
                        }}
                }
            }
            var dist: Int = 1440;
            var var343: Int = this.get_shootStartX() - Std.int(Math.cos(ang) * dist);
            var shootStartY2: Int = this.get_shootStartY();
            var var75: Int = Std.int(Math.sin(ang) * dist);
            var farTarget: tool.FPoint = new tool.FPoint(var343, shootStartY2 - var75);
            var ptUnderLine: Array<{x:Int,y:Int}> = cast Bresenham.getFatLine(Math.floor(this.get_shootStartX() / 24.0), Math.floor(this.get_shootStartY() / 24.0), Math.floor(farTarget.x / 24.0), Math.floor(farTarget.y / 24.0), null);
            a.removeTag(19);
            var var376: Float = (hero.cx + hero.xr) * 24.0;
            var var385: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
            var var387: Float = shootStartX + Math.cos(ang);
            var var389: Float = shootStartY + Math.sin(ang);
            var var396: Float = (var376 - shootStartX) * (var387 - shootStartX) + (var385 - shootStartY) * (var389 - shootStartY);
            var var399: Float = shootStartX + var396 * (var387 - shootStartX); var hitY = shootStartY + var396 * (var389 - shootStartY);
            var heroTouchesLine: Bool = Math.sqrt((var376 - var399) * (var376 - var399) + (var385 - hitY) * (var385 - hitY)) <= hero.radius + this.targetedShootWidth;
            if(heroTouchesLine && ((hero.cx+hero.xr)*24.0<(this.cx+this.xr)*24.0 && this.dir==-1 || (this.cx+this.xr)*24.0<(hero.cx+hero.xr)*24.0 && this.dir==1)) tool.atk.AttackUtils.hit(a,hero);
            for (pt in ptUnderLine) {
                for(entity in this._level.listCurrentQuadElements){
                    if (entity.cx == pt.x && entity.cy == pt.y) {
                        if (Std.is(entity, en.Mob)) {
                            a.onHit= function(b: Entity, entity: Entity): Void { var var20: Bool; if (entity._level != null) { var var4: LevelMap = (entity._level == null ? null : entity._level.map); if (var4 != null) { var var29: LevelMap = (entity._level == null ? null : entity._level.map); var entityCx: Int; entityCx = entity.cx; var var31: Int; var31 = entity.cy + 1; var var54: LevelMap; var var56: Int; var var57: Int; if(var29.hasColl(entityCx,var31)&&entity.yr >= (entity._level==null?null:entity._level.map).getGroundYr(entity.cx,entity.cy,entity.xr,entity.yr) && entity.dy==0.0){var20=true;}else{if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) { if (entity._level == null) { var54 = null; } else { var54 = entity._level.map; } var56 = entity.cx; var57 = entity.cy; var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0; } else { var20 = false; } } }else var20=false;}else var20=false;if (!var20) { var var77: Float = b.dir * (0.02 + Math.random() * 0.06999999999999999); var var88: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1); entity.bump(var77, var88, null); } else { var var96: Float = b.dir * (0.01 + Math.random() * 0.03); entity.bump(var96, 0.0, null); } };
                        }
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y + 2.0, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y - 2.0, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16772710, 1.0, 2.0, 0.5);
            killTargetedShootFx();
            this.isChargingTargetedShoot = false;
            var cd2: tool.Cooldown = this.cd;
            var var532: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(4194304);
            if (get2 != null && var532 < get2.frames && false) {} else {
                if (var532 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var532;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(4194304, var532);
                        cd2.fastCheck.set(4194304, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            return;
        };
        atk1.dynOnInterrupt = (this_) -> {
            this.isChargingTargetedShoot = false;
            killTargetedShootFx();
            return;
        };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("topDownShoot");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.dynOnChargeStart = () -> {
            var var102: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            var cx2: Int;
            var var112: Int;
            if (this.curTarget == null) {
                return;
            }
            atk2.playChargeSfx(null, null);
            this.hasGravity = false;
            this.gravity = 0.0;
            this.baseWeight = 0.0;
            this.lockAiS(1.5);
            this.spr.get_anim().play(inf2.chargeAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            this.lookAt(this.aTarget);
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 100.0, null);
            var var31: LevelMap;
            if (this._level == null) {
                var31 = null;
            } else {
                var31 = this._level.map;
            }
            var targetGroundCy: Int = var31.getGroundY(this.cx, this.cy) + 1;
            for (i in 0...(Std.int(cast(inf2.props.distance, Float)) : Int) * 2 + 1) {
                var102 = inf2;
                props2 = var102.props;
                var ox: Int = (Std.int(cast(props2.distance, Float)) : Int) - i;
                var var108: LevelMap;
                if (this._level == null) {
                    var108 = null;
                } else {
                    var108 = this._level.map;
                }
                var var111: en.mob.AmazonTactic = this;
                cx2 = var111.cx;
                var112 = cx2 + ox;
                if (var108.hasColl(var112, targetGroundCy)) {
                    this._level.fx.tacticServantDiveAttackSign((this.cx + 0.5 + ox) * 24.0, targetGroundCy * 24, 16724787, inf2.charge, 0.7);
                }
            }
            this.targetedShootRowCounter = 0;
            return;
        };
        atk2.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.CdInst;
            var cdInst2: tool.Cooldown.CdInst;
            var hero: en.Hero = this._level.game.hero;
            this.spr.get_anim().play(inf2.execAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            atk2.playReleaseSfx(null, null);
            this.teleJump.interrupt();
            this.cd._setF(-1738539008, (1.25) * this.cd.baseFps, false);
            this.bump(0.0, cast(inf2.props.speed, Float), null);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(2097152, this.cd.baseFps, false);
            this.collisionMode = CollisionMode.Normal;
            return;
        };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("airShoot");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect((11:Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
            var var59: en.Hero;
            var var71: Float;
            var var17: en.Hero;
            var game2: pr.Game = this._level.game;
            if (game2.hero == null) {
                return;
            }
            this.startHolding = false;
            atk3.playChargeSfx(null, null);
            this.airShoot = true;
            this.dirOnShootChargeStart = this.dir;
            this.airShootIsDownAnim = false;
            var sideDist: Float;
            var downDist: Float;
            if(this.acrossBossRoomAirShootForced && this.acrossBossRoomAirShootVertical){
                this.airShootIsDownAnim = true;
            } else {
                var59 = this._level.game.hero;
                var71 = (var59.cx + var59.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                sideDist = (var71 < 0.0 ? -var71 : var71);
                var17 = this._level.game.hero;
                downDist = (var17.cy + var17.yr) * 24.0 - (this.cy + this.yr) * 24.0;
                this.airShootIsDownAnim = downDist > sideDist;
            }
            var chargeAnimId: String = '${inf3.chargeAnim}${(this.airShootIsDownAnim ? "_down" : "_side")}';
            this.spr.get_anim().play(chargeAnimId, null, null).onEnd(this.holdBeforeShot);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            var chargeFxId: String = (this.airShootIsDownAnim ? "fxServanteBAtkBLoad_down" : "fxServanteBAtkBLoad_side");
            var fx2: Fx = this._level.fx;
            var sbFx2: HSpriteBatch = this.sbFx;
            var var117: Float = (this.cx + this.xr)*24.0;
            var var125: Float = (this.cy + this.yr)*24.0;
            var dir2: Int = this.dir;
            var var135: Float = cast(inf3.chargeAnimSpd, Float) * atk3.getCastSpeed();
            this.amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, chargeFxId, var117, var125, dir2, false, true, 90, 1.0, var135);
            this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
            this.lookAt(this.aTarget);
            this.shootStarsFx = this._level.fx.chargeStar(this, inf3.charge, 11836390, null);
            var gameHero: en.Hero = this._level.game.hero;
            this.airShootTargetX = (gameHero.cx + gameHero.xr) * 24.0;
            var gameHero2: en.Hero = this._level.game.hero;
            this.airShootTargetY = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            this.targetedShootRowCounter = 0;
            return;
        };
        atk3.dynOnExecute = function(inf: Float): Void {
            var execAnimId: String = '${inf3.execAnim}${(this.airShootIsDownAnim ? "_down" : "_side")}';
            this.spr.get_anim().play(execAnimId, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk3.playReleaseSfx(null, null);
            this.startHolding = false;
            this.amazonAirShootArrowFx.kill();
            this.amazonAirShootArrowFx.resetAnimCursor();
            this.amazonAirShootArrowFx = null;
            if (inf3.fxId != null) {
                var shotFxId: String = '${inf3.fxId}${(this.airShootIsDownAnim ? "_down" : "_side")}';
                var fx2: Fx = this._level.fx;
                var sbFx2: HSpriteBatch = this.sbFx;
                var var85: Float = (this.cx + this.xr)*24.0;
                var var92: Float = (this.cy + this.yr)*24.0;
                var dir2: Int = this.dir;
                var castSpeed: Float = atk3.getCastSpeed();
                this.amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, shotFxId, var85, var92, dir2, false, true, 90, 1.0, castSpeed);
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            a.onHit = function(inf: Entity, atk: Entity) {
                var atkCd: tool.Cooldown = atk.cd;
                var var20: Int = 1690304512 | (this.__uid & 2097151);
                atkCd._setF(var20, atk.cd.baseFps, false);
            };
            var arrowCount: Int = 3;
            var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
            var var113: { var enabled: Bool; var modifiersEnabled: Bool; };
            if (bossRushModifiers2.enabled && !this.bossRushModifiers.modifiersEnabled){
                arrowCount = 2;
            } else {
                var113 = this.bossRushModifiers;
                if (var113.modifiersEnabled) {
                    arrowCount = this.tacticBossRushModifiers.airShootArrowCount;
                }
            }
            for (i in 0...arrowCount) {
                var charge: Float = inf3.charge / (2 * arrowCount / 3.0) * i;
                this.delayer.addS(null, function(): Void {
                    if (this.telejumping && !this.playingDeathAnim && !this.playingPotionAnim) {
                        var gameHero: en.Hero = this._level.game.hero;
                        var var67: Float = this.get_shootStartX() / 24.0;
                        var var71: Float = this.get_shootStartY() / 24.0;
                        var var74: Float = gameHero.cx + gameHero.xr;
                        var var80: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                        var var82: Float = var67 + 0.5;
                        var distToHero: Float = Math.sqrt((var74 - var82) * (var74 - var82) + (var80 - (var71 + 0.5)) * (var80 - (var71 + 0.5)));
                        if (!this.inBossRoom()) {
                            var propsTriggerDelay: Float;
                            propsTriggerDelay = cast(inf3.props.triggerDelay, Float);
                            if (distToHero < propsTriggerDelay) {
                                return;
                            }
                        }
                        var shootDown: Bool = this.acrossBossRoomAirShootForced && this.acrossBossRoomAirShootVertical;
                        if (shootDown) {
                            this.angle = -1.5707963267948966;
                        } else {
                            var shootStartY: Int;
                            shootStartY = this.get_shootStartY();
                            var var101: en.mob.AmazonTactic;
                            var101 = this;
                            var var103: Float;
                            var103 = shootStartY - var101.airShootTargetY;
                            var shootStartX: Int;
                            shootStartX = this.get_shootStartX();
                            var var107: en.mob.AmazonTactic;
                            var107 = this;
                            var var108: Float;
                            var108 = shootStartX - var107.airShootTargetX;
                            this.angle = Math.atan2(var103, var108);
                        }
                        var var112: Null<Float> = 0.5;
                        if (var112 == null) {
                            var112 = 1.0;
                        }
                        var b: en.Bullet = new en.Bullet(this, a, this.angle + 3.141592653589793, var112, "smallArrow");
                        b.init();
                        var diffHeight: Float = 5.0;
                        b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
                        b.maxDist = (cast 11) * 2.0 * 24.0;
                        b.tail = en.BulletTail.Line(16772710, 1.0, null);
                        var bSpr: HSprite = b.spr;
                        bSpr.set(null, "amazonArrow");
                        b.ammoSkin = "brokenAmazonArrow";
                        var var205: Null<Float> = cast 2;
                        if (var205 == null) {
                            var205 = 1.0;
                        }
                        b.removeAllLights(true);
                        b.createLight(16772710, 1.2 * cast(var205, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                        b.sprScaleX = b.sprScaleY = 1.0;
                        b.radius = 24.0 * cast(inf3.props.width, Float);
                        b.canHit = (inf) -> !inf.cd.fastCheck.exists(1690304512 | (this.__uid & 2097151));
                        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16772710);
                        return;
                    }
                }, charge);
            }
        };
        atk3.dynOnInterrupt = function(r: Float) {
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                this.amazonAirShootArrowFx = null;
            }
        };
        this.acrossBossRoomAirShootChance = cast(inf3.props.chance, Float);
        this.acrossBossRoomAirShootVertical = inf3.props.lock != (cast 0);
        this.bossRoomHitBeforeJump = Std.int(cast(inf3.props.triggerDelay2, Float) * this.maxLife);
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.chooseDestination = this.getSpotPosition;
        this.teleJump.listAlikes = function(): Array<Entity> {
            var var1: Array<Entity> = ([] : Array<Entity>);
            for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)) {
                var1.push(var8);
            }
            return var1;
        };
        this.teleJump.onJumpChargeStartCallback = function() {
            this.playingDelayTpAction = true;
            this.telejumping = true;
        };
        this.teleJump.dynOnInterrupt = function(r: Float) {
            this.playingDelayTpAction = false;
            this.telejumping = false;
            if (this.nextIsTPBool) {
                this.nextIsTPBool = false;
                this.tpAwayFromHero(0.15, true);
            }
        };
        this.teleJump.onJumpEndCallback = function() {
            this.telejumping = false;
            var arg0BossRoomJumpAway: Bool = this.bossRoomJumpAway;
            if (arg0BossRoomJumpAway) {
                this.bossRoomJumpAway = false;
                this.acrossBossRoomAirShootForced = true;
                this.teleJump.resetCoolDown();
            } else {
                if (this.acrossBossRoomAirShootForced) {
                    this.acrossBossRoomAirShootForced = false;
                    this.acrossBossRoomAirShootPlayed = true;
                }
            }
            var oldSkill: OldSkill = this.getOldSkill("airShoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "airShoot";
            }
            var airShootAttack: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (airShootAttack.chargeF > 0.0) {
                airShootAttack.interrupt();
            }
            this.playingDelayTpAction = false;
            if (this.nextIsTPBool) {
                this.nextIsTPBool = false;
                this.tpAwayFromHero(0.15, true);
            }
            this.airShoot = false;
            this.shootStarsFx = null;
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                this.amazonAirShootArrowFx = null;
            }
        };
    }

    public function updateShootFxLocations(): Void {
        if (!this.airShoot && !this.isChargingTargetedShoot) {
            return;
        }
        if (this.dir != this.dirOnShootChargeStart) {
            this.dirOnShootChargeStart = this.dir;
            this.flipShootsChargeFx();
        }
        if (this.shootStarsFx != null) {
            for (p in this.shootStarsFx) {
                var shootX: Float;
                shootX = this.get_shootX();
                var shootY: Float;
                shootY = this.get_shootY();
                p.x = shootX;
                p.y = shootY;
            }
        }
    }

    public function flipShootsChargeFx(): Void {
        if (this.amazonTargetedShootArrowFx != null) {
            this.amazonTargetedShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
        if (this.amazonAirShootArrowFx != null) {
            this.amazonAirShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
    }

    public function checkDiveAttackHit(): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("topDownShoot");
        var atkX: Float = (this.cx + this.xr) * 24.0 + cast(inf.props.x, Float) * 24.0 * this.dir;
        var atkY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf.props.y, Float) * 24.0;
        var targetHero: en.Hero = this._level.game.hero;
        if (targetHero.canBeHitBy(this) && !targetHero.cd.fastCheck.exists(-1736441856) && targetHero._team != this._team) {
            if (targetHero.affects[3].length <= 0) {
                var var84: Float;
                var84 = (targetHero.cx + targetHero.xr) * 24.0;
                var var92: Float;
                var92 = (targetHero.cy + targetHero.yr) * 24.0 - targetHero.hei * 0.5;
                var var99: Float;
                var99 = Math.sqrt((var84 - atkX) * (var84 - atkX) + (var92 - atkY) * (var92 - atkY));
                if (cast(inf.props.width, Float) * 24.0 + targetHero.radius >= var99) {
                    var infPower: Dynamic;
                    infPower = inf.power;
                    var var27: libs.Rand;
                    var27 = null;
                    var var108: Bool;
                    var108 = false;
                    var var110: Float;
                    if (infPower == null) {
                        var110 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(infPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var110 = cast(infPower, Float);
                            case TBool:
                                var110 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var36: Array<Float>;
                                var36 = infPower;
                                if (var36.length == 1) {
                                    if (var108 || Cdb.NO_RANDOM) {
                                        var110 = var36[0];
                                    } else {
                                        var var126: Float = var36[0];
                                        var var132: Float;
                                        if (var27 == null) {
                                            var132 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var137: Float = (var27.seed * 16807.0) % 2147483647.0;
                                            var27.seed = var137;
                                            var132 = 0.9 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var149: Float = var126 * var132;
                                        var110 = (Type.typeof(var36[0]) == Type.ValueType.TInt ? Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0))) : var149);
                                    }
                                } else {
                                    if (var108) {
                                        var110 = (var36[0] + var36[1]) * 0.5;
                                    } else {
                                        if (var27 == null) {
                                            var var180: Float = var36[0];
                                            var var186: Float = var36[1];
                                            var110 = var180 + Math.random() * (var186 - var180);
                                        } else {
                                            var var196: Float = var36[0];
                                            var var204: Float = (var27.seed * 16807.0) % 2147483647.0;
                                            var27.seed = var204;
                                            var110 = var196 + ((Std.int(var204) & 1073741823) : Int) % 10007 / 10007.0 * (var36[1] - var196);
                                        }
                                    }
                                }
                            case TClass(String):
                                var110 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                            default:
                                var110 = 0.0;
                        }
                    }
                    var atkData: tool.atk.AttackData;
                    atkData = tool.atk.AttackUtils.createFromMob(this, var110, null);
                    atkData.addTag(7);
                    tool.atk.AttackUtils.hit(atkData, targetHero);
                    if (atkData.hitResult != HitResult.Miss) {
                        var targetHeroCd: tool.Cooldown;
                        targetHeroCd = targetHero.cd;
                        var var243: Float;
                        var243 = Math.ffloor(cast(inf.props.triggerDelay, Float) * targetHero.cd.baseFps * 1000.0) / 1000.0;
                        var get2: tool.Cooldown.CdInst;
                        get2 = targetHeroCd.fastCheck.get(-1736441856);
                        if (get2 == null || !(var243 < get2.frames) || !false) {
                            if (var243 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    targetHeroCd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    targetHeroCd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var243;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst;
                                    cdInst = new tool.Cooldown.CdInst(-1736441856, var243);
                                    targetHeroCd.fastCheck.set(-1736441856, cdInst);
                                    targetHeroCd.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
                return;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
    }

    public override function onTouchGround(): Void {
        var var66: Bool;
        var cx: Int;
        var oldSkill: OldSkill;
        var oldSkill2: OldSkill;
        super.onTouchGround();
        if (this.cd.fastCheck.exists(2097152)) {
            var anim: AnimManager = this.spr.get_anim();
            var66 = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null) != "atkCLand";
        } else {
            var66 = false;
        }
        if (var66) {
            this.checkDiveAttackHit();
            this.dy = 0.0;
            this.cd._unsetK(-1738539008);
            this.cd._unsetK(2097152);
            this.cd._setF(4194304, 0.5 * this.cd.baseFps, false);
            var dist: Int = Std.int(cast(super.getOldSkillInfos("topDownShoot").props.distance, Float));
            for (d in 1...dist + 1) {
                cx = this.cx + d * this.dir;
                if (((this._level == null ? null : this._level.map).hasColl(cx, this.cy + 1) ? (this._level == null ? null : this._level.map).hasColl(cx, this.cy) : true)) {
                    break;
                }
                oldSkill = super.getOldSkill("topDownShoot");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).delayer.addS(null, this.shockWaveHit.bind((cx + 0.5) * 24.0, (this._level.map.getGroundY(cx, this.cy) + 1) * 24), d * 0.05);
            }
            for (d in 1...dist + 1) {
                cx = this.cx - d * this.dir;
                if (((this._level == null ? null : this._level.map).hasColl(cx, this.cy + 1) ? (this._level == null ? null : this._level.map).hasColl(cx, this.cy) : true)) {
                    break;
                }
                oldSkill2 = super.getOldSkill("topDownShoot");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).delayer.addS(null, this.shockWaveHit.bind((cx + 0.5) * 24.0, (this._level.map.getGroundY(cx, this.cy) + 1) * 24), d * 0.05);
            }
            this.spr.get_anim().play("atkCLand", null, null).stopOnLastFrame();
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                anim2.stack[anim2.stack.length - 1].speed = 0.5;
            }
            super.lockAiS(0.5);
            this.hasGravity = true;
            this.gravity = 0.065;
            this.baseWeight = 1.0;
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, super.getOldSkillInfos("topDownShoot").fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, 1.0);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
        }
    }

    public function shockWaveHit(x: Float, y: Float): Void {
        this._level.fx.groundExplosion(x, y, 13117457, cast 0);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var34: tool.Team = this._team;
            e = var34.opponentsIterator.reset(var34);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var40: Float;
            var40 = (e1.cx + e1.xr) * 24.0;
            var var49: Float;
            var49 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var20: tool.Cooldown = e1.cd;
            var var21: tool.Cooldown = e1.cd;
            var var50: Bool;
            var50 = (var40 - x) * (var40 - x) + (var49 - y) * (var49 - y) <= 2304.0;
            if (var50 && !var20._hasSetF(-1736441856, cast(super.getOldSkillInfos("topDownShoot").props.triggerDelay, Float) * var21.baseFps, false)) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("topDownShoot").power, null);
                a.addTag(7);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }

    public function teleportIf(): Bool {
        if (this.nemesisTarget != null && super.get_pf() != null || this.forcedTp) {
            var aTarget2: Entity = this.aTarget;
            var var4: Float;
            if (aTarget2 == null) {
                var4 = 99999.0;
            } else {
                var var14: Float;
                if (aTarget2 == null) {
                    var14 = 99999.0;
                } else {
                    var var20: Float;
                    var20 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var var33: Float;
                    var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var14 = var20 * var20 + var33 * var33;
                }
                var4 = Math.sqrt(var14);
            }
            if (14.0 < var4 || this.forcedTp) {
                return true;
            }
        }
        return false;
    }

    public override function getNextIsTpWaitTime(): Float {
        return (this.manager.activeAmazon.length != 1 && super.get_inBossFight() ? 1.2 : 0.35);
    }

    public function holdBeforeShot(): Void {
        var var6: String;
        var holdFxId: String;
        var var5: String;
        this.spr.get_anim().stopWithStateAnims();
        this.startHolding = true;
        if (this.airShoot) {
            var holdAnimId: String = (this.airShootIsDownAnim ? "atkBHold_down" : "atkBHold_side");
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var6 = anim.stack[0].group;
            } else {
                var6 = null;
            }
            if (var6 != holdAnimId) {
                this.spr.get_anim().play(holdAnimId, null, null).loop(null);
            }
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                holdFxId = (this.airShootIsDownAnim ? "fxServanteBAtkBHold_down" : "fxServanteBAtkBHold_side");
                this.amazonAirShootArrowFx = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, holdFxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, 1.0);
                this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
            }
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                var5 = anim2.stack[0].group;
            } else {
                var5 = null;
            }
            if (var5 != "atkAHold") {
                this.spr.get_anim().play("atkAHold", null, null).loop(null);
            }
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteBAtkAHold", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, 1.0);
        }
        if (this.airShoot) {
            return;
        }
        var dist: Int = 20;
        var var37: Int = this.get_shootStartX() - Std.int(Math.cos(this.angle) * dist);
        var var39: Int = this.get_shootStartY() - Std.int(Math.sin(this.angle) * dist);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        this._level.fx.tailLineSlash(this.get_shootX(), this.get_shootY(), var37, var39, 3355647, 1.0, 2.0, 1.0, this.holdBeforeShootParticleUpdate);
    }

    public function holdBeforeShootParticleUpdate(lineParticle: HParticle): Void {
        lineParticle.rotation = this.angle + 3.141592653589793;
        lineParticle.x = this.get_shootStartX();
        lineParticle.y = this.get_shootStartY();
    }

    public override function inDetectArea(e: Entity): Bool {
        var var3: Float;
        if (e == null) {
            var3 = 99999.0;
        } else {
            var var62: Float;
            if (e == null) {
                var62 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var68: Float;
                var68 = this.cx + this.xr - (e.cx + e.xr);
                var var81: Float;
                var81 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                var62 = var68 * var68 + var81 * var81;
            }
            var3 = Math.sqrt(var62);
        }
        var var108: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= var3) {
            var var16: LevelMap;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var108 = !(var16.hasColl(eCx, eCy));
        } else {
            var108 = false;
        }
        var var29: Bool;
        if (var108) {
            var var109: Bool = false;
            var var25: Null<Int> = null;
            var var2: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var112: LevelMap;
                if (this._level == null) {
                    var112 = null;
                } else {
                    var112 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var29 = var112.hasColl(eCx2, eCy2);
            } else {
                var29 = false;
            }
        if (var29) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var var153: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var166: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var175: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var188: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var189: Int = var153;
            var var32: Int = var166;
            var var33: Int = var175;
            var var34: Int = var188;
            var var191: LevelMap;
            if ((this : Entity)._level == null) {
                var191 = null;
            } else {
                var191 = (this : Entity)._level.map;
            }
            var var21: LevelMap;
            var var40: Bool;
            if (!(var153 >= 0 && var153 < var191.wid && var166 >= 0 && var166 < var191.hei) || var191.hasColl(var153, var166) && var191.collisions[var153 + var166 * var191.wid] & 4 == 0) {
                if (var109) {
                    if ((this : Entity)._level == null) {
                        var21 = null;
                    } else {
                        var21 = (this : Entity)._level.map;
                    }
                    if (var153 >= 0 && var153 < var21.wid && var166 >= 0 && var166 < var21.hei) {
                        if (var21.collisions[var153 + var166 * var21.wid] & 8 != 0) {
                            if (var21.hasColl(var153, var166 + 1)) {
                                var rtIndex = var166 - 1;
                                var40 = var153 >= 0 && var153 < var21.wid && rtIndex >= 0 && rtIndex < var21.hei && var21.collisions[var153 + (rtIndex) * var21.wid] & 512 != 0;
                            } else {
                                var40 = true;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = false;
                }
            } else {
                var40 = true;
            }
            var var42: Bool;
            if (!var40) {
                var var277: LevelMap;
                if ((this : Entity)._level == null) {
                    var277 = null;
                } else {
                    var277 = (this : Entity)._level.map;
                }
                var var279: Int;
                var279 = cast(var25, Int);
                var var282: Int;
                var282 = var153 + var166 * var277.wid;
                if (var282 >= var277.fastSpots.length) {
                    var42 = false;
                } else {
                    var var43: SpotFlags;
                    var43 = var277.fastSpots[var282];
                    if (var43 != null && (var279 > 31 ? var43.high : var43.low) & 1 << var279 != 0) { var42 = true; } else { var42 = false; }
                }
            } else {
                var42 = true;
            }
            var var406: Bool;
            if (var42) {
                var var296: LevelMap;
                if ((this : Entity)._level == null) {
                    var296 = null;
                } else {
                    var296 = (this : Entity)._level.map;
                }
                var var38: LevelMap;
                var var44: Bool;
                if (!(var175 >= 0 && var175 < var296.wid && var188 >= 0 && var188 < var296.hei) || var296.hasColl(var175, var188) && var296.collisions[var175 + var188 * var296.wid] & 4 == 0) {
                    if (var109) {
                        if ((this : Entity)._level == null) {
                            var38 = null;
                        } else {
                            var38 = (this : Entity)._level.map;
                        }
                        if (var175 >= 0 && var175 < var38.wid && var188 >= 0 && var188 < var38.hei) {
                            if (var38.collisions[var175 + var188 * var38.wid] & 8 != 0) {
                                if (var38.hasColl(var175, var188 + 1)) {
                                    var rtIndex = var188 - 1;
                                    var44 = var175 >= 0 && var175 < var38.wid && rtIndex >= 0 && rtIndex < var38.hei && var38.collisions[var175 + (rtIndex) * var38.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                } else {
                    var44 = true;
                }
                var var45: Bool;
                if (!var44) {
                    var var387: LevelMap;
                    if ((this : Entity)._level == null) {
                        var387 = null;
                    } else {
                        var387 = (this : Entity)._level.map;
                    }
                    var var389: Int;
                    var389 = cast(var25, Int);
                    var var392: Int;
                    var392 = var175 + var188 * var387.wid;
                    if (var392 >= var387.fastSpots.length) {
                        var45 = false;
                    } else {
                        var var397: SpotFlags;
                        var397 = var387.fastSpots[var392];
                        if (var397 != null && (var389 > 31 ? var397.high : var397.low) & 1 << var389 != 0) { var45 = true; } else { var45 = false; }
                    }
                } else {
                    var45 = true;
                }
                var406 = !var45;
            } else {
                var406 = true;
            }
            if (var406) {
                return false;
            }
            var var409: Int = var188 - var166;
            var var410: Int = var175 - var153;
            var var412: Int = (var409 < 0 ? -var409 : var409);
            var var414: Int = (var410 < 0 ? -var410 : var410);
            var var415: Bool = var412 > var414;
            if (var415) {
                var189 = var166;
                var32 = var153;
                var33 = var188;
                var34 = var175;
            }
            if (var33 < var189) {
                var var416: Int;
                var416 = var189;
                var189 = var33;
                var33 = var416;
                var var417: Int;
                var417 = var32;
                var32 = var34;
                var34 = var417;
            }
            var var418: Int = var33 - var189;
            var var419: Int = var34 - var32;
            var var421T: Int = (var419 < 0 ? -var419 : var419);
            var var421: Int = Math.floor(var421T);
            var var425: Int = Math.floor(var418 / 2.0);
            var var49: Int = var32;
            var var50: Int = (var32 < var34 ? 1 : -1);
            var var426: Bool = true;
            if (var415) {
                var var52: Int;
                for (var427 in var189...(var33 + 1)) {
                    var var429: LevelMap;
                    if (var2._level == null) {
                        var429 = null;
                    } else {
                        var429 = var2._level.map;
                    }
                    var var462: LevelMap;
                    var var58: Bool;
                    if (!(var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei) || (var49 >= 0 && var49 < var429.wid && var427 >= 0 && var427 < var429.hei ? var429.collisions[var49 + var427 * var429.wid] & 1 != 0 : true) && var429.collisions[var49 + var427 * var429.wid] & 4 == 0) {
                        if (var109) {
                            if (var2._level == null) {
                                var462 = null;
                            } else {
                                var462 = var2._level.map;
                            }
                            if (var49 >= 0 && var49 < var462.wid && var427 >= 0 && var427 < var462.hei) {
                                if (var462.collisions[var49 + var427 * var462.wid] & 8 != 0) {
                                    if (var462.hasColl(var49, var427 + 1)) {
                                        var rtIndex = var427 - 1;
                                        var58 = var49 >= 0 && var49 < var462.wid && rtIndex >= 0 && rtIndex < var462.hei && var462.collisions[var49 + (rtIndex) * var462.wid] & 512 != 0;
                                    } else {
                                        var58 = true;
                                    }
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = false;
                        }
                    } else {
                        var58 = true;
                    }
                    var var60: Bool;
                    if (!var58) {
                        var var516: LevelMap;
                        if (var2._level == null) {
                            var516 = null;
                        } else {
                            var516 = var2._level.map;
                        }
                        var var518: Int;
                        var518 = cast(var25, Int);
                        var wid4: Int;
                        var var521: Int;
                        var521 = var49 + var427 * var516.wid;
                        if (var521 >= var516.fastSpots.length) {
                            var60 = false;
                        } else {
                            var var526: SpotFlags;
                            var526 = var516.fastSpots[var521];
                            if (var526 != null && (var518 > 31 ? var526.high : var526.low) & 1 << var518 != 0) { var60 = true; } else { var60 = false; }
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var426 = false;
                        break;
                    }
                    var var536: Int;
                    var536 = var425 - var421;
                    var425 = var536;
                    if (var536 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            } else {
                var var542: Int;
                for (var543 in var189...(var33 + 1)) {
                    var var545: LevelMap;
                    if (var2._level == null) {
                        var545 = null;
                    } else {
                        var545 = var2._level.map;
                    }
                    var var581: LevelMap;
                    var var636: Bool;
                    if (!(var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei) || (var543 >= 0 && var543 < var545.wid && var49 >= 0 && var49 < var545.hei ? var545.collisions[var543 + var49 * var545.wid] & 1 != 0 : true) && var545.collisions[var543 + var49 * var545.wid] & 4 == 0) {
                        if (var109) {
                            if (var2._level == null) {
                                var581 = null;
                            } else {
                                var581 = var2._level.map;
                            }
                            if (var543 >= 0 && var543 < var581.wid && var49 >= 0 && var49 < var581.hei) {
                                if (var581.collisions[var543 + var49 * var581.wid] & 8 != 0) {
                                    if (var581.hasColl(var543, var49 + 1)) {
                                        var rtIndex = var49 - 1;
                                        var636 = var543 >= 0 && var543 < var581.wid && rtIndex >= 0 && rtIndex < var581.hei && var581.collisions[var543 + (rtIndex) * var581.wid] & 512 != 0;
                                    } else {
                                        var636 = true;
                                    }
                                } else {
                                    var636 = false;
                                }
                            } else {
                                var636 = false;
                            }
                        } else {
                            var636 = false;
                        }
                    } else {
                        var636 = true;
                    }
                    var var646: Bool;
                    if (!var636) {
                        var var638: LevelMap;
                        if (var2._level == null) {
                            var638 = null;
                        } else {
                            var638 = var2._level.map;
                        }
                        var var640: Int;
                        var640 = cast(var25, Int);
                        var wid7: Int;
                        var var643: Int;
                        var643 = var543 + var49 * var638.wid;
                        if (var643 >= var638.fastSpots.length) {
                            var646 = false;
                        } else {
                            var var649: SpotFlags;
                            var649 = var638.fastSpots[var643];
                            if (var649 != null && (var640 > 31 ? var649.high : var649.low) & 1 << var640 != 0) { var646 = true; } else { var646 = false; }
                        }
                    } else {
                        var646 = true;
                    }
                    if (!var646) {
                        var426 = false;
                        break;
                    }
                    var var659: Int;
                    var659 = var425 - var421;
                    var425 = var659;
                    if (var659 < 0) {
                        var49 += var50;
                        var425 += var418;
                    }
                }
            }
            return var426;
        }
        var var663: Int = var153;
        var var664: Int = var166;
        var var665: Int = var175;
        var var666: Int = var188;
        var var61: ((Int, Int) -> Bool);
        if (var109) {
            var61 = this.isPositionEmptyWithoutOneWay;
        } else {
            var61 = this.isPositionEmpty;
        }
        var var671: Int;
        var var673: Int;
        if (!(var61(var153, var166) && var61(var175, var188))) {
            return false;
        } else {
            var var670: Int = var188 - var166;
            var671 = var175 - var153;
            var673 = (var670 < 0 ? -var670 : var670);
        }
        var var675: Int = (var671 < 0 ? -var671 : var671);
        var var676: Bool = var673 > var675;
        if (var676) {
            var663 = var166;
            var664 = var153;
            var665 = var188;
            var666 = var175;
        }
        if (var665 < var663) {
            var var677: Int = var663;
            var663 = var665;
            var665 = var677;
            var var678: Int = var664;
            var664 = var666;
            var666 = var678;
        }
        var var679: Int = var665 - var663;
        var var680: Int = var666 - var664;
        var var684T: Int = (var680 < 0 ? -var680 : var680);
        var var684: Int = Math.floor(var684T);
        var var688: Int = Math.floor(var679 / 2.0);
        var var689: Int = var664;
        var var690: Int = (var664 < var666 ? 1 : -1);
        var var691: Bool = true;
        if (var676) {
            for (var695 in var663...(var665 + 1)) {
                if (!var61(var689, var695)) {
                    var691 = false;
                    break;
                }
                var var698: Int;
                var698 = var688 - var684;
                var688 = var698;
                if (var698 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        } else {
            for (var705 in var663...(var665 + 1)) {
                if (!var61(var705, var689)) {
                    var691 = false;
                    break;
                }
                var var708: Int;
                var708 = var688 - var684;
                var688 = var708;
                if (var708 < 0) {
                    var689 += var690;
                    var688 += var679;
                }
            }
        }
        return var691;
        }
        return false;
    }

    public function scream(): Void {
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_amazon_t_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088) && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.teleJump.updateJump();
        }
        if (!this.cd.fastCheck.exists(1061158912) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this._level.game.hasCinematic() && !this.playingDeathAnim && !this.playingPotionAnim) {
            if (this.needResetFromPos) {
                this.teleJump.jumpData.jumpFrom.x = (this.cx + this.xr) * 24.0;
                this.teleJump.jumpData.jumpFrom.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this.needResetFromPos = false;
            }
            this.teleJump.updateJump();
        } else {
            this.needResetFromPos = true;
            if (super.inBossRoom() && !this.acrossBossRoomAirShootForced) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(73400320);
            } else {
                if (!this.cd.fastCheck.exists(1061158912) && !this.playingDeathAnim && !this.playingPotionAnim) {
                    this.teleJump.updateJump();
                }
            }
        }
        if (!this.get_avoidLookTowardHero()) {
            var gameHero: en.Hero = this._level.game.hero;
            var var78: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var91: Int = (var78 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var91) {
                this.onDirChange(var91);
            }
            this.dir = var91;
        }
        this.updateShootFxLocations();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1738539008) && !this.cd._hasSetF(597688320, 0.03 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
        if (this.cd.fastCheck.exists(2097152)) {
            this.checkDiveAttackHit();
        }
        var gameHero: en.Hero = this._level.game.hero;
        var var73: Float;
        if (gameHero == null) {
            var73 = 99999.0;
        } else {
            var var74: Float;
            if (gameHero == null) {
                var74 = 99999.0;
            } else {
                var var81: Float;
                var81 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var94: Float;
                var94 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var74 = var81 * var81 + var94 * var94;
            }
            var73 = Math.sqrt(var74);
        }
        var distToHero: Float = Math.abs(var73);
        if (distToHero > 40.0 && this.didIntroduce && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" && !this.forcedTp && !this.cd.fastCheck.exists(1061158912) && !this.manager.noChase && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(1048576000) && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic()) {
            this.forcedTp = true;
            this.teleJump.interrupt();
            var oldSkill: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    }

    public override function destroy(): Void {
        this.amazonTargetFxBig = null;
        this.amazonTargetFxMedium = null;
        this.amazonTargetFxLittle = null;
        super.destroy();
    }

    public function getSpotPosition(): { var x: Int; var y: Int; } {
        if (super.inBossRoom()) {
            var targetSpotMarker: Marker = (this.bossRoomJumpAway ? this.acrossBossRoomAirShootStartSpot : this.acrossBossRoomAirShootTargetSpot);
            if (targetSpotMarker != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var var9: Room;
                if (gameHero._level == null) {
                    var9 = null;
                } else {
                    var var11: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    var9 = var11.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var var68: Int;
                var68 = var9.x + targetSpotMarker.cx;
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
                this.currentSpot = new tool.CPoint(var68, (gameHero2._level == null ? null : (gameHero2._level == null ? null : gameHero2._level.map).getRoomAt(gameHero2.cx, gameHero2.cy)).y + targetSpotMarker.cy);
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var var82: Room;
                if (gameHero3._level == null) {
                    var82 = null;
                } else {
                    var var84: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
                    var82 = var84.getRoomAt(gameHero3.cx, gameHero3.cy);
                }
                var var90: Int;
                var90 = var82.x + targetSpotMarker.cx;
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                return { x: var90, y: (gameHero4._level == null ? null : (gameHero4._level == null ? null : gameHero4._level.map).getRoomAt(gameHero4.cx, gameHero4.cy)).y + targetSpotMarker.cy };
            }
        }
        var minPreferredDistance: Int = 6;
        var maxPreferredDistance: Int = 12;
        var maxPreferredUpDist: Int = 6;
        var heroOnTrajectoryCheckWidth: Int = 120;
        var bestSpotDistanceFromHero: Array<Float> = (untyped [999.0]);
        var bestSpotDistanceUpFromHero: Array<Float> = (untyped [999.0]);
        var bestSpotIndex: Array<Int> = (untyped [-1]);
        var bestSpotHasHeroOnTrajectory: Bool = true;
        var oldSpot: tool.CPoint = this.currentSpot;
        var checkHeroDistToSpot: Float;
        var checkHeroDistUpToSpot: Array<Float> = (untyped [0.0]);
        var checkSpotHasHeroOnTrajectory: Bool = true;
        var checkLine: { var angle: Float; var centerX: Float; var centerY: Float; } = null;
        var isInIdealRange: ((Float) -> Bool) = function(rtLiftedArg0: Float): Bool {
            return rtLiftedArg0 >= minPreferredDistance && rtLiftedArg0 <= maxPreferredDistance;
        };
        for (i in 0...(this.spawnSpots.length)) {
            var checkSpot: tool.CPoint;
            checkSpot = this.spawnSpots[i];
            if (oldSpot.cx == checkSpot.cx && oldSpot.cy == checkSpot.cy) {
                continue;
            }
            var gameHero5: en.Hero;
            gameHero5 = this._level.game.hero;
            var cx2: Int;
            cx2 = gameHero5.cx;
            var cx3: Float;
            cx3 = gameHero5.cx;
            var xr2: Float;
            xr2 = gameHero5.xr;
            var var140: Float;
            var140 = cx3 + gameHero5.xr;
            var cy2: Int;
            cy2 = gameHero5.cy;
            var cy3: Float;
            cy3 = gameHero5.cy;
            var yr2: Float;
            yr2 = gameHero5.yr;
            var var143: Float;
            var143 = cy3 + gameHero5.yr;
            var hei2: Float;
            hei2 = gameHero5.hei;
            var var146: Float;
            var146 = var143 - 0.020833333333333332 * gameHero5.hei;
            var var150: Float;
            var150 = checkSpot.cx + 0.5;
            var var153: Float;
            var153 = checkSpot.cy + 0.5;
            checkHeroDistToSpot = Math.sqrt((var140 - var150) * (var140 - var150) + (var146 - var153) * (var146 - var153));
            var selectSpot: (Void -> Void);
            selectSpot = () -> {
        var var1: Array<Float> = bestSpotDistanceFromHero;
        var1[0] = checkHeroDistToSpot;
        var var7: Array<Int> = bestSpotIndex;
        var7[0] = i;
        this.currentSpot = checkSpot;
        var var19: Array<Float> = bestSpotDistanceUpFromHero;
        var19[0] = checkHeroDistUpToSpot[0];
        return;
    };
            if (bestSpotIndex[0] == -1) {
                selectSpot();
            } else {
                if (isInIdealRange(bestSpotDistanceFromHero[0])) {
                    if (isInIdealRange(checkHeroDistToSpot)) {
                        var ang: Float;
                        ang = Math.atan2(this.cy - 1 - (checkSpot.cy - 1), this.cx - checkSpot.cx);
                        checkLine = { centerX: this.cx, centerY: this.cy - 1, angle: ang };
                        var gameHero6: en.Hero;
                        gameHero6 = this._level.game.hero;
                        var var199: Float;
                        var199 = (gameHero6.cx + gameHero6.xr) * 24.0;
                        var gameHero7: en.Hero;
                        gameHero7 = this._level.game.hero;
                        var var210: Float;
                        var210 = (gameHero7.cy + gameHero7.yr) * 24.0 - gameHero7.hei * 0.5;
                        var checkLineCenterX: Float;
                        checkLineCenterX = checkLine.centerX;
                        var checkLineCenterY: Float;
                        checkLineCenterY = checkLine.centerY;
                        var checkLineAngle: Float;
                        checkLineAngle = checkLine.angle;
                        var var54: Float;
                        var54 = checkLineCenterX + Math.cos(checkLineAngle);
                        var var213: Float;
                        var213 = checkLineCenterY + Math.sin(checkLineAngle);
                        var var218: Float;
                        var218 = (var199 - checkLineCenterX) * (var54 - checkLineCenterX) + (var210 - checkLineCenterY) * (var213 - checkLineCenterY);
                        var var220: Float;
                        var220 = checkLineCenterX + ((var199 - checkLineCenterX) * (var54 - checkLineCenterX) + (var210 - checkLineCenterY) * (var213 - checkLineCenterY)) * (var54 - checkLineCenterX);
                        checkSpotHasHeroOnTrajectory = Math.sqrt((var199 - var220) * (var199 - var220) + (var210 - (checkLineCenterY + var218 * (var213 - checkLineCenterY))) * (var210 - (checkLineCenterY + var218 * (var213 - checkLineCenterY)))) <= this._level.game.hero.radius + heroOnTrajectoryCheckWidth;
                        if (checkSpotHasHeroOnTrajectory == bestSpotHasHeroOnTrajectory) {
                            checkHeroDistUpToSpot[0] = -(checkSpot.cy - this._level.game.hero.cy);
                            if (maxPreferredUpDist < checkHeroDistUpToSpot[0] && bestSpotDistanceUpFromHero[0] > 0.0 && bestSpotDistanceUpFromHero[0] < maxPreferredUpDist) {
                                continue;
                            }
                            if (checkSpot.cy < this.currentSpot.cy) {
                                selectSpot();
                            }
                        } else {
                            if (bestSpotHasHeroOnTrajectory) {
                                bestSpotHasHeroOnTrajectory = false;
                                selectSpot();
                            }
                        }
                    }
                } else {
                    if (bestSpotDistanceFromHero[0] < minPreferredDistance) {
                        if (checkHeroDistToSpot < maxPreferredDistance && bestSpotDistanceFromHero[0] < checkHeroDistToSpot) {
                            selectSpot();
                        }
                    } else {
                        if (checkHeroDistToSpot < bestSpotDistanceFromHero[0]) {
                            selectSpot();
                        }
                    }
                }
            }
        }
        if (oldSpot.cx == this.currentSpot.cx && oldSpot.cy == this.currentSpot.cy) {
            return null;
        }
        return { x: this.currentSpot.cx, y: this.currentSpot.cy };
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public function getShootingTarget(): tool.CPoint {
        this.curTargetIsHero = false;
        this.curTargetEntity = null;
        var decisionIsHigh: Bool = Math.random() > 0.5;
        var gameHero: en.Hero = this._level.game.hero;
        var distSelfToHero: Float;
        if (gameHero == null) {
            distSelfToHero = 99999.0;
        } else {
            var var67: Float = (this.cx + this.xr) * 24.0;
            var var75: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var81: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var var89: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            distSelfToHero = Math.sqrt((var67 - var81) * (var67 - var81) + (var75 - var89) * (var75 - var89));
        }
        var skillRange: Null<Int> = super.getOldSkillInfos("shoot").props.range;
        var heroSafeDistanceOffset: Int = 192;
        var checkHeroSafeDist: ((Entity, Float, Bool) -> Bool) = function(rtLiftedArg0: Entity, entity: Float, distSelfToEntity: Bool): Bool {
            if (entity < distSelfToHero) {
                return true;
            }
            var distOffset: Float = entity - distSelfToHero;
            return distOffset < heroSafeDistanceOffset;
        };
        var getEntityZone: ((Entity, Int, Int, Int) -> Int) = function(entity: Entity, lowY: Int, middleY: Int, highY: Int): Int {
        var verticalDistToHero: Int = entity.cy - this._level.game.hero.cy;
        if (verticalDistToHero < highY) {
            return -2;
        }
        if (verticalDistToHero >= highY && verticalDistToHero < middleY) {
            return -1;
        }
        return (verticalDistToHero >= middleY && lowY >= verticalDistToHero ? 0 : 1);
    };
        var isFarEnough: ((Float, ?Float) -> Bool) = (distSelfToEntity, safeDist = 60.0) -> distSelfToEntity >= safeDist;
        var isAtAttackRange: ((Float, Bool) -> Bool) = (this_, distSelfToEntity) -> this_ <= (cast(skillRange, Int) : Int) * 24 * (distSelfToEntity ? 1.5 : 1.0) * (this.insideRoom() ? 1.5 : 1.0);
        var var28: Room;
        if (this._level == null) {
            var28 = null;
        } else {
            var var29: LevelMap = (this._level == null ? null : this._level.map);
            var28 = var29.getRoomAt(this.cx, this.cy);
        }
        var var110: en.Hero;
        var var112: Room;
        var var114: LevelMap;
        var var34: en.Hero;
        var var121: Room;
        var var123: LevelMap;
        var var35: Bool;
        if (var28 == null || !(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).hasMarker("Pulley", null)) {
                var110 = this._level.game.hero;
                if (var110._level == null) {
                    var112 = null;
                } else {
                    if (var110._level == null) {
                        var114 = null;
                    } else {
                        var114 = var110._level.map;
                    }
                    var112 = var114.getRoomAt(var110.cx, var110.cy);
                }
                if (var112 != null) {
                    var34 = this._level.game.hero;
                    if (var34._level == null) {
                        var121 = null;
                    } else {
                        if (var34._level == null) {
                            var123 = null;
                        } else {
                            var123 = var34._level.map;
                        }
                        var121 = var123.getRoomAt(var34.cx, var34.cy);
                    }
                    var35 = var121.hasMarker("Pulley", null);
                } else {
                    var35 = false;
                }
            } else {
                var35 = true;
            }
        if (var35) {
            var arPulley: Array<en.ltrap.Pulley> = pr.Level.inlineL41(this._level.entitiesByClass, 29422);
            var selectedClosePulley: en.ltrap.Pulley = null;
            var selectedClosePulleyMinDist: Float = 0.0;
            var selectedHighPulley: en.ltrap.Pulley = null;
            var selectedHighPulleyMinDist: Float = 0.0;
            var pulleysLowZoneY: Int = 2;
            var pulleysMediumZoneY: Int = -4;
            var pulleysHighZoneY: Int = -8;
            var maxHeroDistanceFromClosePulley: Int = 144;
            var maxHeroDistanceFromHighPulley: Int = 288;
            for (pulley in arPulley) {
                if (pulley.triggered) {
                    continue;
                }
                var pulleyPressurePlate: en.inter.PulleyAttachPoint = pulley.triggerPlate;
                var distSelfToPulley: Float;
                if (pulleyPressurePlate == null) {
                    distSelfToPulley = 99999.0;
                } else {
                    var var139: Float = (this.cx + this.xr) * 24.0;
                    var var149: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var155: Float = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                    var var163: Float = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                    distSelfToPulley = Math.sqrt((var139 - var155) * (var139 - var155) + (var149 - var163) * (var149 - var163));
                }
            if (!isAtAttackRange(distSelfToPulley, true)) continue;
            if (!isFarEnough(distSelfToPulley)) continue;
                var zone = getEntityZone(pulleyPressurePlate, pulleysLowZoneY, pulleysMediumZoneY, pulleysHighZoneY);
            if (zone < -1 || zone > 0) continue;
                    var safeDistFromHero = checkHeroSafeDist(pulleyPressurePlate, distSelfToPulley, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
            switch (zone) {
            case -1:
                        var gameHero2: en.Hero = this._level.game.hero;
                        var distHeroToPulley: Float;
                        if (pulleyPressurePlate == null) {
                            distHeroToPulley = 99999.0;
                        } else {
                            var var188: Float = (gameHero2.cx + gameHero2.xr) * 24.0;
                            var var198: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                            var var204: Float = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                            var var214: Float = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                            distHeroToPulley = Math.sqrt((var188 - var204) * (var188 - var204) + (var198 - var214) * (var198 - var214));
                        }
                        if (distHeroToPulley < maxHeroDistanceFromHighPulley && (distHeroToPulley < selectedHighPulleyMinDist || selectedHighPulley == null)) {
                            selectedHighPulley = pulley;
                        }
            case 0:
                        var gameHero3: en.Hero = this._level.game.hero;
                        var var233: Float = (gameHero3.cx + gameHero3.xr) * 24.0 - pulley.get_ballCenterX();
                        var lateralDistHeroToPulley: Float = (var233 < 0.0 ? -var233 : var233);
                        if (lateralDistHeroToPulley < maxHeroDistanceFromClosePulley && (lateralDistHeroToPulley < selectedClosePulleyMinDist || selectedClosePulley == null)) {
                            selectedClosePulley = pulley;
                        }
            }
            }
            var pickedPulley: en.ltrap.Pulley = null;
            if (selectedClosePulley != null && selectedHighPulley != null) {
                var var49: en.ltrap.Pulley = (decisionIsHigh ? selectedHighPulley : selectedClosePulley);
                pickedPulley = var49;
            } else {
                if (selectedClosePulley != null) {
                    pickedPulley = selectedClosePulley;
                } else {
                    if (selectedHighPulley != null) {
                        pickedPulley = selectedHighPulley;
                    }
                }
            }
            if (pickedPulley != null) {
                this.curTargetEntity = pickedPulley.triggerPlate;
                var targetPoint: tool.CPoint = new tool.CPoint(pickedPulley.triggerPlate.cx, pickedPulley.triggerPlate.cy);
                return targetPoint;
            }
        }
        var var241: Room;
        if (this._level == null) {
            var241 = null;
        } else {
            var var243: LevelMap = (this._level == null ? null : this._level.map);
            var241 = var243.getRoomAt(this.cx, this.cy);
        }
        var var259: en.Hero;
        var var261: Room;
        var var263: LevelMap;
        var var269: en.Hero;
        var var271: Room;
        var var273: LevelMap;
        var var56: Bool;
        if (var241 == null || !(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).hasMarker("Barrel", null)) {
                var259 = this._level.game.hero;
                if (var259._level == null) {
                    var261 = null;
                } else {
                    if (var259._level == null) {
                        var263 = null;
                    } else {
                        var263 = var259._level.map;
                    }
                    var261 = var263.getRoomAt(var259.cx, var259.cy);
                }
                if (var261 != null) {
                    var269 = this._level.game.hero;
                    if (var269._level == null) {
                        var271 = null;
                    } else {
                        if (var269._level == null) {
                            var273 = null;
                        } else {
                            var273 = var269._level.map;
                        }
                        var271 = var273.getRoomAt(var269.cx, var269.cy);
                    }
                    var56 = var271.hasMarker("Barrel", null);
                } else {
                    var56 = false;
                }
            } else {
                var56 = true;
            }
        if (var56) {
            var arBarrel: Array<en.inter.ExplosiveBarrel> = pr.Level.inlineL41(this._level.entitiesByClass, 51275);
            var selectedCloseBarrel: en.inter.ExplosiveBarrel = null;
            var selectedCloseBarrelMinDist: Float = 0.0;
            var selectedHighBarrel: en.inter.ExplosiveBarrel = null;
            var selectedHighBarrelMinDist: Float = 0.0;
            var barrelsLowZoneY: Int = 2;
            var barrelsMediumZoneY: Int = -4;
            var barrelsHighZoneY: Int = -8;
            var maxHeroDistanceFromCloseBarrel: Int = 144;
            var maxHeroDistanceFromHighBarrel: Int = 288;
            for (barrel in arBarrel) {
                var distSelfToBarrel: Float;
                if (barrel == null) {
                    distSelfToBarrel = 99999.0;
                } else {
                    var var294: Float = (this.cx + this.xr) * 24.0;
                    var var304: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var310: Float = (barrel.cx + barrel.xr) * 24.0;
                    var var320: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                    distSelfToBarrel = Math.sqrt((var294 - var310) * (var294 - var310) + (var304 - var320) * (var304 - var320));
                }
            if (!isAtAttackRange(distSelfToBarrel, true)) continue;
            if (!isFarEnough(distSelfToBarrel)) continue;
                var zone = getEntityZone(barrel, barrelsLowZoneY, barrelsMediumZoneY, barrelsHighZoneY);
            if (zone < -1 || zone > 0) continue;
                    var safeDistFromHero = checkHeroSafeDist(barrel, distSelfToBarrel, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
                    var gameHero4: en.Hero = this._level.game.hero;
                    var distHeroToBarrel: Float;
                    if (barrel == null) {
                        distHeroToBarrel = 99999.0;
                    } else {
                        var var346: Float = (gameHero4.cx + gameHero4.xr) * 24.0;
                        var var356: Float = (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5;
                        var var362: Float = (barrel.cx + barrel.xr) * 24.0;
                        var var372: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                        distHeroToBarrel = Math.sqrt((var346 - var362) * (var346 - var362) + (var356 - var372) * (var356 - var372));
                    }
                    var heroMaxDistToBarrel: Int = (zone == 0 ? maxHeroDistanceFromCloseBarrel : maxHeroDistanceFromHighBarrel);
                    if (heroMaxDistToBarrel < distHeroToBarrel) {
                        continue;
                    }
            switch (zone) {
            case -1:
                if (distHeroToBarrel < selectedHighBarrelMinDist || selectedHighBarrel == null) selectedHighBarrel = barrel;
            case 0:
                if (distHeroToBarrel < selectedCloseBarrelMinDist || selectedCloseBarrel == null) selectedCloseBarrel = barrel;
            }
            }
            var pickedBarrel: Entity = null;
            if (selectedCloseBarrel != null && selectedHighBarrel != null) {
                var var62: Entity = (decisionIsHigh ? selectedHighBarrel : selectedCloseBarrel);
                pickedBarrel = var62;
            } else {
                if (selectedCloseBarrel != null) {
                    pickedBarrel = selectedCloseBarrel;
                } else {
                    if (selectedHighBarrel != null) {
                        pickedBarrel = selectedHighBarrel;
                    }
                }
            }
            if (pickedBarrel != null) {
                this.curTargetEntity = pickedBarrel;
                return new tool.CPoint(pickedBarrel.cx, pickedBarrel.cy);
            }
        }
        if (isAtAttackRange(distSelfToHero, false)) {
            this.curTargetIsHero = true;
            this.curTargetEntity = this._level.game.hero;
            return new tool.CPoint(this.curTargetEntity.cx, this.curTargetEntity.cy - 1);
        }
        return null;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function behaviourAi(): Void {
        if (this.didIntroduce) {
            if (this.manager.activeAmazon.length == 1) {
                this.behaviourAloneBossFight();
            } else {
                this.defaultBehaviour();
            }
        }
    }

    public function behaviourAloneBossFight(): Void {
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !super.insideRoom() && !this.cd.fastCheck.exists(1056964608) && !this.cd.fastCheck.exists(-1744830464)) {
            super.tpInsideBossRoom(0.1);
            return;
        }
        if (this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1734344704)) {
            var anim: AnimManager = this.spr.get_anim();
            var var38: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (var38 != "stun") {
                this.spr.get_anim().play("stun", null, null).stopOnLastFrame();
            }
        }
        this.defaultBehaviour(true);
    }

    public function defaultBehaviour(aloneInBossRoom: Bool = false): Void {
        var var12: Bool;
        if (this.aTarget != null && !super.inBossRoom()) {
            if (this.aTarget.cy > this.cy) {
                var aTargetCx: Float = this.aTarget.cx;
                var var9: Float = this.aTarget.cy;
                var cx2: Float = this.cx;
                var var11: Float = this.cy;
                var12 = Math.sqrt((aTargetCx - cx2) * (aTargetCx - cx2) + (var9 - var11) * (var9 - var11)) < 8.0;
            } else {
                var12 = true;
            }
        } else {
            var12 = false;
        }
        if (var12 && !this.cd.fastCheck.exists(-1732247552) && (this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(1048576000))) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1744830464);
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1746927616);
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(1048576000);
        }
        if (super.inBossRoom() && !super.insideRoom()) {
            return;
        }
        if (this.didIntroduce == false || this.cd.fastCheck.exists(1042284544) && !this.acrossBossRoomAirShootForced || this._level.game.hasCinematic() || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(1048576000)) {
            return;
        }
        if (this.aTarget == null || this.nemesisTarget == null) {
            super.setNemesisTarget(pr.Game.ME.hero);
        }
        var bossFightForcedTelejump: Bool = this.acrossBossRoomAirShootForced || this.bossRoomJumpAway;
        var var210: Bool;
        if (super.inBossRoom() && !this.manager.noChase && !super.hasSkillCharging() && Math.abs((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) - this.cy) > 1.0) {
                if (!this.cd.fastCheck.exists(-1742733312)) {
                    var var37: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var210 = !var37;
                } else {
                    var210 = true;
                }
        } else {
            var210 = false;
        }
        if (var210 && !bossFightForcedTelejump) {
            var cd5: tool.Cooldown = this.cd;
            cd5._unsetK(-1742733312);
            this.curTarget = new tool.CPoint(this._level.game.hero.cx, this._level.game.hero.cy);
            var oldSkill: OldSkill = super.getOldSkill("topDownShoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "topDownShoot";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            return;
        }


        var var300: Bool;
        if (this.aTarget != null && this.cd.fastCheck.exists(73400320) && !this.bossRoomJumpAway) {
            var aTarget2: Entity = this.aTarget;
            var var245: Float;
            {
            var var11: Float;
            if (aTarget2 == null) {
                var245 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var11 = 99999.0;
                } else {
                    var ctlDistance = 0.020833333333333332;
                    var var14: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var var256: Float = this.cy + this.yr - ctlDistance * this.hei - (aTarget2.cy + aTarget2.yr - ctlDistance * aTarget2.hei);
                    var11 = var14 * var14 + var256 * var256;
                }
                var245 = Math.sqrt(var11);
            }
            }
            var var298: Bool;
            if (var245 < cast(super.getOldSkillInfos("airShoot").props.range, Int) && this.isOnScreen && !this.cd.fastCheck.exists(-1742733312) && Math.abs(this.cy - this.aTarget.cy) <= 8.0) {
                var aTarget3: Entity = this.aTarget;
                var var11: Float;
                if (aTarget3 == null) {
                    var11 = 99999.0;
                } else {
                    var var278: Float;
                    if (aTarget3 == null) {
                        var278 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var var284: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var var16: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                        var278 = var284 * var284 + var16 * var16;
                    }
                    var11 = Math.sqrt(var278);
                }
                var298 = var11 > 3.0;
            } else {
                var298 = false;
            }
            var300 = var298 || this.acrossBossRoomAirShootForced;
        } else {
            var300 = false;
        }
        if (var300) {
            var gameHero: en.Hero = this._level.game.hero;
            var var307: Float = this.get_shootStartX() / 24.0;
            var var11: Float = this.get_shootStartY() / 24.0;
            var var312: Float = gameHero.cx + gameHero.xr;
            var var14: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var var317: Float = var307 + 0.5;
            var ctlY = var11 + 0.5;
            var distToHero: Float = Math.sqrt((var312 - var317) * (var312 - var317) + (var14 - ctlY) * (var14 - ctlY));
            if (super.inBossRoom() || cast(super.getOldSkillInfos("airShoot").props.triggerDelay, Float) < distToHero) {
                this.curTarget = this.getShootingTarget();
                if (this.curTarget != null && !super.isChargingSkill("airShoot")) {
                    var oldSkill2: OldSkill = super.getOldSkill("airShoot");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "airShoot";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    return;
                }
            }
        }
        var var415: Bool;
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" || bossFightForcedTelejump) {
            var415 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var415 = false;
        }
        var var58: Bool;
        if (var415 && this.aTarget != null && !this.cd.fastCheck.exists(73400320)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var429: Float = gameHero2.cy + gameHero2.yr - (this.cy + this.yr);
            var58 = (var429 < 0.0 ? -var429 : var429) > 4.0 || this.targetedShootRowCounter >= this.targetedShootMaxRow || bossFightForcedTelejump;
        } else {
            var58 = false;
        }
        if (var58 && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && !this.cd.fastCheck.exists(1044381696) && this.teleJump.isReady() && !super.hasSkillCharging()) {
            this.startHolding = false;
            this.teleJump.prepare(null);
            return;
        }
        var var60: Bool;
        if (aloneInBossRoom) {
            var60 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var60 = false;
        }
        if (var60 && this.aTarget != null && !super.hasSkillCharging() && this.nextIsTpOnTopOfHero && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.nextIsTpOnTopOfHero = false;
            var oldSkill3: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
        var var61: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var61 && this.aTarget != null && !this.manager.noChase && !super.moveBlocked() && this.isOnScreen && super.canBeDetected() && !super.hasSkillCharging() && !this.cd.fastCheck.exists(1044381696) && !this.cd.fastCheck.exists(1046478848) && !this.cd.fastCheck.exists(-1742733312) && !bossFightForcedTelejump) {
            this.curTarget = this.getShootingTarget();
            if (this.curTarget != null) {
                var oldSkill4: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                if (aloneInBossRoom) {
                    this.nextIsTpOnTopOfHero = true;
                }
                return;
            }
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var var20: Bool;
        if (this.life > 0 && super.inBossRoom() && !this.bossRoomJumpAway && !this.acrossBossRoomAirShootForced && !this.acrossBossRoomAirShootPlayed) {
            if (this._level != null) {
                var var7: LevelMap;
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    var var48: LevelMap;
                    if (this._level == null) {
                        var48 = null;
                    } else {
                        var48 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var52: Int;
                    var52 = this.cy + 1;
                    var var76: LevelMap;
                    var var78: Int;
                    var var79: Int;
                    if ((var48.hasColl(cx2, var52)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var76 = null;
                            } else {
                                var76 = this._level.map;
                            }
                            var78 = this.cx;
                            var79 = this.cy;
                            var20 = var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei && var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.bossRoomHitCount += a.inflictedDmg;
            if (this.manager.inFightAmazon == 1 && this.bossRoomHitCount >= this.bossRoomHitBeforeJump) {
                this.bossRoomJumpAway = true;
                this.bossRoomHitCount = 0;
                var leftMarker: Marker;
                leftMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootLeft");
                var rightMarker: Marker;
                rightMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootRight");
                var var112: Float;
                var112 = this.cx + this.xr;
                var var118: Float;
                var118 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var126: Float;
                var126 = this.manager.currentHeroRoom.x + leftMarker.cx + 0.5;
                var var133: Float;
                var133 = this.manager.currentHeroRoom.y + leftMarker.cy + 0.5;
                var var139: Float;
                var139 = Math.sqrt((var112 - var126) * (var112 - var126) + (var118 - var133) * (var118 - var133));
                var var143: Float;
                var143 = this.cx + this.xr;
                var var149: Float;
                var149 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var157: Float;
                var157 = this.manager.currentHeroRoom.x + rightMarker.cx + 0.5;
                var var164: Float;
                var164 = this.manager.currentHeroRoom.y + rightMarker.cy + 0.5;
                var pickLeft: Bool;
                pickLeft = var139 < Math.sqrt((var143 - var157) * (var143 - var157) + (var149 - var164) * (var149 - var164));
                var var32: Marker;
                if (pickLeft) {
                    var32 = leftMarker;
                } else {
                    var32 = rightMarker;
                }
                this.acrossBossRoomAirShootStartSpot = var32;
                var var170: Marker;
                if (pickLeft) {
                    var170 = rightMarker;
                } else {
                    var170 = leftMarker;
                }
                this.acrossBossRoomAirShootTargetSpot = var170;
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.tryToPreventDeathBool = true;
        this.life = 1;
        super.lockAiS(99999.0);
        this._level.viewport.track(this, null);
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var teleportSkill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        this.teleJump.interrupt();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1044381696);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1046478848);
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        super.setAffectS(27, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectS(76, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        if (this.inSecondBossFight) {
            var var111: Bool;
            if (this.manager.amazonSurvival != null) {
                var managerAmazonSurvival3: en.mob.AmazonSurvival = this.manager.amazonSurvival;
                var111 = managerAmazonSurvival3.life > 0 && !managerAmazonSurvival3.destroyed;
            } else {
                var111 = false;
            }
            if (var111 && !this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                var gameHero: en.Hero = this._level.game.hero;
                var var38: Room;
                if (gameHero._level == null) {
                    var38 = null;
                } else {
                    var var40: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    var38 = var40.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var markerBehindDoor: Marker = var38.getMarker("CustomSpot", "behindDoor");
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                var markerBehindDoorCx: Int = markerBehindDoor.cx;
                var var131: Room;
                if (this._level == null) {
                    var131 = null;
                } else {
                    var var133: LevelMap = (this._level == null ? null : this._level.map);
                    var131 = var133.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cx = markerBehindDoorCx + var131.x;
                var markerBehindDoorCy: Int = markerBehindDoor.cy;
                var var44: Room;
                if (this._level == null) {
                    var44 = null;
                } else {
                    var var142: LevelMap = (this._level == null ? null : this._level.map);
                    var44 = var142.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cy = markerBehindDoorCy + var44.y;
                var cd4: tool.Cooldown = this.cd;
                cd4._setF(-1732247552, 3.0 * this.cd.baseFps, false);
                var cd5: tool.Cooldown = this.cd;
                cd5._setF(-1746927616, 99999.0 * this.cd.baseFps, false);
                var cd6: tool.Cooldown = this.cd;
                cd6._setF(-1744830464, 99999.0 * this.cd.baseFps, false);
                super.interruptSkills();
                this.unlockAi();
                var oldSkill2: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).resetCoolDown();
                var oldSkill3: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this._level.viewport.track(this._level.game.hero, null);
                this.inSecondBossFight = false;
                this.tryToPreventDeathBool = false;
                this.spr.get_anim().play("weak", null, null).loop(null);
                return false;
            }
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        if (this.inSecondBossFight) {
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(-1744830464, 99999.0 * this.cd.baseFps, false);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tpAwayFromHeroBool = false; }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                if (Std.is(this.manager.activeAmazon[0].amazon, en.mob.AmazonTactic)) {
                    gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null); }, 0, null);
                    gc.cm.__add(function(): Void { this.startPotionAnim(); }, 0, null);
                    gc.cm.__add(function(): Void { this.gravity = 0.065; }, 0, null);
                    gc.cm.__add(__anon_27242, 800, null);
                }
            }
            gc.cm.__add(function(): Void { this.drinkPotion(cast 0); }, 0, null);
            gc.cm.__add(__anon_27244, 400, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            }
            if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null) {
                if (this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.drinkPotion(); }, 0, null);
                    if (this.inSecondBossFight) {
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.secondBossFightPotionTaken = true; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.inSecondBossFight = false; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.tpAwayFromHeroBool = false; }, 0, null);
                    }
                }
                var amazonSurvivalCx: Float = this.manager.amazonSurvival.cx;
                var amazonSurvivalCy: Float = this.manager.amazonSurvival.cy;
                var cx2: Float = this.cx;
                var cy2: Float = this.cy;
                if (Math.sqrt((amazonSurvivalCx - cx2) * (amazonSurvivalCx - cx2) + (amazonSurvivalCy - cy2) * (amazonSurvivalCy - cy2)) > 16.0) {
                    gc.cm.__add(function(): Void { this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null); }, 0, null);
                } else {
                    gc.cm.__add(function() {
        var managerAmazonSurvival: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        var managerAmazonSurvival2: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        this._level.viewport.goTo(((managerAmazonSurvival.cx + managerAmazonSurvival.xr) * 24.0 + (this.cx + this.xr) * 24.0) / 2.0, ((managerAmazonSurvival2.cy + managerAmazonSurvival2.yr) * 24.0 - managerAmazonSurvival2.hei * 0.5 + ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / 2.0, null);
    }, 0, null);
                }
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(__anon_27253, 500, null);
            }
            gc.cm.__add(__anon_27254, 1000, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.endBossFight(0.1); }, 0, null);
                gc.cm.__add(function(): Void { this.inFirstBossFight = false; }, 0, null);
                if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null && this.manager.amazonSurvival.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.interruptSkills(); }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.unlockAi(); }, 0, null);
                    gc.cm.__add(function() {
        var amazonSurvivalCd: tool.Cooldown = this.manager.amazonSurvival.cd;
        amazonSurvivalCd._unsetK(-1746927616);
    }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.endBossFight(0.1); }, 0, null);
                }
            }
            gc.cm.__add(function(): Void { this.manager.fireScroll = false; }, 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var managerCd: tool.Cooldown = this.manager.cd;
        managerCd._setF(-1723858944, 3.0 * this.manager.cd.baseFps, false);
    }, 0, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            }
            gc.cm.__add(__anon_27264, 500, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
            }
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function() {
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(rpZoom: Dynamic): Void { viewport2.set_zoom(cast(rpZoom, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { this.unlockAi(); }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
            gc.cm.__add(function(): Void { this.endPotionAnim(); }, 0, null);
        } else {
            gc.cm.__add(function(): Void { this.startDeathAnim(); }, 0, null);
            gc.cm.__add(function(): Void { this.gravity = 0.065; }, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(-1738539008);
    }, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(2097152);
    }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                gc.cm.__add(function(): Void {
                    this.spr.get_anim().play("death", null, null).onEnd(() -> gc.cm.signal("deathAnim")).stopOnLastFrame();
                }, 0, null);
                gc.cm.__add(__anon_27280, 0, "deathAnim");
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            } else {
                gc.cm.__add(function(): Void { this.checkForBossRushEnrage(); }, 0, null);
                gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null).stopOnLastFrame(); }, 0, null);
                gc.cm.__add(__anon_27287, 1300, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            }
            gc.cm.__add(__anon_27292, 350, null);
            gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
            gc.cm.__add(function(): Void { this.kill(); }, 0, null);
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        }
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        if (this._level.game.hero != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._setF(1809842176, this._level.game.hero.cd.baseFps, false);
        }
    }

    public override function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("ServanteB", "bossRushHard", null);
        if (bossRushProps.mul != null) {
            this.tacticBossRushModifiers.shootChargeMultiplier = cast(bossRushProps.mul, Float);
        }
        if (bossRushProps.delay != null) {
            this.tacticBossRushModifiers.shootChargeTriggerDelay = cast(bossRushProps.delay, Float);
        }
        if (bossRushProps.max != null) {
            this.tacticBossRushModifiers.airShootArrowCount = Std.int(cast(bossRushProps.max, Float));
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

    public override function getCLID(): Int {
        return en.mob.AmazonTactic.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
        var v: { var airShootArrowCount: Int; var shootChargeMultiplier: Float; var shootChargeTriggerDelay: Float; } = this.tacticBossRushModifiers;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            var var22: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var22;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var22);
                @:privateAccess out5.pos += 4;
            }
            var vAirShootArrowCount: Int = v.airShootArrowCount;
            if (vAirShootArrowCount >= 0 && vAirShootArrowCount < 128) {
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out6.b);
                var pos5: Int;
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = vAirShootArrowCount;
            } else {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), vAirShootArrowCount);
                @:privateAccess out8.pos += 4;
            }
            var vShootChargeMultiplier: Float = v.shootChargeMultiplier;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vShootChargeMultiplier);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vShootChargeMultiplier);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vShootChargeTriggerDelay: Float = v.shootChargeTriggerDelay;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            if ((@:privateAccess out10.pos) & 3 == 0) {
                (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), vShootChargeTriggerDelay);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vShootChargeTriggerDelay);
                ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out10.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("tacticBossRushModifiers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "airShootArrowCount", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "shootChargeMultiplier", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "shootChargeTriggerDelay", opt: false, type: hxbit.PropTypeDesc.PFloat }]));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AmazonTactic.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.teleportPhase = false;
        this.forcedTp = false;
        this.currentSpot = new tool.CPoint(0, 0);
        this.spawnSpots = ([] : Array<tool.CPoint>);
        this.tryToPreventDeathBool = false;
        this.startHolding = false;
        this.airShoot = false;
        this.airShootIsDownAnim = false;
        this.curTargetIsHero = false;
        this.needResetFromPos = false;
        this.nextIsTpOnTopOfHero = false;
        this.targetedShootWidth = 2.0;
        this.amazonTargetMediumScale = 0.7;
        this.amazonTargetMediumAlpha = 0.7;
        this.amazonTargetMediumDist = -42;
        this.amazonTargetLittleScale = 0.5;
        this.amazonTargetLittleAlpha = 0.5;
        this.amazonTargetLittleDist = -72;
        this.secondBossFightPotionTaken = false;
        this.isChargingTargetedShoot = false;
        this.targetedShootRowCounter = 0;
        this.targetedShootMaxRow = 0;
        this.acrossBossRoomAirShootChance = 0.0;
        this.acrossBossRoomAirShootVertical = false;
        this.acrossBossRoomAirShootStartSpot = null;
        this.acrossBossRoomAirShootTargetSpot = null;
        this.acrossBossRoomAirShootForced = false;
        this.acrossBossRoomAirShootForcedFromTp = false;
        this.acrossBossRoomAirShootPlayed = false;
        this.telejumping = false;
        this.bossRoomHitBeforeJump = 0;
        this.bossRoomHitCount = 0;
        this.bossRoomJumpAway = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var var19: Int = __ctx.input.get(__ctx.inPos++);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var19;
        if (var19 == 0) {
            this.tacticBossRushModifiers = null;
        } else {
            fbits--;
            var airShootArrowCount: Int = __ctx.input.get(__ctx.inPos++);
            if (airShootArrowCount == 128) {
                airShootArrowCount = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var shootChargeMultiplier: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var shootChargeTriggerDelay: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.tacticBossRushModifiers = { airShootArrowCount: airShootArrowCount, shootChargeMultiplier: shootChargeMultiplier, shootChargeTriggerDelay: shootChargeTriggerDelay };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonTactic.__eclids;
    }

    public static function __anon_27208(inf: __ClosureCtx_12108): Void {
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).needResetFromPos = true;
        var var10: Fx;
        var var48: Float;
        var var61: Float;
        var var65: Float;
        var var72: Int;
        var var75: Float;
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool) {
            if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).fledChase) {
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
                var10 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
                var48 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
                var61 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var65 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
                var72 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
                var75 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var10.entityTeleport(var48 * 24.0, var61, var65, var72 - var75, 16612096);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool = false;
            } else {
                var fx2: Fx;
                fx2 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
                var var97: Float;
                var97 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
                var var112: Float;
                var112 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                var var118: Float;
                var118 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
                var var125: Int;
                var125 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
                var var130: Float;
                var130 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
                fx2.entityTeleport(var97 * 24.0, var112, var118, var125 - var130, 16612096);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
                (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
            }
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
            var10 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; })._level.fx;
            var48 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
            var61 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
            var65 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24;
            var72 = ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy + 1) * 24;
            var75 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).hei * 0.5;
            var10.entityTeleport(var48 * 24.0, var61, var65, var72 - var75, 16612096);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy, null, null);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpAwayFromHeroBool = false;
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.interrupt();
        var teleJump2: tool.skill.mobSkill.TeleJump = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump;
        if (teleJump2.jumpData != null) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.jumpData.jumpFrom = new tool.FPoint((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy * 24);
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleJump.jumpData.jumpTo = new tool.FPoint((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cx * 24, (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).teleportTo.cy * 24);
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).tpResistance(false);
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(1056964608)) {
            var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
            cd2._unsetK(1056964608);
        }
        var aTarget2: Entity = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).aTarget;
        var var201: Int;
        if (aTarget2 == null) {
            var201 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir;
        } else {
            var var207: Float = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).xr;
            var201 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var207 * 24.0 ? -1 : 1);
        }
        var var217: Int = (var201 >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir != var217) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).onDirChange(var217);
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).dir = var217;
        if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(-1746927616)) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().play("weak", null, null).loop(null);
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12108.Ctx(__param, _, _): __param; }).execAnim, null, null).onEnd(() -> (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims());
        }
        (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).bossRoomJumpAway = false;
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForcedFromTp) {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForced = false;
        } else {
            (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).acrossBossRoomAirShootForcedFromTp = false;
        }
        var var254: tool.Cooldown;
        if (!(switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).inSecondBossFight) {
            if ((switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).inThirdBossFight) {
                var254 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
                var254._unsetK(1061158912);
            }
        } else {
            var254 = (switch (inf) { case __ClosureCtx_12108.Ctx(_, _, __param): __param; }).cd;
            var254._unsetK(1061158912);
        }
    }

    public static function __anon_27214(b: Entity, entity: Entity): Void {
        var var20: Bool;
        if (entity._level != null) {
            var var4: LevelMap = (entity._level == null ? null : entity._level.map);
            if (var4 != null) {
                var var29: LevelMap = (entity._level == null ? null : entity._level.map);
                var entityCx: Int;
                entityCx = entity.cx;
                var var31: Int;
                var31 = entity.cy + 1;
                var var54: LevelMap;
                var var56: Int;
                var var57: Int;
                if (var29.hasColl(entityCx, var31)) {
                    var entityYr: Float;
                    entityYr = entity.yr;
                    var var10: LevelMap = (entity._level == null ? null : entity._level.map);
                    var groundYr: Float;
                    groundYr = var10.getGroundYr(entity.cx, entity.cy, entity.xr, entity.yr);
                    if (entityYr >= groundYr && entity.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) {
                            if (entity._level == null) {
                                var54 = null;
                            } else {
                                var54 = entity._level.map;
                            }
                            var56 = entity.cx;
                            var57 = entity.cy;
                            var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) {
                        if (entity._level == null) {
                            var54 = null;
                        } else {
                            var54 = entity._level.map;
                        }
                        var56 = entity.cx;
                        var57 = entity.cy;
                        var20 = var56 >= 0 && var56 < var54.wid && var57 >= 0 && var57 < var54.hei && var54.collisions[var56 + var57 * var54.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (!var20) {
            var var77: Float = b.dir * (0.02 + Math.random() * 0.06999999999999999);
            var var88: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
            entity.bump(var77, var88, null);
        } else {
            var var96: Float = b.dir * (0.01 + Math.random() * 0.03);
            entity.bump(var96, 0.0, null);
        }
    }

    public static function __anon_27219(arg0: __ClosureCtx_12121, inf: Float): Void {
        var execAnimId: String = '${(switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).execAnim}${((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).airShootIsDownAnim ? "_down" : "_side")}';
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).spr.get_anim().play(execAnimId, null, null);
        var anim: AnimManager = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).execAnimSpd, Float);
        }
        (switch (arg0) { case __ClosureCtx_12121.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null);
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).startHolding = false;
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx.kill();
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx.resetAnimCursor();
        (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx = null;
        if ((switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).fxId != null) {
            var shotFxId: String = '${(switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).fxId}${((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).airShootIsDownAnim ? "_down" : "_side")}';
            var fx2: Fx = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; })._level.fx;
            var sbFx2: HSpriteBatch = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).sbFx;
            var var85: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).xr;
            var var92: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).yr;
            var dir2: Int = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).dir;
            var castSpeed: Float = (switch (arg0) { case __ClosureCtx_12121.Ctx(_, _, __param): __param; }).getCastSpeed();
            (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, shotFxId, var85 * 24.0, var92 * 24.0, dir2, false, true, 90, 1.0, castSpeed);
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).power, null);
        a.onHit = function(inf: Entity, atk: Entity) {
        var atkCd: tool.Cooldown = atk.cd;
        var var20: Int = 1690304512 | ((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).__uid & 2097151);
        atkCd._setF(var20, atk.cd.baseFps, false);
    };
        var arrowCount: Int = 3;
        var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
        var var113: { var enabled: Bool; var modifiersEnabled: Bool; };
        if (bossRushModifiers2.enabled) {
            var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; } = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
            if (!bossRushModifiers3.modifiersEnabled) {
                arrowCount = 2;
            } else {
                var113 = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
                if (var113.modifiersEnabled) {
                    arrowCount = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).tacticBossRushModifiers.airShootArrowCount;
                }
            }
        } else {
            var113 = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).bossRushModifiers;
            if (var113.modifiersEnabled) {
                arrowCount = (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).tacticBossRushModifiers.airShootArrowCount;
            }
        }
        for (i in 0...arrowCount) {
            var charge: Float;
            charge = (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }).charge / (2 * arrowCount / 3.0) * i;
            (switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }).delayer.addS(null, () -> __anon_27221(__ClosureCtx_12125.Ctx((switch (arg0) { case __ClosureCtx_12121.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12121.Ctx(_, __param, _): __param; }), a)), charge);
        }
    }

    public static function __anon_27221(arg0: __ClosureCtx_12125): Void {
        if ((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).telejumping && !(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).playingDeathAnim && !(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).playingPotionAnim) {
            var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; })._level.game.hero;
            var var67: Float = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartX() / 24.0;
            var var71: Float = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartY() / 24.0;
            var var74: Float = gameHero.cx + gameHero.xr;
            var var80: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var var82: Float = var67 + 0.5;
            var distToHero: Float = Math.sqrt((var74 - var82) * (var74 - var82) + (var80 - (var71 + 0.5)) * (var80 - (var71 + 0.5)));
            if (!(switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).inBossRoom()) {
                var propsTriggerDelay: Float;
                propsTriggerDelay = cast((switch (arg0) { case __ClosureCtx_12125.Ctx(_, __param, _): __param; }).props.triggerDelay, Float);
                if (distToHero < propsTriggerDelay) {
                    return;
                }
            }
            var shootDown: Bool = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).acrossBossRoomAirShootForced && (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).acrossBossRoomAirShootVertical;
            if (shootDown) {
                (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle = -1.5707963267948966;
            } else {
                var shootStartY: Int;
                shootStartY = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartY();
                var var101: en.mob.AmazonTactic;
                var101 = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; });
                var var103: Float;
                var103 = shootStartY - var101.airShootTargetY;
                var shootStartX: Int;
                shootStartX = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootStartX();
                var var107: en.mob.AmazonTactic;
                var107 = (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; });
                var var108: Float;
                var108 = shootStartX - var107.airShootTargetX;
                (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle = Math.atan2(var103, var108);
            }
            var var112: Null<Float> = 0.5;
            if (var112 == null) {
                var112 = 1.0;
            }
            var b: en.Bullet = new en.Bullet((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_12125.Ctx(_, _, __param): __param; }), (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).angle + 3.141592653589793, var112, "smallArrow");
            b.init();
            var diffHeight: Float = 5.0;
            b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16772710, 1.0, null);
            var bSpr: HSprite = b.spr;
                        bSpr.set(null, "amazonArrow");
            b.ammoSkin = "brokenAmazonArrow";
            var var205: Null<Float> = cast 2;
            if (var205 == null) {
                var205 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16772710, 1.2 * cast(var205, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.radius = 24.0 * cast((switch (arg0) { case __ClosureCtx_12125.Ctx(_, __param, _): __param; }).props.width, Float);
            b.canHit = (inf) -> !inf.cd.fastCheck.exists(1690304512 | ((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).__uid & 2097151));
            (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; })._level.fx.shoot((switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootX(), (switch (arg0) { case __ClosureCtx_12125.Ctx(__param, _, _): __param; }).get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16772710);
            return;
        }
    }

    public static function __anon_27230(minPreferredDistance: __ClosureCtx_6337, maxPreferredDistance: Float): Bool {
        return maxPreferredDistance >= (switch (minPreferredDistance) { case __ClosureCtx_6337.Ctx(__param, _): __param; }) && maxPreferredDistance <= (switch (minPreferredDistance) { case __ClosureCtx_6337.Ctx(_, __param): __param; });
    }

    public static function __anon_27232(distSelfToHero: __ClosureCtx_12139, heroSafeDistanceOffset: Entity, entity: Float, distSelfToEntity: Bool): Bool {
        if (entity < (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(__param, _): __param; })) {
            return true;
        }
        var distOffset: Float = entity - (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(__param, _): __param; });
        return distOffset < (switch (distSelfToHero) { case __ClosureCtx_12139.Ctx(_, __param): __param; });
    }

    public static function __anon_27242(): Void {
    }

    public static function __anon_27244(): Void {
    }

    public static function __anon_27253(): Void {
    }

    public static function __anon_27254(): Void {
    }

    public static function __anon_27264(): Void {
    }

    public static function __anon_27269(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_27278(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).spr.get_anim().play("death", null, null).onEnd(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.signal("deathAnim")).stopOnLastFrame();
    }

    public static function __anon_27280(): Void {
    }

    public static function __anon_27281(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27283(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27287(): Void {
    }

    public static function __anon_27288(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_27290(gc: __ClosureCtx_12151): Void {
        (switch (gc) { case __ClosureCtx_12151.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_12151.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_27292(): Void {
    }
}
