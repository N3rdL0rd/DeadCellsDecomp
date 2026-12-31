// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Bresenham;
import libs.misc.Tweenie;

enum __ClosureCtx_12071 {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

class AmazonSurvival extends en.mob.AmazonBase {
    @:generated public static var __eclids: Array<Int> = [17814, 31269, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var isRunning: Bool;
    public var teleportPhase: Bool = false;
    public var atkType: en.mob.BallAtkType = en.mob.BallAtkType.Front;
    public var ballAttackNoPullCount: Int = 0;
    public var tryToPreventDeathBool: Bool = false;
    public var wreckingBallChain: Bool = false;
    public var needResetFromPos: Bool = false;
    public var firstBossFightPotionTaken: Bool = false;
    public var secondBossFightPotionTaken: Bool = false;
    public var chainHookRight: tool.HookChainSurvival;
    public var chainHookLeft: tool.HookChainSurvival;
    public var walking: Bool = false;
    public var ccMissedToCc2: Int = 0;
    public var ccNextIsCc2: Bool = false;
    public var ccMissedCounter: Int = 0;
    public var ccTouched: Bool = false;
    @:s public var survivalBossRushModifiers: { var ccChargeMultiplier: Float; };
    public var sbFx: HSpriteBatch;
    public var chainLeft: en.mob.AmazonSurvival.AmazonSurvivalChain;
    public var chainRight: en.mob.AmazonSurvival.AmazonSurvivalChain;
    @:s public var animTracks: haxe.ds.StringMap<haxe.ds.StringMap<Array<Int>>>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "AmazonSurvival", dmgTier, lifeTier, reveal);
        this.animTracks = cast Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Servante_tracks.json", hxd.res.Resource); }));
        super.setAffectS(27, 99999.0);
        super.setAffectS(25, 99999.0);
        super.setAffectS(5, 99999.0);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.waitTimeDesync = cast(this._infos.props.delay, Float);
        this.isAlwaysUpdated = true;
        this.hei = 72.0;
        this.radius = 16.32;
        this.isRunning = false;
        this.survivalBossRushModifiers = { ccChargeMultiplier: 1.0 };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonSurvival {
        var e: en.mob.AmazonSurvival = new en.mob.AmazonSurvival(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public override function get_shootX(): Float {
        return this.get_handRightX();
    }

    public override function get_shootY(): Float {
        return this.get_handRightY();
    }

    public function get_ballLeftTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop1");
        }
        return null;
    }

