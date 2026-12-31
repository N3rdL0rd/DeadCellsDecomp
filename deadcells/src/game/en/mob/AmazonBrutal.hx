// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

class AmazonBrutal extends en.mob.AmazonBase {
    @:generated public static var __eclids: Array<Int> = [38651, 31269, 32068, 38538];

    public var tryToPreventDeathBool: Bool = false;
    @:s public var forcedTp: Bool = false;
    @:s public var earlyDashPhase: Bool = false;
    public var skillsPattern: Array<String> = ["dashAtk", "dashAtk", "melee"];
    public var targetWall: { var cx: Int; var cy: Int; var h: Int; };
    @:s public var targetWallPos: { var x: Int; var y: Int; };
    public var cineTargetWallPos: { var x: Int; var y: Int; };
    public var lastWall: { var cx: Int; var cy: Int; var h: Int; } = null;
    @:s public var walking: Bool = false;
    @:s public var wallSide: String = "";
    @:s public var spotInBossRoom: tool.CPoint;
    public var infTeleport: Rows.MobSkillRow;
    public var hitCountOnDash: Int = 0;
    public var stoppedDashFromFrost: Bool = false;
    @:s public var brutalBossRushModifiers: { var dashChargeMultiplier: Float; var dashSpeedMultiplier: Float; };
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "AmazonBrutal", dmgTier, lifeTier, reveal);
        this.isAlwaysUpdated = true;
        this.hei = 52.800000000000004;
        this.radius = 36.0;
        this.brutalBossRushModifiers = { dashSpeedMultiplier: 1.0, dashChargeMultiplier: 1.0 };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonBrutal {
        var e: en.mob.AmazonBrutal = new en.mob.AmazonBrutal(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.setAffectS(64, 99999.0);
    }

    public override function registerToManager(): Void {
        this.manager.amazonBrutal = this;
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
        var get2: SpriteLib = Assets.lib.get("atlas/ServanteC.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ServanteC0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("ServanteC", "default", null);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var get2m: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            get2m = this._level == null ? null : this._level.map;
            if (get2m != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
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
        if (!flag && !this.dashPhase && !this.hasSkillCharging()) {
            return !this.onWall;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280));
        this.spr.get_anim().registerStateAnim("rise", 8, null, function(): Bool {
        var flag: Bool;
        var get2m: LevelMap;
        var levelMap4: LevelMap;
        var levelMap2: LevelMap;
        var levelMap5: LevelMap;
        if (this._level != null) {
            get2m = this._level == null ? null : this._level.map;
            if (get2m != null) {
                levelMap4 = this._level == null ? null : this._level.map;
                if (levelMap4.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap5 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap5 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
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
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 4, null, function(): Bool {
        if (this.isWalking()) {
            return !this.dashPhase;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> !this.dashPhase);
        var spr: libs.heaps.slib.AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                spr.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
        this.spr.get_anim().play("sit", null, null).loop(null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var playCcAtkBump: ((Rows.MobSkillRow) -> Void) = function(inf) {
        var cdInst: tool.Cooldown.ToolCdInst;
        var speedBump: Null<Float> = inf.props.bump;
        if (this.inBossRoom()) {
            speedBump = cast(inf.props.bump, Float) + 0.4;
            var arg0Cd: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1688207360);
            if (!(get2 != null && frames < get2.frames && false)) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(1688207360, frames);
                        arg0Cd.fastCheck.set(1688207360, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        }
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float = (gameHero.cx + gameHero.xr) * 24.0 - (this.cx + this.xr) * 24.0;
        var distWithHero: Float = (value < 0.0 ? -value : value) * 0.041666666666666664;
        var distCoeff: Float = (distWithHero - cast(inf.props.triggerDelay, Float)) / (cast(inf.props.triggerDelay2, Float) - cast(inf.props.triggerDelay, Float));
        distCoeff = (distCoeff < 0.0 ? 0.0 : (distCoeff > 1.0 ? 1.0 : distCoeff));
        this.bump(cast(speedBump, Float) * this.dir * distCoeff, 0.0, null);
    };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("atkC");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = 96.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a.areas.push(area);
        a.canUse = () -> !this._level.game.hasCinematic();
        a.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.lookAt(this.aTarget);
        this.spr.get_anim().play("atkC", null, null);
        a.playChargeSfx(null, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        playCcAtkBump(inf);
        a.playReleaseSfx(null, null);
        return;
    };
        a.fxStartFrame = 10;
        a.dynOnFxFrame = () -> {
            var p = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteCAtkC", (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), this.dir, 1.0, a.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a.dynOnExecute = function(arg: Float): Void {
            var cd2: tool.Cooldown = this.cd;
            var bossRushModifiers: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
            var stunTime: Float;
            if (bossRushModifiers.enabled && !this.bossRushModifiers.modifiersEnabled) {
                    stunTime = cast(inf.props.stunTime, Float) * 1.4;
                } else {
                    stunTime = cast(inf.props.stunTime, Float);
            }
            cd2._setF(618659840, stunTime * this.cd.baseFps, false);
            var activeAmazonLength: Int = this.manager.activeAmazon.length;
            if (activeAmazonLength == 1) {
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(-1721761792, cast(inf.props.stunTime, Float) * this.cd.baseFps, false);
            }
            this.move.stop();
        };
        a.dynOnTouchEntity = function(arg: Entity): Void {
            var power: Dynamic = inf.power;
            var n: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, n);
            tool.atk.AttackUtils.hit(a, arg);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("atkB");
        var a1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var w = inf1.radius * 24.0;
        var h = 48.0;
        var area1: tool.Area = new tool.Area(w, h);
        area1.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a1.areas.push(area1);
        a1.canUse = () -> !this._level.game.hasCinematic();
        a1.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.lookAt(this.aTarget);
        this.spr.get_anim().play("atkB", null, null);
        a1.playChargeSfx(null, null);
        return;
    };
        a1.dynOnAttackAnim = () -> {
        playCcAtkBump(inf1);
        a1.playReleaseSfx(null, null);
        return;
    };
        a1.fxStartFrame = 12;
        a1.dynOnFxFrame = () -> {
            var p = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteCAtkB", (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), this.dir, 1.0, a1.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a1.dynOnChargeComplete = function() {
        var oldSkill: OldSkill = this.getOldSkill("atkC");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "atkC";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
    };
        a1.dynOnTouchEntity = (inf) -> {
        var power: Dynamic = inf1.power;
        var n: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, n);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("atkA");
        var a2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        var w = inf2.radius * 24.0;
        var h = 48.0;
        var area11: tool.Area = new tool.Area(w, h);
        area11.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a2.areas.push(area11);
        a2.canUse = () -> !this._level.game.hasCinematic();
        a2.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.spr.get_anim().play("atkA", null, null);
        a2.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        a2.dynOnAttackAnim = () -> {
        playCcAtkBump(inf2);
        a2.playReleaseSfx(null, null);
        return;
    };
        a2.fxStartFrame = 12;
        a2.dynOnFxFrame = () -> {
            var p = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteCAtkA", (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), this.dir, 1.0, a2.getCastSpeed());
        this._level.fx.attachToEntity(p, this, null, null);
        return;
    };
        a2.dynOnChargeComplete = function() {
        var oldSkill: OldSkill = this.getOldSkill("atkB");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "atkB";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
    };
        a2.dynOnTouchEntity = (inf) -> {
        var power: Dynamic = inf2.power;
        var n: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, n);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("dashAtk");
        var a3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var distToTarget: Float = 0.0;
        var angleToTarget: Float = 0.0;
        var fxStartY: Float = 0.0;
        var spinFeedbackStarted: Bool = false;
        var startSpinFeedback: (Void -> Void) = function(): Void {
                if (spinFeedbackStarted) {
                    return;
                }
                spinFeedbackStarted = true;
                a3.playReleaseSfx(null, function(): Bool {
                if (!this.spinning) {
                    var oldSkill = this.getOldSkill("dashAtk");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "dashAtk";
                    }
            return Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0;
            }
                    return true;
            }, true);
        };
        a3.dynOnChargeStart = () -> {
        spinFeedbackStarted = false;
            a3.setChargeMul(this.bossRushModifiers.modifiersEnabled ? this.brutalBossRushModifiers.dashChargeMultiplier : 1.0);
        this.spr.get_anim().play("wallJump", null, null).onEnd(startSpinFeedback);
        this.spr.get_anim().play(inf3.execAnim, 99999, true);
        a3.playChargeSfx(null, null);
        var value2: Float = 3.141592653589793 + Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.targetWallPos.y * 24, (this.cx + this.xr) * 24.0 - this.targetWallPos.x * 24);
        angleToTarget = value2;
        var value3: Float = this.cx + this.xr;
        var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var value5: Float = this.targetWallPos.x + 0.5;
        var value6: Float = this.targetWallPos.y + 0.5;
        var value7: Float = Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6));
        distToTarget = value7;
        fxStartY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return;
    };
        a3.dynOnCharging = (inf) -> {
        var propsTriggerDelay: Float = cast(inf3.props.triggerDelay, Float);
        if (propsTriggerDelay < inf) {
            this._level.fx.amazonBrutalDash((this.cx + this.xr) * 24.0, fxStartY, distToTarget * 24.0, angleToTarget, inf, 15637265);
        }
        return;
    };
        a3.dynOnExecute = (this_) -> {
        this.earlyDashPhase = false;
        this.spinning = true;
        this.onWall = false;
        startSpinFeedback();
        return;
    };
        this.infTeleport = super.getOldSkillInfos("teleport");
        var s: OldSkill = super.createOldSkill(this.infTeleport.id, function(_arg: Float) {
        this.earlyDashPhase = false;
        this.interruptRunningEliteSkills();
    });
        s.ignoreUnconsciousness = true;
        s.ignoreInterrupt = true;
        s.useSoundsFromMob(this.infTeleport);
        s.setTimers(this.infTeleport.charge, this.infTeleport.coolDown, null);
        s.dynOnCharging = function(r: Float) {
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (r > 0.3 && !this.onWall) {
            this.spr.get_anim().play(this.infTeleport.chargeAnim, null, null);
        }
        var flag: Bool;
        if (r >= 0.4) {
            var arg0Cd: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            var flag2: Bool;
            if (arg0Cd.fastCheck.exists(-1740636160)) {
                flag2 = true;
            } else {
                    arg0Cd._setF(-1740636160, cdBaseFps, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this, null, 16776960, cast 1, this.infTeleport.charge * 0.8, false);
            var x: Float = (this.teleportTo.cx + 0.5) * 24.0;
            var y: Float = (this.teleportTo.cy + 1) * 24;
            o.x = x;
            o.y = y;
            this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
        }
        this._level.fx.chargeCaster(this, r, 15286550);
    };
        s.dynOnInterrupt = function(_arg): Void { this.tpResistance(false); };
        s.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.tpResistance(true);
        this.cd._setF(1061158912, (this.infTeleport.charge + this.infTeleport.coolDown) * this.cd.baseFps, false);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(-1719664640);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(-1717567488);
        if (this.onWall) {
            this.spr.get_anim().play("wallJump", null, null);
        } else {
            this.spr.get_anim().play(this.infTeleport.chargeAnim, null, null);
        }
        if (this.teleportTo == null) {
            this.teleportTo = new tool.CPoint(0, 0);
        }
        var fledChase: Bool = this.fledChase;
        if (fledChase) {
            var teleportTo: tool.CPoint = this.teleportTo;
            var chaseFleeSpotX: Int = this.manager.getChaseFleeSpotX(2);
            var chaseFleeSpotY: Int = this.manager.getChaseFleeSpotY(2);
            teleportTo.cx = chaseFleeSpotX;
            teleportTo.cy = chaseFleeSpotY;
        } else {
            fledChase = this.tpAwayFromHeroBool;
            if (fledChase) {
                this.pickASpotToTP(this.endBossFightBool);
                this.endBossFightBool = false;
                this.tpAwayFromHeroBool = false;
                this.spinning = false;
                this.dashPhase = false;
                this.walking = false;
            } else {
                var skillsPattern: String;
            if (this.inBossRoom() && this.skillsPattern[this.currentSkill] != "dashAtk") {
                        this.teleportCloseToHero(true);
                    } else {
                        if (this.cd.fastCheck.exists(1056964608)) {
                            skillsPattern = this.skillsPattern[this.currentSkill];
                            if (skillsPattern == "dashAtk") {
                                this.findSpotInBossRoom();
                                this.teleportTo.cx = this.spotInBossRoom.cx;
                                this.teleportTo.cy = this.spotInBossRoom.cy;
                            }
                        }
                }
            }
        }
            var dir = (this.teleportTo.cx > this.cx ? 1 : (this.teleportTo.cx < this.cx ? -1 : this.dir));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 9711313);
        if (this.inBossRoom()) {
            this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
        }
            var d = s.chargeF > 0.0 ? s.framesToSec(s.chargeF) : 0.0;
        this._level.fx.teleportArrival((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, d, 15286550);
        this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 15286550, d * 0.7, d * 0.3);
        return;
    };
        s.dynOnChargeComplete = function(): Void {
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0 * 24.0, ((this.teleportTo.cy + 0.5) * 24.0 + 1.0) * 24.0 - this.hei * 0.5, 16612096);
            this.spr.get_anim().play(this.infTeleport.execAnim, null, null).onEnd(() -> this.spr.get_anim().stopWithStateAnims());
            if (this.tpAwayFromHeroBool || this.fledChase) {
                    s.playReleaseSfx(null, null);
                    this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                } else {
                    this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                    s.playReleaseSfx(null, null);
                }
            this.nextIsTPBool = false;
            this.onWall = false;
            var skillsPattern2: String;
            var cd: tool.Cooldown;
            if (this.cd.fastCheck.exists(1056964608) || this.cd.fastCheck.exists(153092096)) {
                    skillsPattern2 = this.skillsPattern[this.currentSkill];
                    if (skillsPattern2 == "dashAtk") {
                        this.startClimbing();
                        cd = this.cd;
                        cd._unsetK(1056964608);
                    }
                }
            this.tpResistance(false);
            if (!this.onWall) {
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(618659840, cast(this.infTeleport.props.stunTime, Float) * this.cd.baseFps, false);
            }
            this.unlockAi();
        };
    }

    public function findSpotInBossRoom(): Void {
        if (this.spotInBossRoom == null) {
            this.spotInBossRoom = new tool.CPoint(0, 0);
        }
        var gameHero: en.Hero = this._level.game.hero;
        var roomAt: Room;
        if (gameHero._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
            roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
        }
        if (roomAt == null) {
            tool.log.LogUtils.logWarning("Hero not in a room when searching for a spot", cast { fileName: "src/en/mob/AmazonBrutal.hx", lineNumber: 384, className: "en.mob.AmazonBrutal", methodName: "findSpotInBossRoom" });
            return;
        }
        var gameHero2: en.Hero = this._level.game.hero;
        var roomAt2: Room;
        if (gameHero2._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (gameHero2._level == null ? null : gameHero2._level.map);
            roomAt2 = levelMap2.getRoomAt(gameHero2.cx, gameHero2.cy);
        }
        var markerDashMode: Marker = roomAt2.getMarker("CustomEntity", "dashMode", false);
        var gameHero3: en.Hero = this._level.game.hero;
        var heroCy: Int = this._level.game.hero.cy;
        var roomAt3: Room;
        if (gameHero3._level == null) {
            roomAt3 = null;
        } else {
            var levelMap3: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
            roomAt3 = levelMap3.getRoomAt(gameHero3.cx, gameHero3.cy);
        }
        if (heroCy < roomAt3.y + markerDashMode.cy + markerDashMode.height - 4) {
            var gameHero5: en.Hero = this._level.game.hero;
            var roomAt4: Room;
            if (gameHero5._level == null) {
                roomAt4 = null;
            } else {
                var levelMap4: LevelMap = (gameHero5._level == null ? null : gameHero5._level.map);
                roomAt4 = levelMap4.getRoomAt(gameHero5.cx, gameHero5.cy);
            }
            var n: Int = roomAt4.y + markerDashMode.cy + markerDashMode.height;
            var random2: Int = Std.random(3);
            this.spotInBossRoom.cy = n - 5 - random2;
        } else {
            var gameHero6: en.Hero = this._level.game.hero;
            var roomAt5: Room;
            if (gameHero6._level == null) {
                roomAt5 = null;
            } else {
                var levelMap5: LevelMap = (gameHero6._level == null ? null : gameHero6._level.map);
                roomAt5 = levelMap5.getRoomAt(gameHero6.cx, gameHero6.cy);
            }
            var n2: Int = roomAt5.y + markerDashMode.cy + markerDashMode.height;
            var random3: Int = Std.random(3);
            this.spotInBossRoom.cy = n2 - 2 - random3;
        }
        var gameHero7: en.Hero = this._level.game.hero;
        var cx2: Float = this.cx;
        var roomAt6: Room;
        if (gameHero7._level == null) {
            roomAt6 = null;
        } else {
            var levelMap6: LevelMap = (gameHero7._level == null ? null : gameHero7._level.map);
            roomAt6 = levelMap6.getRoomAt(gameHero7.cx, gameHero7.cy);
        }
        var value: Float = roomAt6.x + markerDashMode.cx;
        if (value + markerDashMode.width / 2.0 < cx2) {
            var gameHero4: en.Hero = this._level.game.hero;
            var roomAt7: Room;
            if (gameHero4._level == null) {
                roomAt7 = null;
            } else {
                var levelMap7: LevelMap = (gameHero4._level == null ? null : gameHero4._level.map);
                roomAt7 = levelMap7.getRoomAt(gameHero4.cx, gameHero4.cy);
            }
            this.spotInBossRoom.cx = roomAt7.x + markerDashMode.cx + 1;
        } else {
            var gameHero8: en.Hero = this._level.game.hero;
            var roomAt8: Room;
            if (gameHero8._level == null) {
                roomAt8 = null;
            } else {
                var levelMap8: LevelMap = (gameHero8._level == null ? null : gameHero8._level.map);
                roomAt8 = levelMap8.getRoomAt(gameHero8.cx, gameHero8.cy);
            }
            var spotInBossRoom: tool.CPoint = this.spotInBossRoom;
            var n3: Int = roomAt8.x + markerDashMode.cx;
            spotInBossRoom.cx = n3 + markerDashMode.width - 1;
        }
        this.targetWall = { cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 };
        this.getWallPosition();
    }

    public function getWallPosition(): { var x: Int; var y: Int; } {
        var offsetX: Int = 0;
        var map2: LevelMap = this._level.map;
        var n: Int = this.targetWall.cx - 1;
        var targetWallCy: Int = this.targetWall.cy;
        if (map2.hasColl(n, targetWallCy)) {
            offsetX = 0;
        } else {
            var map3: LevelMap = this._level.map;
            var n2: Int = this.targetWall.cx + 1;
            var targetWallCy2: Int = this.targetWall.cy;
            if (map3.hasColl(n2, targetWallCy2)) {
                offsetX = -1;
            }
        }
        if (offsetX == 0) {
            if (this._level.game.hero.cx < this.targetWall.cx) {
                offsetX = -1;
            } else {
                if (this.targetWall.cx < this._level.game.hero.cx) {
                    offsetX = 0;
                } else {
                    if (this.targetWall.cx < this.cx) {
                        offsetX = 0;
                    } else {
                        if (this.cx < this.targetWall.cx) {
                            offsetX = -1;
                        } else {
                            if (this.cx == this.targetWall.cx) {
                                return null;
                            }
                        }
                    }
                }
            }
        }
        if (offsetX == 0) {
            this.wallSide = "left";
        }
        if (offsetX == -1) {
            this.wallSide = "right";
        }
        var value: Float = this.targetWall.h / 2.0;
        return { x: this.targetWall.cx + offsetX, y: this.targetWall.cy + Std.int(value) };
    }

    public function startClimbing(): Void {
        if (!this.cd.fastCheck.exists(-1715470336)) {
            super.cancelVelocities();
            this.ignoreGround = null;
            super.disableRepellingForS(99999.0, true);
            this.hasGravity = false;
            this.spr.get_anim().play("wallLand", null, null).stopOnLastFrame();
            if (this.wallSide == "right") {
                var dir2 = -1;
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
            } else if (this.wallSide == "left") {
                var dir3 = 1;
                if (this.onDirChange != null && this.dir != dir3) {
                    this.onDirChange(dir3);
                }
                @:bypassAccessor this.dir = dir3;
            }
            this.onWall = true;
            if (this.nextIsTPBool) {
                super.tpAwayFromHero(0.1, true);
                return;
            }
            if (!this.cd.fastCheck.exists(153092096)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-1715470336, 0.2 * this.cd.baseFps, false);
            }
        }
    }

    public function nextSkill(): Void {
        this.hitCountOnDash = 0;
        this.currentSkill++;
        if (this.currentSkill > this.skillsPattern.length - 1) {
            this.currentSkill = 0;
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "nextIsDash":
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
            case "nextIsDashFromHeroAir":
                this.currentSkill = 0;
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(-1719664640);
            case "nextSkill":
                var cd4: tool.Cooldown = this.cd;
                cd4._unsetK(618659840);
                this.nextSkill();
            case "tpAway":
                if (this._level.game.hasCinematic()) {
                    return;
                }
                super.removeAllAffects(8);
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                super.getOldSkill("teleport").prepare(null);
                if (this.manager.activeAmazon.length > 1) {
                    this.nextSkill();
                }
            case "tpInsideBossRoom":
                if (!super.insideRoom() && !this.cd.fastCheck.exists(1048576000)) {
                    super.unlockAi();
                    this.tpAwayFromHeroBool = false;
                    super.getOldSkill("teleport").prepare(null);
                }
            case "wallLandCd":
                if (this.manager.activeAmazon.length == 1) {
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cd5._setF(-1721761792, cast(this._infos.props.duration, Float) * cd3.baseFps, false);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    var cd7: tool.Cooldown;
                    cd7 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cd6._setF(618659840, cast(this._infos.props.duration, Float) * cd7.baseFps, false);
                }
            case "wantCcAttack":
                this.currentSkill = 0;
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                var cd8: tool.Cooldown = this.cd;
                cd8._unsetK(-1717567488);
        }
    }

    public function stopDashPhase(): Void {
        if (this.onWall || this.dashPhase) {
            this.move.stop();
            super.enableAllPhysics();
            if (this.onWall) {
                this.onWall = false;
            }
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(153092096);
            this.allowHitOverlapAnims = true;
            this.spinning = false;
            this.earlyDashPhase = false;
            this.dashPhase = false;
            this.collisionMode = CollisionMode.Normal;
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(155189248, 3.0 * this.cd.baseFps, false);
            if (!this.stoppedDashFromFrost) {
                this.spr.get_anim().stopWithStateAnims();
            } else {
                this.stoppedDashFromFrost = false;
            }
        }
    }

    public function startDashPhase(_targetWall: { var cx: Int; var cy: Int; var h: Int; }, forceTP: Bool = false): Void {
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var infTeleportCharge2: Float;
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var infTeleportCharge: Float;
        this.earlyDashPhase = true;
        super.disableAllPhysics(true);
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.99;
        this.targetWallPos = this.getWallPosition();
        if (!this.dashPhase && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.dashPhase = true;
            this.onWall = true;
            if (this.manager.activeAmazon.length != 1 && !forceTP && (!this.cd.fastCheck.exists(155189248) || this.manager.activeAmazon.length == 1)) {
                if (this.manager.activeAmazon.length != 1) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    infTeleportCharge2 = this.infTeleport.charge;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cd4._setF(153092096, (infTeleportCharge2 + cast(this._infos.props.duration, Float)) * cd5.baseFps, false);
                    return;
                }
            } else {
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                this.teleportTo.cx = this.spotInBossRoom.cx;
                this.teleportTo.cy = this.spotInBossRoom.cy;
                cd3 = this.cd;
                cd2 = this.cd;
                infTeleportCharge = this.infTeleport.charge;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                cd3._setF(153092096, (infTeleportCharge + cast(this._infos.props.duration, Float)) * cd2.baseFps, false);
                if (this.cd.fastCheck.exists(155189248)) {
                    this.startClimbing();
                }
                super.getOldSkill("teleport").prepare(null);
                return;
            }
        }
        this.dashPhase = true;
        this.allowHitOverlapAnims = false;
        super.unlockAi();
        super.lookAtDelayed(this.aTarget);
        this.lastWall = _targetWall;
        this.targetWall = _targetWall;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.getDashSpeed();
        var oldSkill: OldSkill = super.getOldSkill("dashAtk");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "dashAtk";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
    }

    public function getDashSpeed(): Float {
        var propsSpeed: Float = cast(super.getOldSkillInfos("dashAtk").props.speed, Float);
        var dashSpeedMultiplier: Float = (this.bossRushModifiers.modifiersEnabled ? this.brutalBossRushModifiers.dashSpeedMultiplier : 1.0);
        return propsSpeed * dashSpeedMultiplier;
    }

    public function forceMeleePhase(): Void {
        this.currentSkill = 2;
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function canBeBreach(a: tool.atk.AttackData): Bool {
        if (super.hasSkillCharging() || this.dashPhase) {
            if (this.affects[42].length <= 0 && a.dmgType == DamageType.Physical) {
                return true;
            }
        }
        return false;
    }

    public override function getChargingOldSkill(): OldSkill {
        if (this.dashPhase) {
            return super.getOldSkill("dashAtk");
        }
        return super.getChargingOldSkill();
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        var stopDashAndNextAtkIfAlone: (Void -> Void) = function() {
        this.stopDashPhase();
        if (this.manager.activeAmazon.length == 1) {
            this.nextSkill();
        }
    };
        if (this.spinning) {
            switch (x) {
                case 8:
                    if (sec < 0.5) {
                        return;
                    }
                    stopDashAndNextAtkIfAlone();
                case 15:
                    super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
                    return;
                case 23:
                    if (sec < 0.5) {
                        return;
                    }
                    this.stoppedDashFromFrost = true;
                    stopDashAndNextAtkIfAlone();
                default:
            }
        }
        super.setAffectS(x, sec, val, ignoreResist);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (super.isOpponent(e) && e._targetable && this.spinning && !e.cd._hasSetF(1650458624, e.cd.baseFps, false)) {
            tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("dashAtk").power, null, e);
        }
    }

    public override function behaviourAi(): Void {
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.didIntroduce) {
            return;
        }
        if (this.manager.activeAmazon.length == 1 && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.behaviourAloneBossFight();
        } else {
            this.duringChaseOrBossFightWithSisters();
        }
    }

    public function behaviourAloneBossFight(): Void {
        if (!this.cd.fastCheck.exists(1042284544) && !this.cd.fastCheck.exists(618659840) && !this._level.game.hasCinematic()) {
            if (!super.insideRoom() && !this.cd.fastCheck.exists(1056964608)) {
                super.tpInsideBossRoom(0.1);
                return;
            }
            if (this.skillsPattern[this.currentSkill] == "melee") {
                var flag: Bool;
                if (this._level != null) {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    if (levelMap != null) {
                        var levelMap2: LevelMap;
                        if (this._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = this._level.map;
                        }
                        var cx2: Int;
                        cx2 = this.cx;
                        var n: Int;
                        n = this.cy + 1;
                        var levelMap3: LevelMap;
                        var cx3: Int;
                        var cy2: Int;
                        if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                cx3 = this.cx;
                                cy2 = this.cy;
                                flag = cx3 >= 0 && cx3 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei && levelMap3.collisions[cx3 + cy2 * levelMap3.wid] & 512 != 0;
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
                if (!flag) {
                    var startedTeleport: Bool;
                    startedTeleport = this.forceTeleport();
                    if (!startedTeleport) {
                        if (!this.cd.fastCheck.exists(-1717567488)) {
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            cd2._setF(-1717567488, this.cd.baseFps, false);
                        }
                    } else {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3._unsetK(-1717567488);
                    }
                } else {
                    this.meleeAtk();
                    return;
                }
                return;
            }
            if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                this.findSpotInBossRoom();
                this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
                return;
            }
            if (this.dashPhase && !this.earlyDashPhase && !this.cd.fastCheck.exists(1061158912) && super.insideRoom() && this.spinning) {
                this.dashPhaseSpinning();
                return;
            }
            if (this.targetWallPos == null || !this.dashPhase && !this.onWall) {
                this.stopDashPhase();
            }
            if (!this.spinning && this.dashPhase && !this.earlyDashPhase && !this.onWall) {
                this.stopDashPhase();
                this.forceMeleePhase();
                return;
            }
            if (!this.walking && !this.forcedTp && this.onWall && this.dashPhase && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                this.stopDashPhase();
                this.forceMeleePhase();
                return;
            }
            return;
        } else {
            return;
        }
    }

    public function duringChaseOrBossFightWithSisters(): Void {
        if (this.cd.fastCheck.exists(618659840)) {
            return;
        }
        if (this.cd.fastCheck.exists(1048576000)) {
            return;
        }
        if (this.dashPhase && !this.earlyDashPhase && !this.cd.fastCheck.exists(1061158912) && super.insideRoom()) {
            this.dashPhaseSpinning();
        }
        if (this.nextIsTPBool && !this.dashPhase && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1061158912)) {
            super.tpAwayFromHero(0.1, true);
            return;
        }
        if (super.insideRoom() && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && this.tpAwayFromHeroBool && !this.cd.fastCheck.exists(1044381696) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1061158912)) {
            this.nextIsTPBool = true;
            return;
        }
        if (this.skillsPattern[this.currentSkill] == "melee") {
            this.meleeAtk();
            return;
        }
        if (this.targetWallPos == null && (this.dashPhase || this.onWall)) {
            this.stopDashPhase();
        }
        if (!(this.didIntroduce != false && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1048576000) && this.aTarget != null)) {
            return;
        } else {
            if (this.nemesisTarget == null) {
                super.setNemesisTarget(pr.Game.ME.hero);
            }
        }
        if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336) && super.insideRoom()) {
            this.findSpotInBossRoom();
            this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 });
            return;
        }
        if (!this.dashPhase) {
            var diffY: Int = this.cy - this.aTarget.cy;
            if (!super.inBossRoom()) {
                if (diffY > 2 || diffY < -6) {
                    var flag: Bool;
                    flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (flag && this.aTarget != null && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf() && super.getOldSkill("teleport").isReady()) {
                        if (this.hasFight) {
                            super.findTPSpotBehindHero(true);
                        } else {
                            super.pickASpotToTP(false);
                        }
                        if (this.teleportTo.cy != this.cy) {
                            super.getOldSkill("teleport").prepare(null);
                        }
                    }
                } else {
                    if (this.aTarget != null && super.canTeleportNow() && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf() && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000) && !this.cd._hasSetF(-2092957696, 0.3 * this.cd.baseFps, false) && !super.moveBlocked()) {
                        this.forceTeleport();
                    }
                }
            }
            if (this.aTarget != null && this.aTarget.get_pf() == super.get_pf()) {
                this.dy = 0.0;
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                var dir2: Int;
                dir2 = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
                if (Math.abs(this.aTarget.cx - this.cx) < 5.0 && super.hasSkillCharging() == false && this.queuedOldSkill == null) {
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("atkA");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "atkA";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                } else {
                    if (super.get_pf() != null) {
                        this.move.goto(this.aTarget.cx, super.get_pf().walkY);
                    }
                }
            } else {
                if (this.aTarget != null) {
                    var value: Float;
                    value = this.cx - this.aTarget.cx;
                    if ((value < 0.0 ? -value : value) <= 3.0) {
                        this.move.stop();
                    } else {
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var dir3: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                        var value2: Float;
                        if (super.get_pf() == null) {
                            value2 = 0.0;
                        } else {
                            var value3: Float;
                            value3 = this.cx + this.xr;
                            var left: Int;
                            if (dir3 == -1) {
                                left = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var value4: Float;
                            value4 = value3 - left;
                            value2 = (value4 < 0.0 ? -value4 : value4);
                        }
                        if (value2 <= 1.0) {
                            super.lookAtDelayed(this.aTarget);
                            super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                        } else {
                            if (super.get_pf() != null) {
                                var move: tool.AutoMove;
                                move = this.move;
                                var pf2: Platform;
                                pf2 = super.get_pf();
                                var aTarget4: Entity;
                                aTarget4 = this.aTarget;
                                move.goto(((aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)) == -1 ? pf2.left : pf2.left + pf2.wid - 1), super.get_pf().walkY);
                            }
                        }
                    }
                }
            }
        }
        if (this.dashPhase && !this.onWall && !super.insideRoom() && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
            this.stopDashPhase();
        }
    }

    public function meleeAtk(): Void {
        if (this.aTarget != null && !this._level.game.hasCinematic()) {
            if (this.dashPhase) {
                this.stopDashPhase();
                super.tpInsideBossRoom(0.1);
                return;
            }
            this.dy = 0.0;
            var is2: Bool = Std.is(this.move, tool.mv.MobWalk);
            if (!is2) {
                this.move = new tool.mv.MobWalk(this);
                this.hasGravity = true;
            }
            if (Math.abs(this.aTarget.cy + this.aTarget.yr - (this.cy + this.yr)) <= 2.5 || Math.abs(this.aTarget.cx + this.aTarget.xr - (this.cx + this.xr)) > 0.7) {
                if (this.aTarget.cx + this.aTarget.xr < this.cx + this.xr) {
                    var rtDirection = -1;
                    if (this.onDirChange != null && this.dir != rtDirection) {
                        this.onDirChange(rtDirection);
                    }
                    @:bypassAccessor this.dir = rtDirection;
                } else {
                    var rtDirection = 1;
                    if (this.onDirChange != null && this.dir != rtDirection) {
                        this.onDirChange(rtDirection);
                    }
                    @:bypassAccessor this.dir = rtDirection;
                }
            } else {
                var flag: Bool;
                if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !this.cd.fastCheck.exists(1042284544) && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(1048576000) && this.aTarget != null) {
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    flag = gameHero._level != null && (gameHero._level == null ? null : gameHero._level.map) != null && ((gameHero._level == null ? null : gameHero._level.map).hasColl(gameHero.cx, gameHero.cy + 1) && gameHero.yr >= (gameHero._level == null ? null : gameHero._level.map).getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr) && gameHero.dy == 0.0 || !gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1 && ({ var slopeMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map); var slopeX: Int = gameHero.cx; var slopeY: Int = gameHero.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                } else {
                    flag = false;
                }
                if (flag) {
                    this.nextSkill();
                    this.walking = false;
                    if (this.skillsPattern[this.currentSkill] == "dashAtk" && (!this.dashPhase || this.onWall && !this.earlyDashPhase) && !this.cd.fastCheck.exists(153092096) && !this.cd.fastCheck.exists(-1715470336)) {
                        this.findSpotInBossRoom();
                        this.startDashPhase({ cx: this.spotInBossRoom.cx, cy: this.spotInBossRoom.cy, h: 1 }, true);
                    }
                    return;
                }
            }
            if (super.insideRoom() && this.queuedOldSkill == null) {
                if (!this.cd.fastCheck.exists(-1719664640)) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(-1719664640, 2.5 * this.cd.baseFps, false);
                }
                if (this.aTarget.get_pf() == super.get_pf() && Math.abs(this.aTarget.cx - this.cx) < 5.0 && !super.hasSkillCharging()) {
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("atkA");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "atkA";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    cd3._unsetK(-1717567488);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._unsetK(-1719664640);
                } else {
                    if (Math.abs(this.aTarget.cx - this.cx) < 5.0) {
                        var anim: AnimManager;
                        anim = this.spr.get_anim();
                        var group: String;
                        if (!anim.destroyed && anim.stack.length > 0) {
                            group = anim.stack[0].group;
                        } else {
                            group = null;
                        }
                        if (group == "run") {
                            this.spr.get_anim().stopWithStateAnims();
                        }
                        if (!this.cd.fastCheck.exists(-1717567488)) {
                            var cd5: tool.Cooldown;
                            cd5 = this.cd;
                            cd5._setF(-1717567488, this.cd.baseFps, false);
                        }
                        return;
                    }
                    var dir: Int;
                    dir = this.dir;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.dx = dir * cast(this._infos.props.speed, Float);
                    if (this.frict >= 0.99) {
                        super.enableAllPhysics();
                    }
                    if (this.cd.fastCheck.exists(-1717567488)) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        cd6._unsetK(-1717567488);
                    }
                    var anim2: AnimManager;
                    anim2 = this.spr.get_anim();
                    var group2: String;
                    if (!anim2.destroyed && anim2.stack.length > 0) {
                        group2 = anim2.stack[0].group;
                    } else {
                        group2 = null;
                    }
                    if (group2 != "run") {
                        this.walking = true;
                        this.spr.get_anim().play("run", null, null).loop(null);
                    }
                }
            }
            return;
        }
    }

    public function dashPhaseSpinning(): Void {
        if (!this.dashPhase || !this.spinning || this.targetWallPos == null) {
            return;
        }
        var is2: Bool = Std.is(this.move, tool.mv.MvFly);
        if (!is2) {
            this.move = new tool.mv.MvFly(this);
        }
        var offsetX: Int = 0;
        if (this.wallSide == "right") {
            offsetX = 1;
        } else {
            if (this.wallSide == "left") {
                offsetX = 0;
            }
        }
        var value: Float = (this.targetWallPos.x + offsetX) * 24;
        var value2: Float = this.cy * 24;
        var value3: Float = (this.cx + this.xr) * 24.0;
        var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (Math.sqrt((value3 - value) * (value3 - value) + (value4 - value2) * (value4 - value2)) <= 48.0) {
            super.cancelVelocities();
            super.setPosPixel((this.targetWallPos.x + offsetX) * 24, this.cy * 24);
            this.walking = false;
            this.spinning = false;
            this.move.stop();
            this.startClimbing();
        } else {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != "spinAtk") {
                this.spr.get_anim().play("spinAtk", null, null).loop(null);
            }
            this.move.gotoPixel((this.targetWallPos.x + offsetX) * 24, this.targetWallPos.y * 24, true);
        }
    }

    public function cineDashPhaseSpinning(): Void {
        if (!this.cd.fastCheck.exists(511705088)) {
            return;
        }
        var value: Float = this.cineTargetWallPos.x * 24;
        var value2: Float = this.cineTargetWallPos.y * 24;
        var value3: Float = (this.cx + this.xr) * 24.0;
        var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (Math.sqrt((value3 - value) * (value3 - value) + (value4 - value2) * (value4 - value2)) <= 48.0) {
            if (this.cd.fastCheck.exists(511705088)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(511705088);
            }
            super.cancelVelocities();
            this.hasGravity = true;
            this.move.stop();
            super.enableAllPhysics();
            this._level.viewport.shakeS(1.0, 0.2, 0.5);
            this.spr.get_anim().play("jumpLand", null, null).stopOnLastFrame();
            super.bump(0.7, 0.0, null);
            this.cineTargetWallPos = null;
        } else {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != "spinAtk") {
                this.spr.get_anim().play("spinAtk", null, null).loop(null);
            }
            this.move.gotoPixel(this.cineTargetWallPos.x * 24, this.cineTargetWallPos.y * 24, true);
        }
    }

    public function forceTeleport(): Bool {
        var amazon: en.mob.AmazonBrutal = this;
        var pfCells: Array<Int> = ([] : Array<Int>);
        if (this.aTarget != null && this.aTarget.get_pf() != null) {
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                var x2: Int;
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            for (i in 0...(dh.elementsCount)) {
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i];
                    all.score += (cast(dh.all[i].item, Int) == amazon.aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (i2 in 0...(dh.elementsCount)) {
                if (!dh.all[i2].out) {
                    var n: Int;
                    n = (cast(dh.all[i2].item, Int) : Int) - amazon.aTarget.cx;
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i2];
                    all2.score += ((n < 0 ? -n : n) < 3 ? -5.0 : 0.0);
                }
            }
            for (i3 in 0...(dh.elementsCount)) {
                if (!dh.all[i3].out) {
                    var item2: Int;
                    item2 = cast(dh.all[i3].item, Int);
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i3];
                    all3.score += (amazon.aTarget.dir == -1 && amazon.aTarget.cx < item2 || amazon.aTarget.dir == 1 && item2 < amazon.aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (i4 in 0...(dh.elementsCount)) {
                if (!dh.all[i4].out) {
                    var n2: Int;
                    n2 = (cast(dh.all[i4].item, Int) : Int) - amazon.aTarget.cx;
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i4];
                    all4.score += -(n2 < 0 ? -n2 : n2);
                }
            }
            for (sis in this.manager.activeAmazon) {
                if (sis != null && sis.amazon != this) {
                    for (i5 in 0...(dh.elementsCount)) {
                        if (!dh.all[i5].out) {
                            var item3: Int;
                            item3 = cast(dh.all[i5].item, Int);
                            var n3: Int;
                            n3 = item3 - (sis.amazon.cx : Int);
                            var n4: Int;
                            n4 = item3 - (sis.amazon.cx : Int);
                            var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                            all5 = dh.all[i5];
                            all5.score += 1.0 / ((n3 < 0 ? -n3 : n3) * (n4 < 0 ? -n4 : n4)) * -35.0;
                        }
                    }
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                this.walking = false;
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                var teleportTo: tool.CPoint;
                teleportTo = this.teleportTo;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                teleportTo.cx = cast(x1, Int);
                teleportTo.cy = walkY2;
                super.getOldSkill("teleport").prepare(null);
                return true;
            }
        }
        return false;
    }

    public function scream(): Void {
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_amazon_b_yell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function onLeaveMap(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(511705088)) {
            this.cineDashPhaseSpinning();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(597688320)) {
            flag = true;
        } else {
            cd2._setF(597688320, value, false);
            flag = false;
        }
        if (flag && this.cd.fastCheck.exists(1688207360)) {
            tool.OnionSkin.fromEntity(this, null, 16711680, 0.15);
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        var teleportSkill: OldSkill = super.getOldSkill("teleport");
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        if (this.spinning || this.onWall) {
            this.stopDashPhase();
        }
        super.cancelVelocities();
        super.setPosCase(this.cx + this.dir, this.cy, null, null);
        this.setAffectS(27, 99999.0);
        this.setAffectS(80, 99999.0);
        this.setAffectS(76, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        super.enableRepelling();
        super.enableAllPhysics();
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this.startDeathAnim(), 0, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(-1719664640);
    }, 0, null);
        gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._unsetK(-1717567488);
    }, 0, null);
        gc.cm.__add(function() {
        this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_defeat.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
    }, 0, null);
        if (this.manager.activeAmazon.length == 1) {
            gc.cm.__add(function() {
        this.spr.get_anim().play("death", null, null).onEnd(() -> gc.cm.signal("deathAnim")).stopOnLastFrame();
    }, 0, null);
            gc.cm.__add(function() {}, 0, "deathAnim");
            gc.cm.__add(() -> gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null), 0, null);
            gc.cm.__add(() -> gc.cm.__addParallel(function() {
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }, 1600, null), 0, null);
        } else {
            gc.cm.__add(() -> this.checkForBossRushEnrage(), 0, null);
            gc.cm.__add(function() {
        this.spr.get_anim().play("death", null, null).stopOnLastFrame();
    }, 0, null);
            gc.cm.__add(function() {}, 1300, null);
            gc.cm.__add(() -> gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null), 0, null);
            gc.cm.__add(() -> gc.cm.__addParallel(function() {
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }, 1600, null), 0, null);
        }
        gc.cm.__add(function() {}, 350, null);
        gc.cm.__add(function() {
        this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_amazon_die.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
    }, 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(function() {
        gc.destroyed = true;
    }, 0, null);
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
        super.setColorMap("ServanteC", "bossRushHard", null);
        if (bossRushProps.speed != null) {
            this.brutalBossRushModifiers.dashSpeedMultiplier = cast(bossRushProps.speed, Float);
        }
        if (bossRushProps.charge != null) {
            this.brutalBossRushModifiers.dashChargeMultiplier = cast(bossRushProps.charge, Float);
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
        return en.mob.AmazonBrutal.__eclids;
    }
}