    public function get_ballRightTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Prop2");
        }
        return null;
    }

    public function get_handLeftTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 R Hand");
        }
        return null;
    }

    public function get_handRightTipTracks(): Array<Int> {
        if (this.animTracks != null) {
            return (this.animTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 L Hand");
        }
        return null;
    }

    public function get_ballLeftX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_ballLeftTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_ballLeftY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_ballLeftTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_ballRightX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_ballRightTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_ballRightY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_ballRightTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_handLeftX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handLeftTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handLeftY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handLeftTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function get_handRightX(): Float {
        if (this.spr.frameData == null) {
            return this.spr.x;
        }
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handRightTipTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handRightY(): Float {
        if (this.spr.frameData == null) {
            return this.spr.y;
        }
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handRightTipTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function init(): Void {
        this.chainLeft = new en.mob.AmazonSurvival.AmazonSurvivalChain();
        var chainLeft: en.mob.AmazonSurvival.AmazonSurvivalChain = this.chainLeft;
        var level2: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chainLeft.init(level2, this._infos.props.chainSegmentCount, this, null);
        this.chainLeft.getEndX = () -> this.get_ballLeftX();
        this.chainLeft.getEndY = () -> this.get_ballLeftY();
        this.chainLeft.getStartX = () -> this.get_handLeftX();
        this.chainLeft.getStartY = () -> this.get_handLeftY();
        this.chainRight = new en.mob.AmazonSurvival.AmazonSurvivalChain();
        var chainRight: en.mob.AmazonSurvival.AmazonSurvivalChain = this.chainRight;
        var level3: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chainRight.init(level3, this._infos.props.chainSegmentCount, this, null);
        this.chainRight.getEndX = () -> this.get_ballRightX();
        this.chainRight.getEndY = () -> this.get_ballRightY();
        this.chainRight.getStartX = () -> this.get_handRightX();
        this.chainRight.getStartY = () -> this.get_handRightY();
        this.chainHookRight = new tool.HookChainSurvival(this, "servanteChain", "ServanteBall", 312.0, () -> (pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<Entity>), "right");
        this.chainHookLeft = new tool.HookChainSurvival(this, "servanteChain", "ServanteBall", 312.0, () -> (pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<Entity>), "left");
        super.init();
    }

    public override function registerToManager(): Void {
        this.manager.amazonSurvival = this;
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
        var get2: SpriteLib = Assets.lib.get("atlas/Servante.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Servante0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Servante", "default", null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        if (!this.hasSkillCharging()) {
            return !this.cd.fastCheck.exists(-1698693120);
        }
        return false;
    });
        this.spr.get_anim().registerTransition("land", "walk", "rise", null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "checkMissedCc":
                if (!this.ccTouched) {
                    this.ccMissedCounter++;
                    if (this.ccMissedCounter >= this.ccMissedToCc2) {
                        this.ccNextIsCc2 = true;
                    }
                }
            case "pullbackEnd":
                var flag: Bool;
                if (this._level != null) {
                    var map: LevelMap = (this._level == null ? null : this._level.map);
                    if (map != null) {
                        var map2: LevelMap = (this._level == null ? null : this._level.map);
                        var cx2: Int;
                        cx2 = this.cx;
                        var cy1: Int;
                        cy1 = this.cy + 1;
                        if (map2.hasColl(cx2, cy1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var map3: LevelMap;
                            map3 = this._level == null ? null : this._level.map;
                            var cx3: Int;
                            cx3 = this.cx;
                            var cy3: Int;
                            cy3 = this.cy;
                            flag = cx3 >= 0 && cx3 < map3.wid && cy3 >= 0 && cy3 < map3.hei && map3.collisions[cx3 + cy3 * map3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    this.spr.get_anim().play("jumpDown", null, null).loop(null);
                }
                this.dx *= 0.05;
                this.frict = 0.3;
                this.hasGravity = true;
                this.collisionMode = CollisionMode.Normal;
                this.baseWeight = 1.0;
            case "tpAway":
                super.removeAllAffects(8);
                this.teleJump.interrupt();
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                var oldSkill: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case "tpInsideBossRoom":
                if (!this.cd.fastCheck.exists(1048576000) && !super.insideRoom()) {
                    this.teleJump.interrupt();
                    this.unlockAi();
                    var oldSkill2: OldSkill;
                    oldSkill2 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        super.setAffectS(64, 99999.0);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = this.teleportIf;
        atk.ignoreUnconsciousness = true;
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var teleportTo: tool.CPoint;
        var chaseFleeSpotX: Int;
        var chaseFleeSpotY: Int;
        var d: Float;
        this.tpResistance(true);
        this.killWreckingBallAtq();
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1061158912);
        if (get2 != null && frames < get2.frames && false) {} else {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(1061158912, frames);
                    cd2.fastCheck.set(1061158912, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hasGravity = true;
        this.baseWeight = 1.0;
        this.frict = 0.3;
        this.collisionMode = CollisionMode.Normal;
        this.spr.get_anim().play(inf.chargeAnim, null, null);
        atk.playChargeSfx(null, null);
        if (!this.cd.fastCheck.exists(-1746927616)) {
            if (this.teleportTo == null) {
                this.teleportTo = new tool.CPoint(0, 0);
            }
            if (this.fledChase) {
                teleportTo = this.teleportTo;
                chaseFleeSpotX = this.manager.getChaseFleeSpotX(0);
                chaseFleeSpotY = this.manager.getChaseFleeSpotY(0);
                teleportTo.cx = chaseFleeSpotX;
                teleportTo.cy = chaseFleeSpotY;
            } else {
                if (this.tpAwayFromHeroBool) {
                    this.pickASpotToTP(this.endBossFightBool);
                    this.endBossFightBool = false;
                } else {
                    if (this.inBossRoom()) {
                        if (!this.findTPSpotBehindHero()) {
                            this.teleportCloseToHero();
                        } else {
                            this.teleportCloseToHero(true);
                        }
                    } else {
                        this.teleportCloseToHero(true);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(1044381696);
        }
        if (this.inBossRoom()) {
            this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
        }
        var chargeF2: Float = atk.chargeF;
        if (chargeF2 > 0.0) {
            d = atk.framesToSec(atk.chargeF);
        } else {
            d = 0.0;
        }
        this._level.fx.teleportArrival((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, d, 15286550);
        this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 15286550, d * 0.7, d * 0.3);
        return;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.tpResistance(false); };
        var dynOnChargeComplete: (Void -> Void);
        atk.dynOnCharging = (this_) -> {
        if (this_ > 0.3) {
            this.spr.get_anim().play(inf.execAnim, null, null);
        }
        if (this_ >= 0.4 && !this.cd._hasSetF(-1740636160, this.cd.baseFps, false)) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16776960, cast 1, inf.charge * 0.8, false);
            var x2: Float = (this.teleportTo.cx + 0.5) * 24.0;
            var y2: Float = (this.teleportTo.cy + 1) * 24;
            o.x = x2;
            o.y = y2;
            this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
        }
        this._level.fx.chargeCaster(this, this_, 15286550);
        return;
    };
        var fn: (Void -> Int) = () -> {
        var dir2: Int;
        this.teleJump.interrupt();
        var teleJump: tool.skill.mobSkill.TeleJump = this.teleJump;
        if (teleJump.jumpData != null) {
            this.teleJump.jumpData.jumpFrom = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
            this.teleJump.jumpData.jumpTo = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
        }
        if (!this.tpAwayFromHeroBool) {
            if (this.fledChase) {
                atk.playReleaseSfx(null, null);
                this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
            } else {
                this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                atk.playReleaseSfx(null, null);
            }
        } else {
            atk.playReleaseSfx(null, null);
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
            this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
        }
        if (this.cd.fastCheck.exists(1056964608)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1056964608);
        }
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            dir2 = this.dir;
        } else {
            var value2: Float = this.cx + this.xr;
            dir2 = ((aTarget.cx + aTarget.xr) * 24.0 < value2 * 24.0 ? -1 : 1);
        }
        var dir3: Int = (dir2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        if (this.cd.fastCheck.exists(-1746927616)) {
            this.spr.get_anim().play("weak", null, null).loop(null);
        } else {
            this.spr.get_anim().play(inf.execAnim, null, null);
        }
        this.tpResistance(false);
        this.ccNextIsCc2 = false;
        this.ccMissedCounter = 0;
        return 0;
    };
        dynOnChargeComplete = fn;
        atk.dynOnChargeComplete = dynOnChargeComplete;
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.chooseDestination = this.chooseDestination;
        this.teleJump.onJumpEndCallback = function() {
        this.bdx /= 2.5;
        this.bdy /= 2.5;
    };
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)) {
            result.push(item);
        }
        return result;
    };
        var onTouchEntityCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool, Entity) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool, e: Entity) {
        if (this.ccTouched && Std.is(e, en.Hero)) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        if (a.hitResult == HitResult.Block) {
            atk.delayer.cancelEverything();
        } else {
            if (a.inflictedDmg > 0 && Std.is(e, en.Hero)) {
                this.ccTouched = true;
            }
        }
    };
        var onBeforePrepareCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var dir: Int;
        if (atk.isReady()) {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                dir = this.dir;
            } else {
                dir = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var dir4: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
        }
    };
        var onChargeStartCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var ccChargeMultiplier: Float;
        this.spr.get_anim().play(inf.chargeAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        if (this.bossRushModifiers.modifiersEnabled) {
            ccChargeMultiplier = this.survivalBossRushModifiers.ccChargeMultiplier;
        } else {
            ccChargeMultiplier = 1.0;
        }
        atk.setChargeMul(ccChargeMultiplier);
        this.ccTouched = false;
        this.move.stop();
    };
        var onChargingCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool, Float) -> Void) = function(rtInf: Rows.MobSkillRow, inf: tool.skill.OldMobSkill, atk: Bool, cc2: Float):Void {
            var anim: AnimManager = this.spr.get_anim();
            var currentFrame: Int;
            if (!anim.destroyed && anim.stack.length > 0 || anim.spr.frame != anim.spr.totalFrames() - 1) {
                if (!anim.destroyed && anim.stack.length > 0) {
                    currentFrame = anim.stack[0].animCursor;
                } else {
                    currentFrame = 0;
                }
            } else {
                currentFrame = anim.spr.totalFrames() - 1;
            }
            if (currentFrame >= Std.int(cast(rtInf.props.delay, Float)) && !this.ccTouched) {
                var targets: Array<{ var x: Float; var y: Float; }> = ([] : Array<{ var x: Float; var y: Float; }>);
                targets.push({ x: this.get_ballLeftX(), y: this.get_ballLeftY() });
                if (atk) {
                    targets.push({ x: this.get_ballRightX(), y: this.get_ballRightY() });
                }
                for (target in targets) {
                    if (this.ccTouched) {
                        break;
                    }
                    var this2: en.mob.AmazonSurvival;
                    this2 = this;
                    var level2: pr.Level;
                    level2 = this2._level;
                    var targetHero: en.Hero;
                    targetHero = this2._level.game.hero;
                    if (!targetHero.canBeHitBy(this)) {
                        break;
                    }
                    if (targetHero._team != this._team) {
                        if (targetHero.affects[3].length > 0) {
                            break;
                        }
                        var targetX: Float;
                        targetX = target.x;
                        var targetY: Float;
                        targetY = target.y;
                        var value3: Float;
                        value3 = (targetHero.cx + targetHero.xr) * 24.0;
                        var value4: Float;
                        value4 = (targetHero.cy + targetHero.yr) * 24.0 - targetHero.hei * 0.5;
                        var value5: Float;
                        value5 = Math.sqrt((value3 - targetX) * (value3 - targetX) + (value4 - targetY) * (value4 - targetY));
                        if ((cast(rtInf.props.range, Int) : Int) * 24 + targetHero.radius >= value5) {
                            onTouchEntityCC(rtInf, inf, atk, targetHero);
                        }
                    } else {
                        break;
                    }
                }
            }
            if (cc2 < 0.5 && atk) {
                this._level.fx.chargeCaster(this, cc2 * 2.0, 16612096, cast 3);
            }
        };
        var onAttackAnimCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var value6: Float;
        this.spr.get_anim().play(inf.execAnim, null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var stack: AnimInstance = anim.stack[anim.stack.length - 1];
            stack.speed = cast(inf.execAnimSpd, Float) * (this.bossRushModifiers.modifiersEnabled ? 1.0 / this.survivalBossRushModifiers.ccChargeMultiplier : 1.0);
        }
    };
        var onFxFrameCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool) -> Void) = function(inf, atk: tool.skill.OldMobSkill, cc2: Bool) {
        var value: Null<Float>;
        if (inf.fxId == null || inf.fxId.length <= 0) {
            return;
        }
        var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, inf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, (90: Int), 1.0, atk.getCastSpeed() * cast((this.bossRushModifiers.modifiersEnabled ? 1.0 / this.survivalBossRushModifiers.ccChargeMultiplier : inf.execAnimSpd), Float));
    };
        var shockWaveHit: ((Float, Float) -> Void) = function(x: Float, y: Float) {
        var e: tool.Team.TeamIterator;
        var levelMap: Float;
        var value7: Float;
        var flag: Bool;
        var frames2: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        this._level.fx.behemothAttack(x, y);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            levelMap = (e1.cx + e1.xr) * 24.0;
            value7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            if ((levelMap - x) * (levelMap - x) + (value7 - y) * (value7 - y) <= 2304.0) {
                var e1Cd: tool.Cooldown = e1.cd;
                var n: Int = 1835008000 | (this.__uid & 2097151);
                var value8: Float = 0.5 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(n)) {
                    flag = true;
                } else {
                    frames2 = Math.ffloor(value8 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(n);
                    if (get2 != null && frames2 < get2.frames && false) {} else {
                        if (frames2 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames2;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(n, frames2);
                                e1Cd.fastCheck.set(n, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.getOldSkillInfos("cc").power, null);
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    };
        var onExecuteCC: ((Rows.MobSkillRow, tool.skill.OldMobSkill, Bool, Float) -> Void) = function(rtInf: Rows.MobSkillRow, inf: tool.skill.OldMobSkill, atk: Bool, cc2: Float):Void {
            inf.playReleaseSfx(null, null);
            this._level.viewport.shakeS(1.0, 1.0, 1.0);
            var cx: Int;
            this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0 + 60.0 * this.dir, (this.cy + this.yr) * 24.0, 3.5, 16776960, 0.7);
            var shockDir: Int = this.dir;
            this._level.fx.dispLine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (shockDir == 1 ? 0.85 : 2.29), 96.0);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-1696595968, 0.8 * this.cd.baseFps, false);
            if (!atk) {
                var bossRushModifiers2: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; };
                    bossRushModifiers3 = this.bossRushModifiers;
                    if (!bossRushModifiers3.modifiersEnabled) {
                        return;
                    }
                }
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(-1694498816, 0.1 * this.cd.baseFps, false);
                return;
            }
            var frontDist: Int = Std.int(cast(rtInf.props.distance, Float));
            var frameOneShockWavesDist: Int = Std.int(cast(rtInf.props.triggerDelay, Float));

            var delay: Float;
            for (d in 2...(frontDist + 1)) {
                cx = this.cx + d * shockDir;
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hasColl:Bool;
                if (levelMap.hasColl(cx, this.cy + 1)) {
                    var dir5: LevelMap = (this._level == null ? null : this._level.map);
                    var cy3: Int;
                    cy3 = this.cy;
                    hasColl = dir5.hasColl(cx, cy3);
                } else {
                    hasColl = true;
                }
                if (hasColl) {
                    break;
                }
                delay = (d - frameOneShockWavesDist) * 0.05;
                if (delay < 0.0) {
                    delay = 0.0;
                }
                var rtDelayer = inf.delayer;
                var rtWave = shockWaveHit;
                var rtWaveX = (cx + 0.5) * 24.0;
                var rtWaveY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
                rtDelayer.addS(null, rtWave.bind(rtWaveX,rtWaveY), delay);
            }
            var backDist: Int = Std.int(cast(rtInf.props.distance, Float));

            for (d in 2...(backDist + 1)) {
                cx = this.cx - d * shockDir;
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var hasColl2:Bool;
                if (levelMap2.hasColl(cx, this.cy + 1)) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cy6: Int;
                    cy6 = this.cy;
                    hasColl2 = levelMap3.hasColl(cx, cy6);
                } else {
                    hasColl2 = true;
                }
                if (hasColl2) {
                    break;
                }
                delay = (d - frameOneShockWavesDist) * 0.05;
                if (delay < 0.0) {
                    delay = 0.0;
                }
                var rtDelayer = inf.delayer;
                var rtWave = shockWaveHit;
                var rtWaveX = (cx + 0.5) * 24.0;
                var rtWaveY:Float = (this._level.map.getGroundY(cx, this.cy) + 1) * 24;
                rtDelayer.addS(null, rtWave.bind(rtWaveX,rtWaveY), delay);
            }
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, false, cast 1);
        atk1.lockControlsAfterUseS *= (this.bossRushModifiers.modifiersEnabled ? 0.1 : 1.0);
        if (this.bossRushModifiers.modifiersEnabled) {
            atk1.coolDownMaxF *= this.survivalBossRushModifiers.ccChargeMultiplier;
        }
        atk1.dynOnBeforePrepare = function(): Void { onBeforePrepareCC(inf1, atk1, false); };
        atk1.dynOnChargeStart = function(): Void { onChargeStartCC(inf1, atk1, false); };
        atk1.dynOnCharging = function(inf): Void { onChargingCC(inf1, atk1, false, inf); };
        atk1.dynOnAttackAnim = function(): Void { onAttackAnimCC(inf1, atk1, false); };
        atk1.fxStartFrame = 18;
        atk1.dynOnFxFrame = function(): Void { onFxFrameCC(inf1, atk1, false); };
        atk1.dynOnExecute = function(inf): Void { onExecuteCC(inf1, atk1, false, inf); };
        atk1.dynOnTouchEntity = function(inf): Void { onTouchEntityCC(inf1, atk1, false, inf); };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        var atk2LockControlsAfterUseS: Float = atk2.lockControlsAfterUseS;
        var ccChargeMultiplier2: Float = (this.bossRushModifiers.modifiersEnabled ? this.survivalBossRushModifiers.ccChargeMultiplier : 1.0);
        atk2.lockControlsAfterUseS = atk2LockControlsAfterUseS * ccChargeMultiplier2;
        if (this.bossRushModifiers.modifiersEnabled) {
            atk2.coolDownMaxF *= this.survivalBossRushModifiers.ccChargeMultiplier;
        }
        var w: Float = cast(inf2.props.width, Float) * 24.0;
        var h: Float = cast(inf2.props.height, Float) * 24.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, 0.0, -h * 0.5 + ((this.cy + this.yr) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)));
        atk2.areas.push(area);
        atk2.dynOnBeforePrepare = function(): Void { onBeforePrepareCC(inf2, atk2, true); };
        atk2.dynOnChargeStart = function(): Void { onChargeStartCC(inf2, atk2, true); };
        atk2.dynOnCharging = function(inf): Void { onChargingCC(inf2, atk2, true, inf); };
        atk2.dynOnAttackAnim = function(): Void { onAttackAnimCC(inf2, atk2, true); };
        atk2.fxStartFrame = 20;
        atk2.dynOnFxFrame = function(): Void { onFxFrameCC(inf2, atk2, true); };
        atk2.dynOnExecute = function(inf): Void { onExecuteCC(inf2, atk2, true, inf); };
        atk2.dynOnTouchEntity = function(inf): Void { onTouchEntityCC(inf2, atk2, true, inf); };
        this.ccMissedToCc2 = cast(inf2.props.count, Int);
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("wreckingBallThrow");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        a.addFrontRect(inf3.radius, cast(inf3.props.height, Float), inf3.props.triggerDistance, null, null);
        a.dynOnChargeStart = () -> {
        var enumIndex2: Int;
        var hero: en.Hero;
        var value3: Float;
        var aTarget: Entity = this.aTarget;
        if (aTarget == null) {
            enumIndex2 = this.dir;
        } else {
            var value6: Float = (this.cx + this.xr) * 24.0;
            enumIndex2 = ((aTarget.cx + aTarget.xr) * 24.0 < value6 ? -1 : 1);
        }
        var dir5: Int = (enumIndex2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir5) {
            this.onDirChange(dir5);
        }
        @:bypassAccessor this.dir = dir5;
        a.playChargeSfx(null, null);
        this.atkType = en.mob.BallAtkType.Front;
        var gameHero: en.Hero = this._level.game.hero;
        var value8: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
        if ((value8 < 0.0 ? -value8 : value8) > 2.5 && this.cy - this._level.game.hero.cy > 2) {
                this.spr.get_anim().play("atkDLoad", null, null).stopOnLastFrame();
                this.atkType = en.mob.BallAtkType.Diagonal;
        } else {
            hero = this._level.game.hero;
            var value3 = this.cx + this.xr - (hero.cx + hero.xr);
            if ((value3 < 0.0 ? -value3 : value3) < 2.5 && this.cy - this._level.game.hero.cy >= 3) {
                    this.spr.get_anim().play("atkCLoad", null, null).stopOnLastFrame();
                    this.atkType = en.mob.BallAtkType.Top;
            } else {
                this.spr.get_anim().play("atkBLoad", null, null).stopOnLastFrame();
            }
        }
        this.move.stop();
        return;
    };
        a.dynOnExecute = (inf) -> {
        var a: tool.atk.AttackData;
        this.wreckingBallChain = true;
        var atkType2: en.mob.BallAtkType = this.atkType;
        if (atkType2 == en.mob.BallAtkType.Diagonal) {
            this.lockAiS(cast(inf3.props.duration2, Float));
            a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            this.chainHookRight.launch(a, cast 0, this.atkType);
            this.chainHookLeft.launch(a, -Math.PI / 4.0, this.atkType);
        } else {
            var atkType3: en.mob.BallAtkType = this.atkType;
            if (atkType3 == en.mob.BallAtkType.Top) {
                this.lockAiS(cast(inf3.props.duration2, Float));
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                this.chainHookLeft.launch(a, -Math.PI / 2.0, this.atkType);
            } else {
                this.lockAiS(cast(inf3.props.duration2, Float));
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                this.chainHookLeft.launch(a, cast 0, this.atkType);
            }
        }
        return;
    };
        a.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        var enumIndex: Int = Type.enumIndex(this.atkType);
        switch (enumIndex) {
            case 0:
                this.spr.get_anim().play("atkB", null, null).play("atkBEnd", 99999, true);
            case 1:
                this.spr.get_anim().play("atkC", null, null).play("atkCEnd", 99999, true);
            case 2:
                this.spr.get_anim().play("atkD", null, null).play("atkDEnd", 99999, true);
        }
        this.cd._setF(-1698693120, 1.5 * this.cd.baseFps, false);
        a.playReleaseSfx(null, null);
        return;
    };
        this.chainHookRight.onRetractStart = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
            this.lockAiS(0.5);
        }
    };
        this.chainHookRight.onRetractComplete = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
        }
    };
        this.chainHookLeft.onRetractStart = function() {
        if (this.tryToPreventDeathBool == false) {
            this.unlockAi();
            this.lockAiS(0.5);
        }
    };
        this.chainHookLeft.onRetractComplete = function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        if (this.tryToPreventDeathBool == false) {
            var enumIndex2: Int = Type.enumIndex(this.atkType);
            switch (enumIndex2) {
                case 0:
                    this.spr.get_anim().play("atkBtoIdle", null, null).stopOnLastFrame();
                case 1:
                    this.spr.get_anim().play("atkCtoIdle", null, null).stopOnLastFrame();
                case 2:
                    this.spr.get_anim().play("atkDtoIdle", null, null).stopOnLastFrame();
            }
            this.unlockAi();
            this.cd._setS(-1696595968, 1.2, false);
        }
    };
    }

    public function chooseDestination(): { var x: Int; var y: Int; } {
        var me = this;
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 20) : Array<h2d.col.IPoint>));
        for (i in 0...(dh.elementsCount)) {
            var flag: Bool;
            if (!dh.all[i].out) {
                var item2: h2d.col.IPoint = untyped dh.all[i].item;
                var levelMap: LevelMap = (me._level == null ? null : me._level.map);
                var x2: Int = item2.x;
                var n: Int = item2.y - 1;
                var flag2: Bool;
                if (!(levelMap.hasColl(x2, n))) {
                    var levelMap2: LevelMap = (me._level == null ? null : me._level.map);
                    var x3: Int = item2.x;
                    var y2: Int = item2.y;
                    flag2 = !(levelMap2.hasColl(x3, y2));
                } else {
                    flag2 = false;
                }
                var hasColl: Bool;
                if (flag2) {
                    var levelMap3: LevelMap = (me._level == null ? null : me._level.map);
                    hasColl = levelMap3.hasColl((item2.x), (item2.y + 1));
                } else {
                    hasColl = false;
                }
                flag = !hasColl;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...(dh.elementsCount)) {
            if (!dh.all[i2].out) {
                var item3: h2d.col.IPoint = untyped dh.all[i2].item;
                var aTarget2: Entity = me.aTarget;
                var value: Float = aTarget2.cx + aTarget2.xr;
                var value2: Float = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var value3: Float = item3.x + 0.5;
                var value4: Float = item3.y + 0.5;
                dh.all[i2].score += -Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
            }
        }
        for (i3 in 0...(dh.elementsCount)) {
            if (!dh.all[i3].out) {
                var item4: h2d.col.IPoint = untyped dh.all[i3].item;
                var levelMap4: LevelMap = (me._level == null ? null : me._level.map);
                var n2: Int = item4.x - 1;
                var n3: Int = item4.y + 1;
                var flag3: Bool;
                if (levelMap4.hasColl(n2, n3)) {
                    var levelMap5: LevelMap = (me._level == null ? null : me._level.map);
                    var n4: Int = item4.x + 1;
                    var n5: Int = item4.y + 1;
                    flag3 = !(levelMap5.hasColl(n4, n5));
                } else {
                    flag3 = true;
                }
                var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                all.score += (flag3 ? -5.0 : 0.0);
            }
        }
        for (i4 in 0...(dh.elementsCount)) {
            if (!dh.all[i4].out) {
                var item5: h2d.col.IPoint = untyped dh.all[i4].item;
                var aTarget3: Entity = me.aTarget;
                var value5: Float = aTarget3.cx + aTarget3.xr;
                var value6: Float = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                var value7: Float = item5.x + 0.5;
                var value8: Float = item5.y + 0.5;
                dh.all[i4].score += (Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8)) > 4.0 ? 5.0 : 0.0);
            }
        }
        for (i5 in 0...(dh.elementsCount)) {
            if (!dh.all[i5].out) {
                var item6: h2d.col.IPoint = untyped dh.all[i5].item;
                var levelMap6: LevelMap = (me._level == null ? null : me._level.map);
                var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i5];
                all2.score += (levelMap6.platformGrid[item6.x + (item6.y + 1) * levelMap6.wid] != me.get_pf() ? 3.0 : 0.0);
            }
        }
        for (i6 in 0...(dh.elementsCount)) {
            if (!dh.all[i6].out) {
                var item7: h2d.col.IPoint = untyped dh.all[i6].item;
                var levelMap7: LevelMap = (me._level == null ? null : me._level.map);
                var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i6];
                all3.score += (levelMap7.platformGrid[item7.x + (item7.y + 1) * levelMap7.wid] == me.aTarget.get_pf() ? 15.0 : 0.0);
            }
        }
        for (i7 in 0...(dh.elementsCount)) {
            if (!dh.all[i7].out) {
                var all4: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i7];
                var score: Float = all4.score;
                var item8: h2d.col.IPoint = untyped dh.all[i7].item;
                var levelMap8: LevelMap = (me._level == null ? null : me._level.map);
                var flag4: Bool;
                if (levelMap8.platformGrid[item8.x + (item8.y + 1) * levelMap8.wid] == me.aTarget.get_pf()) {
                    var spotK: Int = 23;
                    var levelMap9: LevelMap = (me._level == null ? null : me._level.map);
                    var n6: Int = item8.x + (item8.y + 1) * levelMap9.wid;
                    if (n6 >= levelMap9.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap9.fastSpots[n6];
                        flag4 = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
                    }
                } else {
                    flag4 = false;
                }
                all4.score = score + (flag4 ? -20.0 : 0.0);
            }
        }
        for (i8 in 0...(dh.elementsCount)) {
            if (!dh.all[i8].out) {
                var item9: h2d.col.IPoint = untyped dh.all[i8].item;
                var all5: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i8];
                all5.score += Math.random();
            }
        }
        var best: h2d.col.IPoint = dh.getBest();
        return best;
    }

    public override function unlockAi(): Void {
        if (this.tryToPreventDeathBool == false) {
            super.unlockAi();
        }
    }

    public override function bump(_dx: Float, _dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (super.hasSkillCharging()) {
            return;
        }
        var flag: Bool;
        if (this.affects[15].length > 0 || this.affects[23].length > 0) {
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var levelMap: LevelMap;
                                var cx: Int;
                                var cy: Int;
                                if (this._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = this._level.map;
                                }
                                cx = this.cx;
                                cy = this.cy;
                                flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap;
                            var cx: Int;
                            var cy: Int;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
        } else {
            flag = false;
        }
        if (flag && ignoreResist == false) {
            super.bump(_dx, 0.0, ignoreResist);
        } else {
            super.bump(_dx, _dy, ignoreResist);
        }
    }

    public function scream(): Void {
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_amazon_s_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public function teleportIf(): Bool {
        if (this.nemesisTarget != null && super.get_pf() != null) {
            var aTarget: Entity = this.aTarget;
            var value: Float;
            if (aTarget == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value > 14.0) {
                return true;
            }
        }
        return false;
    }

    public function pullBack(_atkType: en.mob.BallAtkType): Void {
        this.atkType = _atkType;
        var shouldBePulledBack: Bool = false;
        var value: Float;
        var flag: Bool;
        switch (_atkType) {
            case Front:
                if (super.inBossRoom()) {
                    value = this._level.game.hero.cx - this.cx;
                    flag = (value > 0.0 ? 1 : (value < 0.0 ? -1 : 0)) == this.dir;
                } else {
                    flag = false;
                }
                if (flag) {
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    var value2: Float;
                    value2 = gameHero.cx + gameHero.xr - (this.cx + this.xr);
                    var value3: Float;
                    value3 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                    if (Math.sqrt(value2 * value2 + value3 * value3) > 7.0) {
                        shouldBePulledBack = true;
                    } else {
                        var bytes: hl.Bytes = new hl.Bytes(24);
                        var n: Int;
                        var forcePullProba: Array<Float>;
                        bytes.setF64(0 << 3, 0.25);
                        n = 0 + 1;
                        bytes.setF64(n << 3, 0.75);
                        bytes.setF64(n + 1 << 3, 1.0);
                        forcePullProba = cast hl.types.ArrayBase.allocF64(bytes, 3);
                        if (this.ballAttackNoPullCount > 2) {
                            this.ballAttackNoPullCount = 2;
                        }
                        shouldBePulledBack = Math.random() <= forcePullProba[this.ballAttackNoPullCount];
                        if (!shouldBePulledBack) {
                            this.ballAttackNoPullCount++;
                        }
                    }
                }
            case Top:
                shouldBePulledBack = this._level.game.hero.cy < this.cy && super.inBossRoom();
            case Diagonal:
                shouldBePulledBack = false;
        }
        if (shouldBePulledBack && !this.cd.fastCheck.exists(-1692401664)) {
            this.frict = 1.0;
            this.hasGravity = false;
            this.baseWeight = 0.0;
            switch (Type.enumIndex(this.atkType)) {
                case 0:
                    this.spr.get_anim().play("atkBPull", null, null).stopOnLastFrame();
                    this.bump(this.dir * cast(super.getOldSkillInfos("wreckingBallThrow").props.speed, Float) * 5.0, 0.0, null);
                    this.cd._setF(-1692401664, 0.4 * this.cd.baseFps, false);
                case 1:
                    this.spr.get_anim().play("atkCPull", null, null).stopOnLastFrame();
                    this.bump(0.0, cast(super.getOldSkillInfos("wreckingBallThrow").props.speed, Float) * 2.5 * -1.0, null);
                    this.cd._setF(-1692401664, 0.4 * this.cd.baseFps, false);
                case 2:
                    this.spr.get_anim().play("atkDPull", null, null).stopOnLastFrame();
            }
            this.ballAttackNoPullCount = 0;
            this.collisionMode = CollisionMode.Normal;
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(618659840)) {
            return;
        }
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !super.insideRoom() && !this.cd.fastCheck.exists(1056964608) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(1061158912) && this.manager.activeAmazon.length == 1) {
            super.tpInsideBossRoom(0.1);
            return;
        }
        var flag: Bool;
        if (Math.abs(this.dx) >= 0.01) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String;
            if (!anim.destroyed && anim.stack.length > 0) {
                group = anim.stack[0].group;
            } else {
                group = null;
            }
            if (group != "walk") {
                this.spr.get_anim().play("walk", null, null).loop(null);
            }
        }
        var flag2: Bool;
        if (this.aTarget != null && !super.inBossRoom()) {
            if (this.aTarget.cy > this.cy) {
                var aTargetCx: Float = this.aTarget.cx;
                var cy = (this.aTarget.cy : Float);
                var cx2: Float = this.cx;
                var cy2 = (this.cy : Float);
                flag2 = Math.sqrt((aTargetCx - cx2) * (aTargetCx - cx2) + (cy - cy2) * (cy - cy2)) < 8.0;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && !this.cd.fastCheck.exists(-1732247552) && (this.cd.fastCheck.exists(-1744830464) || this.cd.fastCheck.exists(-1746927616) || this.cd.fastCheck.exists(1048576000)) && !this.cd.fastCheck.exists(1061158912)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(-1744830464);
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1746927616);
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(1048576000);
        }
        if (this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1734344704)) {
            var anim2: AnimManager = this.spr.get_anim();
            var group2: String;
            if (!anim2.destroyed && anim2.stack.length > 0) {
                group2 = anim2.stack[0].group;
            } else {
                group2 = null;
            }
            if (group2 != "land") {
                this.spr.get_anim().play("land", null, null).stopOnLastFrame();
            }
        }
        if (!(this.didIntroduce != false && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(-1746927616) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(1048576000))) return;
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.cd.fastCheck.exists(1042284544)) {
            return;
        }
        if (this.aTarget != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() == super.get_pf()) {
            var aTarget4: Entity = this.aTarget;
            var value = if (aTarget4 == null) {
                99999.0;
            } else {
                var cy: Float;
                if (aTarget4 == null) {
                    cy = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var cy2 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var value2: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget4.cy + aTarget4.yr - ctlHalf * aTarget4.hei);
                    cy = cy2 * cy2 + value2 * value2;
                }
                Math.sqrt(cy);
            };
            if (value > 6.0 && !super.hasSkillCharging()) {
                this.walking = true;
                var move: tool.AutoMove = this.move;
                var pf: Platform = super.get_pf();
                var aTarget2: Entity = this.aTarget;
                move.goto((aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) == -1 ? pf.left : pf.left + pf.wid - 1, super.get_pf().walkY);
            }
        }
        if (this.aTarget != null && this.aTarget.get_pf() == null && super.inBossRoom()) {
            var aTarget5: Entity = this.aTarget;
            var value3: Float = aTarget5.cx + aTarget5.xr - (this.cx + this.xr);
            if ((value3 < 0.0 ? -value3 : value3) > 0.5 && !super.hasSkillCharging()) {
                this.walking = true;
                this.move.goto(this.aTarget.cx, (this._level == null ? null : this._level.map).getGroundY(this.aTarget.cx, this.aTarget.cy));
            } else {
                if (!super.hasSkillCharging()) {
                    this.walking = false;
                    var anim3: AnimManager = this.spr.get_anim();
                    var group3: String;
                    if (!anim3.destroyed && anim3.stack.length > 0) {
                        group3 = anim3.stack[0].group;
                    } else {
                        group3 = null;
                    }
                    if (group3 != "idle") {
                        this.spr.get_anim().play("idle", null, null).loop(null);
                    }
                }
            }
        }
        var gameHero: en.Hero = this._level.game.hero;
        var roomAt: Room;
        if (gameHero._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
            roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
        }
        var flag3: Bool;
        if (roomAt != null && this.aTarget != null && this.touchHeroWreckingBall()) {
            var aTarget6: Entity = this.aTarget;
            var value4 = if (aTarget6 == null) {
                99999.0;
            } else {
                var cy: Float;
                if (aTarget6 == null) {
                    cy = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var cy2 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                    var value5: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget6.cy + aTarget6.yr - ctlHalf * aTarget6.hei);
                    cy = cy2 * cy2 + value5 * value5;
                }
                Math.sqrt(cy);
            };
            if (!(value4 >= 5.0)) {
                var aTarget7: Entity = this.aTarget;
                var cy = aTarget7.cy + aTarget7.yr - (this.cy + this.yr);
                flag3 = (cy < 0.0 ? -cy : cy) >= 3.0;
            } else {
                flag3 = true;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3) {
            var aTarget8: Entity = this.aTarget;
            var value6 = if (aTarget8 == null) {
                99999.0;
            } else {
                var cy: Float;
                if (aTarget8 == null) {
                    cy = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var cy2 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                    var value7: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget8.cy + aTarget8.yr - ctlHalf * aTarget8.hei);
                    cy = cy2 * cy2 + value7 * value7;
                }
                Math.sqrt(cy);
            };
            flag4 = value6 <= (this.manager.noChase || this.manager.activeAmazon.length == 1 ? 8.0 : 12.0);
        } else {
            flag4 = false;
        }
        var flag5: Bool;
        if (flag4) {
            var aTarget9: Entity = this.aTarget;
            var value8: Float = aTarget9.cx + aTarget9.xr - (this.cx + this.xr);
            flag5 = (value8 < 0.0 ? -value8 : value8) < (this.manager.noChase || this.manager.activeAmazon.length == 1 ? 8.0 : 12.0);
        } else {
            flag5 = false;
        }
        if (flag5 && !super.hasSkillCharging() && !super.aiLocked() && !this.cd.fastCheck.exists(-1696595968)) {
            var oldSkill: OldSkill = super.getOldSkill("wreckingBallThrow");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "wreckingBallThrow";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.walking = false;
            return;
        }
        var flag6: Bool;
        if (!this.tpAwayFromHeroBool && this.aTarget != null && super.get_pf() != null && this.aTarget.get_pf() != null) {
            var aTarget10: Entity = this.aTarget;
            var value9 = if (aTarget10 == null) {
                99999.0;
            } else {
                var cy: Float;
                if (aTarget10 == null) {
                    cy = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var cy2 = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                    var value10: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget10.cy + aTarget10.yr - ctlHalf * aTarget10.hei);
                    cy = cy2 * cy2 + value10 * value10;
                }
                Math.sqrt(cy);
            };
            flag6 = value9 > 14.0;
        } else {
            flag6 = false;
        }
        if (flag6 && super.get_pf() != this.aTarget.get_pf() && this.aTarget.get_pf().wid > 3 && !super.hasSkillCharging() && !this.manager.noChase && !super.inBossRoom() && !this.cd.fastCheck.exists(1042284544)) {
            var oldSkill2: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            this.walking = false;
            return;
        }
        var flag7: Bool;
        if (!this.tpAwayFromHeroBool) {
            flag7 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag7 = false;
        }
        var flag8: Bool;
        if (flag7 && this.aTarget != null && this.aTarget.get_pf() != null && this.aTarget.get_pf() != super.get_pf() && this.aTarget.canBeDetected() && !this.manager.noChase && !super.moveBlocked() && !super.aiLocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget11: Entity = this.aTarget;
            flag8 = aTarget11._level != null && (aTarget11._level == null ? null : aTarget11._level.map) != null && ((aTarget11._level == null ? null : aTarget11._level.map).hasColl(aTarget11.cx, aTarget11.cy + 1) && aTarget11.yr >= (aTarget11._level == null ? null : aTarget11._level.map).getGroundYr(aTarget11.cx, aTarget11.cy, aTarget11.xr, aTarget11.yr) && aTarget11.dy == 0.0 || !aTarget11.ignoreSlopes && Math.abs(aTarget11.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget11._level == null ? null : aTarget11._level.map); var slopeX: Int = aTarget11.cx; var slopeY: Int = aTarget11.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag8 = false;
        }
        var flag9: Bool;
        if (flag8) {
            var aTarget12: Entity = this.aTarget;
            var value11: Float;
            if (aTarget12 == null) {
                value11 = 99999.0;
            } else {
                var value12: Float;
                if (aTarget12 == null) {
                    value12 = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var value13: Float = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                    var value14: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget12.cy + aTarget12.yr - ctlHalf * aTarget12.hei);
                    value12 = value13 * value13 + value14 * value14;
                }
                value11 = Math.sqrt(value12);
            }
            flag9 = value11 > 5.0 || Math.abs(this.aTarget.cy - this.cy) > 1.0 && Math.abs(this.aTarget.cy - this.cy) < 10.0;
        } else {
            flag9 = false;
        }
        if (flag9 && !super.hasSkillCharging()) {
            this.teleJump.prepare(null);
            this.walking = false;
            return;
        }
        if (this.nemesisTarget != null && super.get_pf() != null && !super.aiLocked()) {
            super.setAttackTarget(this.nemesisTarget);
            if (this.aTarget.get_pf() != null && this.aTarget.get_pf() == super.get_pf()) {
                var aTarget13: Entity = this.aTarget;
                var value15: Float;
                if (aTarget13 == null) {
                    value15 = 99999.0;
                } else {
                    var value16: Float;
                    if (aTarget13 == null) {
                        value16 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var value17: Float = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                        var value18: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget13.cy + aTarget13.yr - ctlHalf * aTarget13.hei);
                        value16 = value17 * value17 + value18 * value18;
                    }
                    value15 = Math.sqrt(value16);
                }
                if (value15 < 5.0 && !super.hasSkillCharging()) {
                    var avoidedByBump: Bool = false;
                    var forwardMaxBumpSpeed: Float = 0.2;
                    var bdx2: Float = this.bdx;
                    if (forwardMaxBumpSpeed < (bdx2 < 0.0 ? -bdx2 : bdx2)) {
                        var aTarget14: Entity = this.aTarget;
                        var value19: Float = (aTarget14.cx + aTarget14.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                        var targetDir: Int = (value19 > 0.0 ? 1 : (value19 < 0.0 ? -1 : 0));
                        var bdx3: Float = this.bdx;
                        if (targetDir == (bdx3 > 0.0 ? 1 : (bdx3 < 0.0 ? -1 : 0))) {
                            avoidedByBump = true;
                        } else {
                            var aTarget3: Entity = this.aTarget;
                            var value20: Float;
                            if (aTarget3 == null) {
                                value20 = 99999.0;
                            } else {
                                var value21: Float;
                                if (aTarget3 == null) {
                                    value21 = 99999.0;
                                } else {
                                    var ctlHalf = 0.020833333333333332;
                                    var value22: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                                    var value23: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                                    value21 = value22 * value22 + value23 * value23;
                                }
                                value20 = Math.sqrt(value21);
                            }
                            avoidedByBump = value20 < 1.0;
                        }
                        if (!avoidedByBump) {
                            this.bdx *= 0.2;
                            var dir: Int = (targetDir >= 0 ? 1 : -1);
                            if (this.onDirChange != null && this.dir != dir) {
                                this.onDirChange(dir);
                            }
                            @:bypassAccessor this.dir = dir;
                            var cd5: tool.Cooldown = this.cd;
                            var rpCD = this.cd;
                            cd5._setF(618659840, cast(super.getOldSkillInfos("wreckingBallThrow").props.triggerDelay, Float) * rpCD.baseFps, false);
                            return;
                        }
                    }
                    if (!avoidedByBump) {
                        var pickedAttack: String = "cc";
                        if (this.ccNextIsCc2) {
                            pickedAttack = "cc2";
                            this.ccNextIsCc2 = false;
                            this.ccMissedCounter = 0;
                        }
                        var oldSkill3: OldSkill = super.getOldSkill(pickedAttack);
                        if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + pickedAttack;
                        }
                        Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                        return;
                    }
                }
            }
            return;
        }
        return;
    }

    public function touchHeroWreckingBall(): Bool {
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
        if ((value < 0.0 ? -value : value) > 2.5 && this.cy - this._level.game.hero.cy > 2) {
            var handLeftX: Float = this.get_handLeftX();
            var handLeftY: Float = this.get_handLeftY();
            var value2: Float = (this.dir >= 0 ? -Math.PI / 4.0 : Math.PI / 4.0);
            var gameHero3: en.Hero = this._level.game.hero;
            var value3: Float = (gameHero3.cx + gameHero3.xr) * 24.0;
            var gameHero2: en.Hero = this._level.game.hero;
            var value4: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            var value5: Float = handLeftX + Math.cos(value2);
            var value6: Float = handLeftY + Math.sin(value2);
            var value7: Float = (value3 - handLeftX) * (value5 - handLeftX) + (value4 - handLeftY) * (value6 - handLeftY);
            var value8: Float = handLeftX + ((value3 - handLeftX) * (value5 - handLeftX) + (value4 - handLeftY) * (value6 - handLeftY)) * (value5 - handLeftX);
            return Math.sqrt((value3 - value8) * (value3 - value8) + (value4 - (handLeftY + value7 * (value6 - handLeftY))) * (value4 - (handLeftY + value7 * (value6 - handLeftY)))) <= this._level.game.hero.radius + 28.0;
        }
        var gameHero4: en.Hero = this._level.game.hero;
        var value9: Float = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
        if ((value9 < 0.0 ? -value9 : value9) < 2.5 && this.cy - this._level.game.hero.cy >= 3) {
            return true;
        }
        if (Math.abs(this.cy - this.aTarget.cy) < 1.0) {
            return true;
        }
        return false;
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function destroy(): Void {
        super.destroy();
        this.chainHookLeft.destroyed = true;
        this.chainHookRight.destroyed = true;
        if (this.chainLeft != null) {
            this.chainLeft.dispose();
        }
        if (this.chainRight != null) {
            this.chainRight.dispose();
        }
        this.chainLeft = null;
        this.chainRight = null;
    }

    public function killWreckingBallAtq(): Void {
        this.wreckingBallChain = false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.chainHookRight.isBack) {
            this.wreckingBallChain = false;
            this.chainRight.chainSpriteBatch.set_visible(true);
            this.chainLeft.chainSpriteBatch.set_visible(true);
            this.chainRight.getEndX = () -> this.get_ballRightX();
            this.chainRight.getEndY = () -> this.get_ballRightY();
            this.chainLeft.getEndX = () -> this.get_ballLeftX();
            this.chainLeft.getEndY = () -> this.get_ballLeftY();
        } else {
            this.chainRight.chainSpriteBatch.set_visible(false);
            this.chainLeft.chainSpriteBatch.set_visible(false);
        }
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    cx = this.cx;
                    cy = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.spr.get_anim().stopWithStateAnims();
            if (!this.cd.fastCheck.exists(-1698693120)) {
                var flag2: Bool;
                if (this.dy <= -1.0) {
                    var anim: AnimManager = this.spr.get_anim();
                    var group: String;
                    if (!anim.destroyed && anim.stack.length > 0) {
                        group = anim.stack[0].group;
                    } else {
                        group = null;
                    }
                    flag2 = group != "jumpUp";
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.spr.get_anim().play("jumpUp", null, null).loop(null);
                } else {
                    var flag3: Bool;
                    if (this.dy <= 0.0) {
                        var anim2: AnimManager = this.spr.get_anim();
                        var group2: String;
                        if (!anim2.destroyed && anim2.stack.length > 0) {
                            group2 = anim2.stack[0].group;
                        } else {
                            group2 = null;
                        }
                        flag3 = group2 != "jumpTransition";
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        this.spr.get_anim().play("jumpTransition", null, null);
                    } else {
                        var anim3: AnimManager = this.spr.get_anim();
                        var group3: String;
                        if (!anim3.destroyed && anim3.stack.length > 0) {
                            group3 = anim3.stack[0].group;
                        } else {
                            group3 = null;
                        }
                        if (group3 != "jumpDown") {
                            this.spr.get_anim().play("jumpDown", null, null).loop(null);
                        }
                    }
                }
                var flag4: Bool;
                if (this.dy >= 0.0) {
                    flag4 = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) || (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 2) || (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 3);
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var anim4: AnimManager = this.spr.get_anim();
                    var group4: String;
                    if (!anim4.destroyed && anim4.stack.length > 0) {
                        group4 = anim4.stack[0].group;
                    } else {
                        group4 = null;
                    }
                    if (group4 != "jumpTransition") {
                        this.spr.get_anim().play("jumpTransition", null, null).reverse();
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088) && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.teleJump.updateJump();
        }
        if (!this.cd.fastCheck.exists(1061158912) && !this.cd.fastCheck.exists(-1744830464) && !this.cd.fastCheck.exists(-1746927616) && !this.playingDeathAnim && !this.playingPotionAnim) {
            if (this.needResetFromPos) {
                this.teleJump.jumpData.jumpFrom.x = (this.cx + this.xr) * 24.0;
                this.teleJump.jumpData.jumpFrom.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this.needResetFromPos = false;
            }
            this.teleJump.updateJump();
        } else {
            this.needResetFromPos = true;
            if (super.inBossRoom()) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(73400320);
            }
        }
        if (this.chainLeft != null) {
            var startX: Float = this.chainLeft.getStartX();
            var startY: Float = this.chainLeft.getStartY();
            var chainLeftEndX: Float = this.chainLeft.getEndX();
            var endY: Float = this.chainLeft.getEndY();
            var distHandToBallLeft: Float = Math.sqrt((startX - chainLeftEndX) * (startX - chainLeftEndX) + (startY - endY) * (startY - endY));
            var chainRightStartX: Float = this.chainRight.getStartX();
            var chainRightStartY: Float = this.chainRight.getStartY();
            var endX: Float = this.chainRight.getEndX();
            var chainRightEndY: Float = this.chainRight.getEndY();
            var distHandToBallRight: Float = Math.sqrt((chainRightStartX - endX) * (chainRightStartX - endX) + (chainRightStartY - chainRightEndY) * (chainRightStartY - chainRightEndY));
            if (this.chainHookRight.isBack) {
                this.chainLeft.updateNbSegments(Std.int(Math.max(5.0, Std.int(distHandToBallLeft / this.chainLeft.segmentLength) + 1)));
                this.chainRight.updateNbSegments(Std.int(Math.max(5.0, Std.int(distHandToBallRight / this.chainRight.segmentLength) + 1)));
                this.chainLeft.gravity = 0.065;
                this.chainRight.gravity = 0.065;
            }
            this.chainLeft.update();
            this.chainRight.update();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.chainHookLeft.set_visible(!this.isOutOfGame && this.visible);
        this.chainHookRight.set_visible(!this.isOutOfGame && this.visible);
        this.chainLeft.setVisible(!this.isOutOfGame && this.visible);
        this.chainRight.setVisible(!this.isOutOfGame && this.visible);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.tryToPreventDeathBool = true;
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var teleportSkill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        this.teleJump.interrupt();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        super.setAffectS(27, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectS(76, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1044381696);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1046478848);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        if (this.inSecondBossFight) {
            var gameHero: en.Hero = this._level.game.hero;
            var roomAt: Room;
            if (gameHero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
            }
            var flag: Bool;
            if (roomAt != null) {
                var flag2: Bool;
                if (this.manager.amazonTactic != null) {
                    var managerAmazonTactic: en.mob.AmazonTactic = this.manager.amazonTactic;
                    flag2 = managerAmazonTactic.life > 0 && !managerAmazonTactic.destroyed;
                } else {
                    flag2 = false;
                }
                flag = flag2 && !this.manager.amazonTactic.cd.fastCheck.exists(-1746927616);
            } else {
                flag = false;
            }
            if (flag && this.manager.amazonTactic.didIntroduce) {
                var gameHero2: en.Hero = this._level.game.hero;
                var roomAt2: Room;
                if (gameHero2._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
                    roomAt2 = levelMap2.getRoomAt(gameHero2.cx, gameHero2.cy);
                }
                var markerBehindDoor: Marker = roomAt2.getMarker("CustomSpot", "behindDoor");
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                var markerBehindDoorCx: Int = markerBehindDoor.cx;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cx = markerBehindDoorCx + roomAt3.x;
                var markerBehindDoorCy: Int = markerBehindDoor.cy;
                var roomAt4: Room;
                if (this._level == null) {
                    roomAt4 = null;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cy = markerBehindDoorCy + roomAt4.y;
                var cd4: tool.Cooldown = this.cd;
                cd4._setF(-1732247552, 3.0 * this.cd.baseFps, false);
                var cd5: tool.Cooldown = this.cd;
                cd5._setF(-1746927616, 99999.0 * this.cd.baseFps, false);
                var cd6: tool.Cooldown = this.cd;
                cd6._setF(-1744830464, 99999.0 * this.cd.baseFps, false);
                var amazonTacticCd2: tool.Cooldown = this.manager.amazonTactic.cd;
                amazonTacticCd2._unsetK(1042284544);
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
                return false;
            }
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        if (this.inFirstBossFight || this.inSecondBossFight) {
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(-1744830464, 99999.0 * this.cd.baseFps, false);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tpAwayFromHeroBool = false; }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                if (Std.is(this.manager.activeAmazon[0].amazon, en.mob.AmazonSurvival)) {
                    gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null); }, 0, null);
                    gc.cm.__add(function(): Void { this.startPotionAnim(); }, 0, null);
                    gc.cm.__add(function(): Void {
                    }, 800, null);
                }
            }
            gc.cm.__add(function(): Void { this.drinkPotion(); }, 0, null);
            gc.cm.__add(function(): Void {
            }, 400, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            }
            if (this.manager.amazonTactic != null && this.manager.amazonTactic.cd != null) {
                if (this.manager.amazonTactic.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(function(): Void { this.manager.amazonTactic.drinkPotion(); }, 0, null);
                    if (this.inSecondBossFight) {
                        gc.cm.__add(function(): Void { this.manager.amazonTactic.secondBossFightPotionTaken = true; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonTactic.inSecondBossFight = false; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonTactic.tpAwayFromHeroBool = false; }, 0, null);
                    }
                }
                var amazonTacticCx: Float = this.manager.amazonTactic.cx;
                var amazonTacticCy: Float = this.manager.amazonTactic.cy;
                var cx2: Float = this.cx;
                var cy2: Float = this.cy;
                if (Math.sqrt((amazonTacticCx - cx2) * (amazonTacticCx - cx2) + (amazonTacticCy - cy2) * (amazonTacticCy - cy2)) > 16.0) {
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
                gc.cm.__add(function(): Void {
                }, 500, null);
            }
            gc.cm.__add(function(): Void {
            }, 1000, null);
            if (this.inFirstBossFight || this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.endBossFight(0.1); }, 0, null);
                if (this.manager.amazonTactic != null && this.manager.amazonTactic.cd != null && this.manager.amazonTactic.cd.fastCheck.exists(-1746927616)) {
                    gc.cm.__add(function(): Void { this.manager.amazonTactic.interruptSkills(); }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonTactic.unlockAi(); }, 0, null);
                    gc.cm.__add(function() {
        var amazonTacticCd: tool.Cooldown = this.manager.amazonTactic.cd;
        amazonTacticCd._unsetK(-1746927616);
    }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonTactic.endBossFight(0.1); }, 0, null);
                }
            }
            gc.cm.__add(function(): Void { this.manager.fireScroll = false; }, 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var managerCd: tool.Cooldown = this.manager.cd;
        managerCd._setF(-1723858944, 3.0 * this.manager.cd.baseFps, false);
    }, 0, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            } else {
                if (this.inFirstBossFight) {
                    gc.cm.__add(function(): Void { this.firstBossFightPotionTaken = true; }, 0, null);
                }
            }
            gc.cm.__add(function(): Void {
            }, 500, null);
            gc.cm.__add(function(): Void { this.cleanDOT(); }, 0, null);
            if (this.inFirstBossFight) {
                gc.cm.__add(function(): Void { this.inFirstBossFight = false; }, 0, null);
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
            }
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function() {
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(rpZoom: Dynamic): Void { viewport.set_zoom(cast(rpZoom, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { this.unlockAi(); }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
            gc.cm.__add(function(): Void { this.endPotionAnim(); }, 0, null);
        } else {
            gc.cm.__add(function(): Void { this.startDeathAnim(); }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                gc.cm.__add(function(): Void {
                    this.spr.get_anim().play("death", null, null).onEnd(() -> gc.cm.signal("deathAnim")).stopOnLastFrame();
                }, 0, null);
                gc.cm.__add(function(): Void {
                }, 0, "deathAnim");
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            } else {
                gc.cm.__add(function(): Void { this.checkForBossRushEnrage(); }, 0, null);
                gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null).stopOnLastFrame(); }, 0, null);
                gc.cm.__add(function(): Void {
                }, 1300, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            }
            gc.cm.__add(function(): Void {
            }, 350, null);
            gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
            gc.cm.__add(function(): Void { this.kill(); }, 0, null);
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        }
        return true;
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

    public override function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("Servante", "bossRushHard", null);
        if (bossRushProps.buff != null) {
            this.survivalBossRushModifiers.ccChargeMultiplier = cast(bossRushProps.buff, Float);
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
        return en.mob.AmazonSurvival.__eclids;
    }
}

class AmazonSurvivalChain extends tool.Chain {
    public function new() {
        super(Assets.gameElements, null, (null : Null<h3d.mat.Texture>));
    }

    public override function createSegment(_lastsegmentLenght: Null<Int>): tool.Chain.ChainSegment {
        return new tool.Chain.ChainSegment(this, this.segmentLength, this.lib, "servanteChain");
    }
}
