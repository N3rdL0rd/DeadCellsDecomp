// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.EnterRoomBoss;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelDisp;
import level.LevelMap;
import level.Room;
import level.disp.SwampHeart;
import libs.Delayer;
import libs.Rand;
import libs.heaps.HParticle;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.Outline;

enum __ClosureCtx_14991 {
    Ctx(arg0: GameCinematic, arg1: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15003 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15005 {
    Ctx(arg0: en.mob.boss.MamaTick, arg1: Float, arg2: Int);
}

enum __ClosureCtx_15012 {
    Ctx(arg0: Array<Float>, arg1: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15015 {
    Ctx(arg0: Array<Float>, arg1: tool.skill.OldMobSkill, arg2: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15019 {
    Ctx(arg0: Float, arg1: Array<Float>, arg2: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15040 {
    Ctx(arg0: Float, arg1: en.mob.boss.MamaTick);
}

enum __ClosureCtx_15050 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: en.mob.boss.MamaTick);
}

class MamaTick extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.MamaTick);
    public static var __eclids: Array<Int> = [14322, 44161, 32068, 38538];

    public var rseed: Rand;
    public var battleground: Array<Int>;
    public var leftSide: Int;
    public var rightSide: Int;
    public var eyeSocketSpr: HSprite;
    public var blinkSocketSpr: HSprite;
    public var hitSocketSpr: HSprite;
    public var socketEye: en.mob.boss.mamaTick.TickEye;
    public var backSpr: HSprite;
    public var frontSpr: HSprite;
    public var shineSpr: HSprite;
    public var mouthSpr: HSprite;
    public var eyeSB: h2d.SpriteBatch;
    public var eyes: Array<en.mob.boss.mamaTick.TickEye>;
    public var sprOffsetX: Float;
    public var sprOffsetY: Float;
    public var leftArm: en.mob.boss.mamaTick.TickArm;
    public var rightArm: en.mob.boss.mamaTick.TickArm;
    public var furyArms: Array<en.mob.boss.mamaTick.TickArm>;
    public var leftWall: en.mob.boss.mamaTick.TickWall;
    public var rightWall: en.mob.boss.mamaTick.TickWall;
    public var breathRatio: Float;
    public var breathTween: Tween;
    public var isOnSide: Bool;
    public var furiesAtk: Array<tool.skill.OldMobSkill>;
    public var bossRushModifiers: { var enabled: Bool; var furiesOnEveryPhase: Bool; };
    public var impaleInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var slashInf: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }>;
    public var spitInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var changePosInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var changeSideInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var diagoSlashInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var harvestInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var harvestArea: tool.Area;
    public var changePosSfx: hxd.res.Sound;
    public var changeSideSfx: hxd.res.Sound;
    public var furies: Array<(Void -> Void)>;
    public var furryDone: Bool;
    public var slashHit: Int;
    public var isEmerged: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.isEmerged = false;
        this.slashHit = 0;
        this.furryDone = false;
        this.isOnSide = false;
        this.furyArms = ([] : Array<en.mob.boss.mamaTick.TickArm>);
        this.eyes = ([] : Array<en.mob.boss.mamaTick.TickEye>);
        super(lvl, x, y, "MamaTick", dmgTier, lifeTier);
        this.hei = 26.400000000000002;
        this.radius = 26.400000000000002;
        this.multGlobalCD = 2.0;
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        this.offsetCamY = -100;
        this.allowHitOverlapAnims = false;
        this.detectsWater = false;
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.MamaTick {
        var e: en.mob.boss.MamaTick = new en.mob.boss.MamaTick(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function setReady(): Void {
        var var19: (Void -> Float);
        var var21: ((Float) -> Void);
        super.setReady();
        this.detectsWater = true;
        super.lockAiS(2.0);
        this.emerge(1.0, 410.0);
        this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
        var skl: OldSkill = super.getOldSkill("change position");
        skl.startCooldown(null);
        skl.playReleaseSfx(null, null, false, 0.0, null);
        this._level.viewport.minZoom = 0.9;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var18: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var18 == null) {
            var19 = null;
        } else {
            var19 = () -> cast(var18(), Float);
        }
        var var20: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var21 = var20;
        tw2.create_(var19, var21, null, 0.9, null, 500.0).update(viewport2.updateSizes);
    }

    public override function init(): Void {
        var var4: Room;
        var var6: LevelMap;
        var var51: Room;
        var var53: LevelMap;
        if (this.battleZone == null) {
            if (this._level == null) {
                var4 = null;
            } else {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                var4 = var6.getRoomAt(this.cx, this.cy);
            }
            this.battleZone = var4.getMarker("CustomSpot", "battleZone", false);
        }
        this.rseed = new Rand(this._level.map.seed);
        var var14: Array<Int> = ([] : Array<Int>);
        var var49: Int = this.battleZone.width - 1;
        for (x in 1...var49) {
            if (this._level == null) {
                var51 = null;
            } else {
                if (this._level == null) {
                    var53 = null;
                } else {
                    var53 = this._level.map;
                }
                var51 = var53.getRoomAt(this.cx, this.cy);
            }
            var14.push(var51.x + this.battleZone.cx + x);
        }
        this.battleground = var14;
        this.leftSide = this.battleground[0];
        this.rightSide = this.battleground[this.battleground.length - 1];
        this.bossRushModifiers = { enabled: false, furiesOnEveryPhase: false };
        for (w in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40893) : Array<en.mob.boss.mamaTick.TickWall>)) {
            if (w.cx == this.leftSide - 2) {
                this.leftWall = w;
            }
            if (w.cx == this.rightSide + 2) {
                this.rightWall = w;
            }
        }
        this.initSkillsInf();
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
        super.init();
        var emergeRatio: Float = 0.75;
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: emergeRatio, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: emergeRatio, cond: function(): Bool {
        var var39: Bool;
        var var67: Bool;
        var var71: Array<en.mob.boss.mamaTick.TickArm>;
        var arg0FuryArms: Array<Dynamic>;
        if (!this.cd.fastCheck.exists(169869312)) {
            var arg0LeftArm: en.mob.boss.mamaTick.TickArm = this.leftArm;
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            var39 = !(arg0LeftArm.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && arg0LeftArm.anim.visible);
        } else {
            var39 = false;
        }
        if (var39) {
            var arg0RightArm: en.mob.boss.mamaTick.TickArm = this.rightArm;
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            var67 = !(arg0RightArm.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && arg0RightArm.anim.visible);
        } else {
            var67 = false;
        }
        if (var67) {
            var71 = ([] : Array<en.mob.boss.mamaTick.TickArm>);
            arg0FuryArms = this.furyArms;
        } else {
            return false;
        }
        for (var74 in (cast arg0FuryArms : Array<en.mob.boss.mamaTick.TickArm>)) {
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            if (var74.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && var74.anim.visible) {
                var71.push(var74);
            }
        }
        return var71.length == 0;
    } });
        this.levelUpSteps.push(cast { curLB: 3, lifeStep: 0.5, cond: null });
        this.levelUpSteps.push(cast { curLB: 4, lifeStep: 0.5, cond: function(): Bool {
        var var39: Bool;
        var var67: Bool;
        var var71: Array<en.mob.boss.mamaTick.TickArm>;
        var arg0FuryArms: Array<Dynamic>;
        if (!this.cd.fastCheck.exists(169869312)) {
            var arg0LeftArm: en.mob.boss.mamaTick.TickArm = this.leftArm;
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            var39 = !(arg0LeftArm.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && arg0LeftArm.anim.visible);
        } else {
            var39 = false;
        }
        if (var39) {
            var arg0RightArm: en.mob.boss.mamaTick.TickArm = this.rightArm;
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            var67 = !(arg0RightArm.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && arg0RightArm.anim.visible);
        } else {
            var67 = false;
        }
        if (var67) {
            var71 = ([] : Array<en.mob.boss.mamaTick.TickArm>);
            arg0FuryArms = this.furyArms;
        } else {
            return false;
        }
        for (var74 in (cast arg0FuryArms : Array<en.mob.boss.mamaTick.TickArm>)) {
            if (en.mob.boss.mamaTick.TickArm._atks == null) {
                en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
            }
            if (var74.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && var74.anim.visible) {
                var71.push(var74);
            }
        }
        return var71.length == 0;
    } });
        this.defeatAchievement = EAchievement.FIGHT_BEAT_MAMATICK;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE;
    }

    public override function initGfx(): Void {
        var var34: h2d.col.IPoint;
        var var200: h2d.col.IPoint;
        var var317: h2d.col.IPoint;
        var arm: en.mob.boss.mamaTick.TickArm;
        var armAnim: spine.SpineAnimation;
        var var421: h2d.col.IPoint;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/mamaTick.atlas"), null, 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        this.rightArm = new en.mob.boss.mamaTick.TickArm(this, 0.0, 0.0, true);
        this.rightArm.anim.set_visible(false);
        this.backSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_Body", 0, this.spr);
        var backSprPivot: SpritePivot = this.backSpr.pivot;
        backSprPivot.centerFactorX = 0.5;
        backSprPivot.centerFactorY = 1.0;
        backSprPivot.usingFactor = true;
        backSprPivot.isUndefined = false;
        var backSpr2: HSprite = this.backSpr;
        backSpr2.posChanged = true;
        backSpr2.x = 0.0;
        backSpr2.posChanged = true;
        backSpr2.y = 0.0;
        this.sprOffsetX = 0.0;
        this.sprOffsetY = 510.0;
        var socketOffset: Float = -345.0;
        this.eyeSocketSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeSocket", 0, this.spr);
        var eyeSocketSprPivot: SpritePivot = this.eyeSocketSpr.pivot;
        eyeSocketSprPivot.centerFactorX = 0.5;
        eyeSocketSprPivot.centerFactorY = 1.0;
        eyeSocketSprPivot.usingFactor = true;
        eyeSocketSprPivot.isUndefined = false;
        var eyeSocketSpr2: HSprite = this.eyeSocketSpr;
        eyeSocketSpr2.posChanged = true;
        eyeSocketSpr2.x = 0.0;
        eyeSocketSpr2.posChanged = true;
        eyeSocketSpr2.y = socketOffset;
        var eyeSocketSpr3: HSprite = this.eyeSocketSpr;
        if (!eyeSocketSpr3.destroyed && eyeSocketSpr3.lib != null && eyeSocketSpr3.groupName != null && eyeSocketSpr3.frameData != null) {
            var frameData2: FrameData = eyeSocketSpr3.frameData;
            eyeSocketSpr3.rawTile.setPosition(frameData2.x, frameData2.y);
            eyeSocketSpr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var34 = new h2d.col.IPoint();
            if (!eyeSocketSpr3.pivot.isUndefined && !eyeSocketSpr3.pivot.usingFactor) {
                var34.x = -Std.int(eyeSocketSpr3.pivot.coordX + realX2);
                var34.y = -Std.int(eyeSocketSpr3.pivot.coordY + realY2);
            } else {
                if (!eyeSocketSpr3.pivot.isUndefined && eyeSocketSpr3.pivot.usingFactor) {
                    var34.x = -Std.int(realWid2 * eyeSocketSpr3.pivot.centerFactorX + realX2);
                    var34.y = -Std.int(realHei2 * eyeSocketSpr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = eyeSocketSpr3.rawTile.width;
            var rawTileHeight: Float = eyeSocketSpr3.rawTile.height;
            var34 = new h2d.col.IPoint();
            if (!eyeSocketSpr3.pivot.isUndefined && !eyeSocketSpr3.pivot.usingFactor) {
                var34.x = -Std.int(eyeSocketSpr3.pivot.coordX);
                var34.y = -Std.int(eyeSocketSpr3.pivot.coordY);
            } else {
                if (!eyeSocketSpr3.pivot.isUndefined && eyeSocketSpr3.pivot.usingFactor) {
                    var34.x = -Std.int(rawTileWidth * eyeSocketSpr3.pivot.centerFactorX);
                    var34.y = -Std.int(rawTileHeight * eyeSocketSpr3.pivot.centerFactorY);
                }
            }
        }
        eyeSocketSpr3.rawTile.dx = var34.x;
        eyeSocketSpr3.rawTile.dy = var34.y;
        eyeSocketSpr3.rawTile.innerTex.set_filter(h3d.mat.Filter.Linear);
        this.eyeSocketSpr.smooth = true;
        this.blinkSocketSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeSocket_Closed", 0, this.spr);
        var blinkSocketSprPivot: SpritePivot = this.blinkSocketSpr.pivot;
        blinkSocketSprPivot.centerFactorX = 0.5;
        blinkSocketSprPivot.centerFactorY = 1.0;
        blinkSocketSprPivot.usingFactor = true;
        blinkSocketSprPivot.isUndefined = false;
        var blinkSocketSpr2: HSprite = this.blinkSocketSpr;
        blinkSocketSpr2.posChanged = true;
        blinkSocketSpr2.x = 0.0;
        blinkSocketSpr2.posChanged = true;
        blinkSocketSpr2.y = socketOffset;
        this.blinkSocketSpr.set_visible(false);
        this.hitSocketSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeSocket_Hit", 0, this.spr);
        var hitSocketSprPivot: SpritePivot = this.hitSocketSpr.pivot;
        hitSocketSprPivot.centerFactorX = 0.5;
        hitSocketSprPivot.centerFactorY = 1.0;
        hitSocketSprPivot.usingFactor = true;
        hitSocketSprPivot.isUndefined = false;
        var hitSocketSpr2: HSprite = this.hitSocketSpr;
        hitSocketSpr2.posChanged = true;
        hitSocketSpr2.x = 0.0;
        hitSocketSpr2.posChanged = true;
        hitSocketSpr2.y = socketOffset;
        this.hitSocketSpr.set_visible(false);
        var backSpr3: HSprite = this.backSpr;
        if (!backSpr3.destroyed && backSpr3.lib != null && backSpr3.groupName != null && backSpr3.frameData != null) {
            var frameData3: FrameData = backSpr3.frameData;
            backSpr3.rawTile.setPosition(frameData3.x, frameData3.y);
            backSpr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var200 = new h2d.col.IPoint();
            if (!backSpr3.pivot.isUndefined && !backSpr3.pivot.usingFactor) {
                var200.x = -Std.int(backSpr3.pivot.coordX + realX3);
                var200.y = -Std.int(backSpr3.pivot.coordY + realY3);
            } else {
                if (!backSpr3.pivot.isUndefined && backSpr3.pivot.usingFactor) {
                    var200.x = -Std.int(realWid3 * backSpr3.pivot.centerFactorX + realX3);
                    var200.y = -Std.int(realHei3 * backSpr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = backSpr3.rawTile.width;
            var rawTileHeight2: Float = backSpr3.rawTile.height;
            var200 = new h2d.col.IPoint();
            if (!backSpr3.pivot.isUndefined && !backSpr3.pivot.usingFactor) {
                var200.x = -Std.int(backSpr3.pivot.coordX);
                var200.y = -Std.int(backSpr3.pivot.coordY);
            } else {
                if (!backSpr3.pivot.isUndefined && backSpr3.pivot.usingFactor) {
                    var200.x = -Std.int(rawTileWidth2 * backSpr3.pivot.centerFactorX);
                    var200.y = -Std.int(rawTileHeight2 * backSpr3.pivot.centerFactorY);
                }
            }
        }
        backSpr3.rawTile.dx = var200.x;
        backSpr3.rawTile.dy = var200.y;
        this.eyeSB = new h2d.SpriteBatch(backSpr3.rawTile, this.spr);
        this.eyeSB.tile.innerTex.set_filter(h3d.mat.Filter.Linear);
        this.eyeSB.smooth = true;
        this.eyeSB.hasRotationScale = true;
        this.shineSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeShine", 0, this.spr);
        var shineSprPivot: SpritePivot = this.shineSpr.pivot;
        shineSprPivot.centerFactorX = 0.5;
        shineSprPivot.centerFactorY = 1.0;
        shineSprPivot.usingFactor = true;
        shineSprPivot.isUndefined = false;
        var shineSpr2: HSprite = this.shineSpr;
        shineSpr2.posChanged = true;
        shineSpr2.x = 0.0;
        shineSpr2.posChanged = true;
        shineSpr2.y = 0.0;
        this.frontSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_Body", 1, this.spr);
        var frontSprPivot: SpritePivot = this.frontSpr.pivot;
        frontSprPivot.centerFactorX = 0.5;
        frontSprPivot.centerFactorY = 1.0;
        frontSprPivot.usingFactor = true;
        frontSprPivot.isUndefined = false;
        var frontSpr2: HSprite = this.frontSpr;
        frontSpr2.posChanged = true;
        frontSpr2.x = 0.0;
        frontSpr2.posChanged = true;
        frontSpr2.y = 0.0;
        this.initEyes();
        this.leftArm = new en.mob.boss.mamaTick.TickArm(this, 0.0, 0.0);
        this.leftArm.anim.set_visible(false);
        var frontSpr3: HSprite = this.frontSpr;
        if (!frontSpr3.destroyed && frontSpr3.lib != null && frontSpr3.groupName != null && frontSpr3.frameData != null) {
            var frameData4: FrameData = frontSpr3.frameData;
            frontSpr3.rawTile.setPosition(frameData4.x, frameData4.y);
            frontSpr3.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var317 = new h2d.col.IPoint();
            if (!frontSpr3.pivot.isUndefined && !frontSpr3.pivot.usingFactor) {
                var317.x = -Std.int(frontSpr3.pivot.coordX + realX4);
                var317.y = -Std.int(frontSpr3.pivot.coordY + realY4);
            } else {
                if (!frontSpr3.pivot.isUndefined && frontSpr3.pivot.usingFactor) {
                    var317.x = -Std.int(realWid4 * frontSpr3.pivot.centerFactorX + realX4);
                    var317.y = -Std.int(realHei4 * frontSpr3.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = frontSpr3.rawTile.width;
            var rawTileHeight3: Float = frontSpr3.rawTile.height;
            var317 = new h2d.col.IPoint();
            if (!frontSpr3.pivot.isUndefined && !frontSpr3.pivot.usingFactor) {
                var317.x = -Std.int(frontSpr3.pivot.coordX);
                var317.y = -Std.int(frontSpr3.pivot.coordY);
            } else {
                if (!frontSpr3.pivot.isUndefined && frontSpr3.pivot.usingFactor) {
                    var317.x = -Std.int(rawTileWidth3 * frontSpr3.pivot.centerFactorX);
                    var317.y = -Std.int(rawTileHeight3 * frontSpr3.pivot.centerFactorY);
                }
            }
        }
        frontSpr3.rawTile.dx = var317.x;
        frontSpr3.rawTile.dy = var317.y;
        frontSpr3.rawTile.innerTex.set_filter(h3d.mat.Filter.Linear);
        this.frontSpr.smooth = true;
        var var372: Int = this.battleground.length + 1;
        for (i in -1...var372) {
            arm = new en.mob.boss.mamaTick.TickArm(this, (this.leftSide + i + 0.5) * 24.0, 0.0);
            armAnim = arm.anim;
            arm.anim.set_visible(false);
            this.furyArms.push(arm);
        }
        this.mouthSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_Mouth", 0, this.spr);
        var mouthSprPivot: SpritePivot = this.mouthSpr.pivot;
        mouthSprPivot.centerFactorX = 0.5;
        mouthSprPivot.centerFactorY = 1.0;
        mouthSprPivot.usingFactor = true;
        mouthSprPivot.isUndefined = false;
        this.mouthSpr.set_visible(false);
        var mouthSpr2: HSprite = this.mouthSpr;
        if (!mouthSpr2.destroyed && mouthSpr2.lib != null && mouthSpr2.groupName != null && mouthSpr2.frameData != null) {
            var frameData5: FrameData = mouthSpr2.frameData;
            mouthSpr2.rawTile.setPosition(frameData5.x, frameData5.y);
            mouthSpr2.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var421 = new h2d.col.IPoint();
            if (!mouthSpr2.pivot.isUndefined && !mouthSpr2.pivot.usingFactor) {
                var421.x = -Std.int(mouthSpr2.pivot.coordX + realX5);
                var421.y = -Std.int(mouthSpr2.pivot.coordY + realY5);
            } else {
                if (!mouthSpr2.pivot.isUndefined && mouthSpr2.pivot.usingFactor) {
                    var421.x = -Std.int(realWid5 * mouthSpr2.pivot.centerFactorX + realX5);
                    var421.y = -Std.int(realHei5 * mouthSpr2.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = mouthSpr2.rawTile.width;
            var rawTileHeight4: Float = mouthSpr2.rawTile.height;
            var421 = new h2d.col.IPoint();
            if (!mouthSpr2.pivot.isUndefined && !mouthSpr2.pivot.usingFactor) {
                var421.x = -Std.int(mouthSpr2.pivot.coordX);
                var421.y = -Std.int(mouthSpr2.pivot.coordY);
            } else {
                if (!mouthSpr2.pivot.isUndefined && mouthSpr2.pivot.usingFactor) {
                    var421.x = -Std.int(rawTileWidth4 * mouthSpr2.pivot.centerFactorX);
                    var421.y = -Std.int(rawTileHeight4 * mouthSpr2.pivot.centerFactorY);
                }
            }
        }
        mouthSpr2.rawTile.dx = var421.x;
        mouthSpr2.rawTile.dy = var421.y;
        mouthSpr2.rawTile.innerTex.set_filter(h3d.mat.Filter.Linear);
        this.mouthSpr.smooth = true;
        this.breathRatio = 1.0;
        this.breathIn();
        if (this.outlineShader != null) {
            this.enableOutline();
        }
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        var armsAnimation: Array<h2d.Drawable> = ([] : Array<h2d.Drawable>);
        var tickArms: Array<en.mob.boss.mamaTick.TickArm> = cast [this.leftArm, this.rightArm].concat(cast this.furyArms).concat(cast this.leftWall.arms).concat(cast this.rightWall.arms);
        for (arm in tickArms) {
            if (arm != null) {
                armsAnimation.push(arm.anim);
            }
        }
        return super.getMobSprites().concat(armsAnimation).concat([this.backSpr, this.frontSpr, this.eyeSocketSpr, this.blinkSocketSpr, this.hitSocketSpr, this.mouthSpr]);
    }

    public override function enableOutline(): Void {
        var curPage: Int;
        var curTex: h3d.mat.Texture;
        var outline1: Outline;
        super.enableOutline();
        if (this.eyeSocketSpr != null) {
            if (this.eyeSocketSpr.frameData != null) {
                curPage = this.eyeSocketSpr.frameData.page;
            } else {
                curPage = 0;
            }
            curTex = this.eyeSocketSpr.lib.pages[curPage].innerTex;
            var outline: Outline = new Outline(curTex, this.outlineColor);
            (cast this.eyeSocketSpr.addShader(outline) : Outline);
        }
        if (this.blinkSocketSpr != null) {
            if (this.blinkSocketSpr.frameData != null) {
                curPage = this.blinkSocketSpr.frameData.page;
            } else {
                curPage = 0;
            }
            curTex = this.blinkSocketSpr.lib.pages[curPage].innerTex;
            outline1 = new Outline(curTex, this.outlineColor);
            (cast this.blinkSocketSpr.addShader(outline1) : Outline);
        }
        if (this.hitSocketSpr != null) {
            if (this.hitSocketSpr.frameData != null) {
                curPage = this.hitSocketSpr.frameData.page;
            } else {
                curPage = 0;
            }
            curTex = this.hitSocketSpr.lib.pages[curPage].innerTex;
            outline1 = new Outline(curTex, this.outlineColor);
            (cast this.hitSocketSpr.addShader(outline1) : Outline);
        }
        if (this.backSpr != null) {
            if (this.backSpr.frameData != null) {
                curPage = this.backSpr.frameData.page;
            } else {
                curPage = 0;
            }
            curTex = this.backSpr.lib.pages[curPage].innerTex;
            outline1 = new Outline(curTex, this.outlineColor);
            (cast this.backSpr.addShader(outline1) : Outline);
        }
    }

    public override function disableOutline(): Void {
        var outline: Outline;
        super.disableOutline();
        if (this.eyeSocketSpr != null) {
            outline = (cast this.eyeSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                this.eyeSocketSpr.removeShader(outline);
            }
        }
        if (this.blinkSocketSpr != null) {
            outline = (cast this.blinkSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                this.blinkSocketSpr.removeShader(outline);
            }
        }
        if (this.hitSocketSpr != null) {
            outline = (cast this.hitSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                this.hitSocketSpr.removeShader(outline);
            }
        }
        if (this.backSpr != null) {
            outline = (cast this.backSpr.getShader(Outline) : Outline);
            if (outline != null) {
                this.backSpr.removeShader(outline);
            }
        }
    }

    public override function setOutlineColor(color: Int): Void {
        var outline: Outline;
        super.setOutlineColor(color);
        if (this.eyeSocketSpr != null) {
            outline = (cast this.eyeSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color__ = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.blinkSocketSpr != null) {
            outline = (cast this.blinkSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color__ = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.hitSocketSpr != null) {
            outline = (cast this.hitSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color__ = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.backSpr != null) {
            outline = (cast this.backSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color__ = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
    }

    public function breathIn(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.breathRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.breathRatio = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, -1.0, TType.TEase, cast 2000);
        this.breathTween = _tween.end(this.breathOut);
    }

    public function breathOut(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.breathRatio;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.breathRatio = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 1.0, TType.TEase, cast 2000);
        this.breathTween = _tween.end(this.breathIn);
    }

    public function initEyes(): Void {
        var newEye: ((Int, Int, Float, Float) -> en.mob.boss.mamaTick.TickEye) = (eyeSize, corneaSize, coordX, coordY) -> new en.mob.boss.mamaTick.TickEye(this, this.eyeSB, Assets.lib.get("atlas/mamaTick.atlas"), eyeSize, corneaSize, coordX, coordY);
        this.eyes.push(newEye(3, 2, 192.0, 23.0));
        this.eyes.push(newEye(1, 0, 105.0, 44.0));
        this.eyes.push(newEye(2, 1, 142.0, 54.0));
        this.eyes.push(newEye(0, 0, 63.0, 117.0));
        this.eyes.push(newEye(2, 1, 95.0, 88.0));
        this.eyes.push(newEye(2, 1, 144.0, 119.0));
        this.eyes.push(newEye(2, 1, 198.0, 89.0));
        this.eyes.push(newEye(3, 2, 245.0, 73.0));
        this.eyes.push(newEye(3, 1, 40.0, 190.0));
        this.eyes.push(newEye(3, 2, 82.0, 164.0));
        this.eyes.push(newEye(4, 3, 162.0, 177.0));
        this.eyes.push(newEye(3, 2, 239.0, 145.0));
        this.eyes.push(newEye(2, 1, 292.0, 139.0));
        this.eyes.push(newEye(4, 2, 71.0, 248.0));
        this.eyes.push(newEye(2, 1, 129.0, 245.0));
        this.eyes.push(newEye(3, 2, 185.0, 263.0));
        this.eyes.push(newEye(3, 2, 236.0, 221.0));
        this.eyes.push(newEye(2, 1, 290.0, 208.0));
        this.eyes.push(newEye(2, 1, 45.0, 309.0));
        this.eyes.push(newEye(3, 2, 122.0, 318.0));
        this.eyes.push(newEye(0, 0, 196.0, 339.0));
        this.eyes.push(newEye(1, 1, 233.0, 316.0));
        this.eyes.push(newEye(1, 1, 277.0, 336.0));
        this.eyes.push(newEye(3, 2, 278.0, 266.0));
        this.socketEye = newEye(1, 1, 186.0, -92.0);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var22: spine.AnimationState.TrackEntry;
        var tracks2: Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var113: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var123: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var154: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var41: Float;
        var length3: Int;
        var var42: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var44: spine.AnimationState.TrackEntry;
        var tracks3: Array<spine.AnimationState.TrackEntry>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var235: Int;
        var dyn: Dynamic;
        var var238: Int;
        var dyn2: Dynamic;
        var var242: spine.AnimationState.TrackEntry;
        var var246: Int;
        var var254: Int;
        var var263: Int;
        var var271: Int;
        var var281: Int;
        var var292: Int;
        var var299: Int;
        var dyn3: Dynamic;
        var var53: spine.Event;
        var var305: Int;
        var objects2: Array<Dynamic>;
        var var336: spine.AnimationState.TrackEntry;
        var tracks4: Array<spine.AnimationState.TrackEntry>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var373: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var385: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var417: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var432: Float;
        var length6: Int;
        var var437: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var451: spine.AnimationState.TrackEntry;
        var tracks5: Array<spine.AnimationState.TrackEntry>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects4: Array<Dynamic>;
        var listeners3: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var511: Int;
        var dyn4: Dynamic;
        var var514: Int;
        var dyn5: Dynamic;
        var var518: spine.AnimationState.TrackEntry;
        var var523: Int;
        var var532: Int;
        var var541: Int;
        var var549: Int;
        var var560: Int;
        var var571: Int;
        var var578: Int;
        var dyn6: Dynamic;
        var var582: spine.Event;
        var var585: Int;
        var objects5: Array<Dynamic>;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "craycrayEyes":
                this.breathIn();
            case "harvest":
                this.leftArm.stopAnnounce();
                this.rightArm.stopAnnounce();
                var animState: spine.AnimationState = this.leftArm.anim.state;
                var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var20: Bool = true;
                if (animState.tracks.length > 0) {
                    var22 = animState.tracks[0];
                } else {
                    tracks2 = cast animState.tracks;
                    length2 = tracks2.length;
                    if (length2 > 1) {
                        tracks2.splice(1, 1 - length2);
                    } else {
                        if (length2 < 1) {
                            tracks2[1 - 1] = null;
                        }
                    }
                    var22 = null;
                }
                if (var22 != null) {
                    if (var22.nextTrackLast == -1.0) {
                        animState.tracks[0] = var22.mixingFrom;
                        queue2 = animState.queue;
                        queue2.objects.push(1);
                        queue2.objects.push(var22);
                        queue3 = animState.queue;
                        queue3.objects.push(2);
                        queue3.objects.push(var22);
                        queue3.AnimationState_this.animationsChanged = true;
                        var113 = var22.next;
                        while (var113 != null) {
                            queue4 = animState.queue;
                            queue4.objects.push(3);
                            queue4.objects.push(var113);
                            var113 = var113.next;
                        }
                        var22.next = null;
                        var22 = var22.mixingFrom;
                        var20 = false;
                    } else {
                        var123 = var22.next;
                        while (var123 != null) {
                            queue5 = animState.queue;
                            queue5.objects.push(3);
                            queue5.objects.push(var123);
                            var123 = var123.next;
                        }
                        var22.next = null;
                    }
                }
                var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
                obtain2.trackIndex = 0;
                obtain2.animation = findAnimation2;
                obtain2.loop = true;
                obtain2.eventThreshold = 0.0;
                obtain2.attachmentThreshold = 0.0;
                obtain2.drawOrderThreshold = 0.0;
                obtain2.animationStart = 0.0;
                obtain2.animationEnd = findAnimation2.getDuration();
                obtain2.animationLast = -1.0;
                obtain2.nextAnimationLast = -1.0;
                obtain2.delay = 0.0;
                obtain2.trackTime = 0.0;
                obtain2.trackLast = -1.0;
                obtain2.nextTrackLast = -1.0;
                obtain2.trackEnd = 999999999.0;
                obtain2.timeScale = 1.0;
                obtain2.alpha = 1.0;
                obtain2.interruptAlpha = 1.0;
                obtain2.mixTime = 0.0;
                if (var22 == null) {
                    var154 = 0.0;
                } else {
                    data2 = animState.data;
                    animation2 = var22.animation;
                    if (animation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation2 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data2.tempAnimationStateDataKey.a1 = animation2;
                    data2.tempAnimationStateDataKey.a2 = findAnimation2;
                    tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                    defaultMix2 = data2.defaultMix;
                    get2 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                    var41 = defaultMix2;
                    if (get2 != null) {
                        length3 = get2.length;
                        for (var168 in 0...length3) {
                            var42 = get2[var168];
                            if ((var42.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                                var41 = cast(var42.value, Float);
                                break;
                            }
                        }
                    }
                    var154 = var41;
                }
                obtain2.mixDuration = var154;
                if (animState.tracks.length > 0) {
                    var44 = animState.tracks[0];
                } else {
                    tracks3 = cast animState.tracks;
                    length4 = tracks3.length;
                    if (length4 > 1) {
                        tracks3.splice(1, 1 - length4);
                    } else {
                        if (length4 < 1) {
                            tracks3[1 - 1] = null;
                        }
                    }
                    var44 = null;
                }
                animState.tracks[0] = obtain2;
                if (var44 != null) {
                    if (var20) {
                        queue6 = animState.queue;
                        queue6.objects.push(1);
                        queue6.objects.push(var44);
                    }
                    obtain2.mixingFrom = var44;
                    obtain2.mixTime = 0.0;
                    if (var44.mixingFrom != null && var44.mixDuration > 0.0) {
                        obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var44.mixTime / var44.mixDuration)));
                    }
                    timelinesRotation2 = var44.timelinesRotation;
                    (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
                }
                var queue7: spine.AnimationState.EventQueue = animState.queue;
                queue7.objects.push(0);
                queue7.objects.push(obtain2);
                queue7.AnimationState_this.animationsChanged = true;
                var queue8: spine.AnimationState.EventQueue = animState.queue;
                if (!queue8.drainDisabled) {
                    queue8.drainDisabled = true;
                    objects3 = queue8.objects;
                    listeners2 = cast queue8.AnimationState_this.listeners;
                    var235 = 0;
                    while (var235 < objects3.length) {
                        dyn = objects3[var235];
                        var238 = cast(dyn, Int);
                        dyn2 = objects3[var235 + 1];
                        var242 = dyn2;
                        if (true) {
                            switch (var238) {
                                case 0:
                                    if (var242.listener != null) {
                                        var242.listener.start(var242);
                                    }
                                    var246 = 0;
                                    while (true) {
                                        if (var246 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var246].start(var242);
                                        var246++;
                                    }
                                case 1:
                                    if (var242.listener != null) {
                                        var242.listener.interrupt(var242);
                                    }
                                    var254 = 0;
                                    while (true) {
                                        if (var254 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var254].interrupt(var242);
                                        var254++;
                                    }
                                case 2:
                                    if (var242.listener != null) {
                                        var242.listener.end(var242);
                                    }
                                    var263 = 0;
                                    while (true) {
                                        if (var263 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var263].end(var242);
                                        var263++;
                                    }
                                    if (var242.listener != null) {
                                        var242.listener.dispose(var242);
                                    }
                                    var271 = 0;
                                    while (true) {
                                        if (var271 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var271].dispose(var242);
                                        var271++;
                                    }
                                    queue8.AnimationState_this.trackEntryPool.free(var242);
                                case 3:
                                    if (var242.listener != null) {
                                        var242.listener.dispose(var242);
                                    }
                                    var281 = 0;
                                    while (true) {
                                        if (var281 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var281].dispose(var242);
                                        var281++;
                                    }
                                    queue8.AnimationState_this.trackEntryPool.free(var242);
                                case 4:
                                    if (var242.listener != null) {
                                        var242.listener.complete(var242);
                                    }
                                    var292 = 0;
                                    while (true) {
                                        if (var292 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var292].complete(var242);
                                        var292++;
                                    }
                                case 5:
                                    var299 = var235;
                                    var235++;
                                    dyn3 = objects3[var299 + 2];
                                    var53 = dyn3;
                                    if (var242.listener != null) {
                                        var242.listener.event(var242, var53);
                                    }
                                    var305 = 0;
                                    while (true) {
                                        if (var305 >= listeners2.length) {
                                            break;
                                        }
                                        listeners2[var305].event(var242, var53);
                                        var305++;
                                    }
                            }
                        }
                        var235 += 2;
                    }
                    objects2 = queue8.objects;
                    objects2.splice(0, objects2.length);
                    queue8.drainDisabled = false;
                }
                var animState2: spine.AnimationState = this.rightArm.anim.state;
                var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("idle");
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var var329: Bool = true;
                if (animState2.tracks.length > 0) {
                    var336 = animState2.tracks[0];
                } else {
                    tracks4 = cast animState2.tracks;
                    length5 = tracks4.length;
                    if (length5 > 1) {
                        tracks4.splice(1, 1 - length5);
                    } else {
                        if (length5 < 1) {
                            tracks4[1 - 1] = null;
                        }
                    }
                    var336 = null;
                }
                if (var336 != null) {
                    if (var336.nextTrackLast == -1.0) {
                        animState2.tracks[0] = var336.mixingFrom;
                        queue9 = animState2.queue;
                        queue9.objects.push(1);
                        queue9.objects.push(var336);
                        queue10 = animState2.queue;
                        queue10.objects.push(2);
                        queue10.objects.push(var336);
                        queue10.AnimationState_this.animationsChanged = true;
                        var373 = var336.next;
                        while (var373 != null) {
                            queue11 = animState2.queue;
                            queue11.objects.push(3);
                            queue11.objects.push(var373);
                            var373 = var373.next;
                        }
                        var336.next = null;
                        var336 = var336.mixingFrom;
                        var329 = false;
                    } else {
                        var385 = var336.next;
                        while (var385 != null) {
                            queue12 = animState2.queue;
                            queue12.objects.push(3);
                            queue12.objects.push(var385);
                            var385 = var385.next;
                        }
                        var336.next = null;
                    }
                }
                var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
                obtain3.trackIndex = 0;
                obtain3.animation = findAnimation3;
                obtain3.loop = true;
                obtain3.eventThreshold = 0.0;
                obtain3.attachmentThreshold = 0.0;
                obtain3.drawOrderThreshold = 0.0;
                obtain3.animationStart = 0.0;
                obtain3.animationEnd = findAnimation3.getDuration();
                obtain3.animationLast = -1.0;
                obtain3.nextAnimationLast = -1.0;
                obtain3.delay = 0.0;
                obtain3.trackTime = 0.0;
                obtain3.trackLast = -1.0;
                obtain3.nextTrackLast = -1.0;
                obtain3.trackEnd = 999999999.0;
                obtain3.timeScale = 1.0;
                obtain3.alpha = 1.0;
                obtain3.interruptAlpha = 1.0;
                obtain3.mixTime = 0.0;
                if (var336 == null) {
                    var417 = 0.0;
                } else {
                    data3 = animState2.data;
                    animation3 = var336.animation;
                    if (animation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation3 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    data3.tempAnimationStateDataKey.a1 = animation3;
                    data3.tempAnimationStateDataKey.a2 = findAnimation3;
                    tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                    defaultMix3 = data3.defaultMix;
                    get3 = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                    var432 = defaultMix3;
                    if (get3 != null) {
                        length6 = get3.length;
                        for (var435 in 0...length6) {
                            var437 = get3[var435];
                            if ((var437.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                                var432 = cast(var437.value, Float);
                                break;
                            }
                        }
                    }
                    var417 = var432;
                }
                obtain3.mixDuration = var417;
                if (animState2.tracks.length > 0) {
                    var451 = animState2.tracks[0];
                } else {
                    tracks5 = cast animState2.tracks;
                    length7 = tracks5.length;
                    if (length7 > 1) {
                        tracks5.splice(1, 1 - length7);
                    } else {
                        if (length7 < 1) {
                            tracks5[1 - 1] = null;
                        }
                    }
                    var451 = null;
                }
                animState2.tracks[0] = obtain3;
                if (var451 != null) {
                    if (var329) {
                        queue13 = animState2.queue;
                        queue13.objects.push(1);
                        queue13.objects.push(var451);
                    }
                    obtain3.mixingFrom = var451;
                    obtain3.mixTime = 0.0;
                    if (var451.mixingFrom != null && var451.mixDuration > 0.0) {
                        obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var451.mixTime / var451.mixDuration)));
                    }
                    timelinesRotation3 = var451.timelinesRotation;
                    (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
                }
                var queue14: spine.AnimationState.EventQueue = animState2.queue;
                queue14.objects.push(0);
                queue14.objects.push(obtain3);
                queue14.AnimationState_this.animationsChanged = true;
                var queue15: spine.AnimationState.EventQueue = animState2.queue;
                if (!queue15.drainDisabled) {
                    queue15.drainDisabled = true;
                    objects4 = queue15.objects;
                    listeners3 = cast queue15.AnimationState_this.listeners;
                    var511 = 0;
                    while (var511 < objects4.length) {
                        dyn4 = objects4[var511];
                        var514 = cast(dyn4, Int);
                        dyn5 = objects4[var511 + 1];
                        var518 = dyn5;
                        if (true) {
                            switch (var514) {
                                case 0:
                                    if (var518.listener != null) {
                                        var518.listener.start(var518);
                                    }
                                    var523 = 0;
                                    while (true) {
                                        if (var523 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var523].start(var518);
                                        var523++;
                                    }
                                case 1:
                                    if (var518.listener != null) {
                                        var518.listener.interrupt(var518);
                                    }
                                    var532 = 0;
                                    while (true) {
                                        if (var532 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var532].interrupt(var518);
                                        var532++;
                                    }
                                case 2:
                                    if (var518.listener != null) {
                                        var518.listener.end(var518);
                                    }
                                    var541 = 0;
                                    while (true) {
                                        if (var541 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var541].end(var518);
                                        var541++;
                                    }
                                    if (var518.listener != null) {
                                        var518.listener.dispose(var518);
                                    }
                                    var549 = 0;
                                    while (true) {
                                        if (var549 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var549].dispose(var518);
                                        var549++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var518);
                                case 3:
                                    if (var518.listener != null) {
                                        var518.listener.dispose(var518);
                                    }
                                    var560 = 0;
                                    while (true) {
                                        if (var560 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var560].dispose(var518);
                                        var560++;
                                    }
                                    queue15.AnimationState_this.trackEntryPool.free(var518);
                                case 4:
                                    if (var518.listener != null) {
                                        var518.listener.complete(var518);
                                    }
                                    var571 = 0;
                                    while (true) {
                                        if (var571 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var571].complete(var518);
                                        var571++;
                                    }
                                case 5:
                                    var578 = var511;
                                    var511++;
                                    dyn6 = objects4[var578 + 2];
                                    var582 = dyn6;
                                    if (var518.listener != null) {
                                        var518.listener.event(var518, var582);
                                    }
                                    var585 = 0;
                                    while (true) {
                                        if (var585 >= listeners3.length) {
                                            break;
                                        }
                                        listeners3[var585].event(var518, var582);
                                        var585++;
                                    }
                            }
                        }
                        var511 += 2;
                    }
                    objects5 = queue15.objects;
                    objects5.splice(0, objects5.length);
                    queue15.drainDisabled = false;
                }
            case "blinkSocket", "hitSocket":
                this.hitSocketSpr.set_visible(false);
                this.blinkSocketSpr.set_visible(false);
                var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
                socketEye2.sprBack.visible = socketEye2.sprIris.visible = true;
                this.eyeSocketSpr.set_visible(true);
        }
    }

    public override function onScream(): Void {
        var var5: LevelMap;
        var cdInst: tool.Cooldown.CdInst;
        var var27: (Void -> Void);
        var var61: (Void -> Void);
        var var65: (Void -> Void);
        var var74: (Void -> Void);
        super.onScream();
        if (super.isReady()) {
            return;
        }
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.map;
        }
        this.lastWaterY = var5.getWaterSurfaceY(this.cx, this.cy);
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1803550720);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1803550720, var36);
                    cd2.fastCheck.set(1803550720, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEvent(hxd.Res.load(this.changePosInf.sfxRelease).toSound(), null, null, null);
        var delayer2: Delayer = this.delayer;
        var var26: (Void -> Tween) = function(): Tween {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 410.0, TType.TElasticEnd, 400.0);
        return _tween;
    };
        var27 = var26;
        delayer2.addS(null, var27, 0.1);
        this.delayer.addS(null, () -> this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY), 0.2);
        var blinkT: Float = 0.7;
        var delayer3: Delayer = this.delayer;
        var var28: (Void -> Bool) = function(): Bool {
        var arg0SocketEye: en.mob.boss.mamaTick.TickEye = this.socketEye;
        arg0SocketEye.sprBack.visible = arg0SocketEye.sprIris.visible = false;
        this.eyeSocketSpr.set_visible(false);
        return this.blinkSocketSpr.set_visible(true);
    };
        var61 = var28;
        delayer3.addS(null, var61, blinkT);
        var delayer4: Delayer = this.delayer;
        var var64: (Void -> Bool) = function(): Bool {
        this.hitSocketSpr.set_visible(false);
        this.blinkSocketSpr.set_visible(false);
        var arg0SocketEye: en.mob.boss.mamaTick.TickEye = this.socketEye;
        arg0SocketEye.sprBack.visible = arg0SocketEye.sprIris.visible = true;
        return this.eyeSocketSpr.set_visible(true);
    };
        var65 = var64;
        delayer4.addS(null, var65, blinkT + 0.1);
        this.delayer.addS(null, function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 610.0, TType.TElasticStart, 500.0);
        this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
    }, 1.3);
        var delayer5: Delayer = this.delayer;
        var var29: (Void -> Event) = () -> this._level.lAudio.playEvent(this.changePosSfx, null, null, null);
        var74 = var29;
        delayer5.addS(null, var74, 1.5);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var45: Float;
        var var46: Float;
        var var53: Float;
        var var66: Float;
        var var78: Int;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0, 0.0, null);
        Boot.ME.slowMo(1.5, 0.3, true, null);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var45 = 99999.0;
        } else {
            if (gameHero == null) {
                var46 = 99999.0;
            } else {
                var53 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var66 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var46 = var53 * var53 + var66 * var66;
            }
            var45 = Math.sqrt(var46);
        }
        if (var45 <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var78 = this.dir;
            } else {
                var78 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var95: Float = Math.random() * 0.19999999999999996;
            gameHero3.bump(var78 * (1.0 + var95), -(0.2 + Math.random() * 0.3), null);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            gc.cm.__add(() -> e.open(), 0, null);
        }
        gc.cm.__add((__anon_29703).bind(__ClosureCtx_14991.Ctx(gc, this)), 0, null);
        gc.cm.__add((__anon_29705).bind(__ClosureCtx_14991.Ctx(gc, this)), 0, null);
        gc.cm.__add(__anon_29707, 500, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        var var84: Null<Float>;
        var var101: Null<Float>;
        var var122: Null<Float>;
        var var143: Null<Float>;
        var cdInst: tool.Cooldown.CdInst;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21430) : Array<en.gr.EnemyPoisonGrenade>)) {
            g.destroy();
        }
        var out: Bool = this.isOnSide;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1805647872);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1807745024);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this._level.fx.heavyMobDeath(this, 6785688);
        var var33: Array<Int> = [5063016];
        if (out) {
            var84 = cast 2;
        } else {
            var84 = cast 1;
        }
        en.BodyPart.fromEntity(this, var33, 2.0, var84, null, null, null, null, null);
        var var97: Array<Int> = [6898107];
        if (out) {
            var101 = cast 2;
        } else {
            var101 = cast 1;
        }
        en.BodyPart.fromEntity(this, var97, 2.0, var101, null, null, null, null, null);
        if (out) {
            var var118: Array<Int> = [5063016];
            if (out) {
                var122 = cast 2;
            } else {
                var122 = cast 1;
            }
            en.BodyPart.fromEntity(this, var118, 2.0, var122, null, null, null, null, null);
            var var139: Array<Int> = [6898107];
            if (out) {
                var143 = cast 2;
            } else {
                var143 = cast 1;
            }
            en.BodyPart.fromEntity(this, var139, 2.0, var143, null, null, null, null, null);
        }
        Boot.ME.slowMo(1.5, 0.35, true, null);
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        var var167: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = heroCd.fastCheck.get(1809842176);
        if (get4 == null || var167 >= get4.frames || !false) {
            if (var167 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    heroCd.cdList.remove(get4);
                    get4.frames = 0.0;
                    heroCd.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var167;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1809842176, var167);
                    heroCd.fastCheck.set(1809842176, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                e.open();
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e1.openAndUnlock();
            }
            super.giveAchievements();
        }
        this._level.game.hero.noDamageDuringBossBattle = null;
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
    }

    public override function behaviourAi(): Void {
        if (this.bossRushModifiers.furiesOnEveryPhase && this.furiesAtk.length > 0) {
            var nextFury: tool.skill.OldMobSkill = this.rseed.arrayPick((cast this.furiesAtk : Array<Dynamic>));
            if (nextFury.canUse()) {
                nextFury.prepare(null);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var dist: Float;
        var var55: Float;
        var var60: Float;
        var var73: Float;
        var var83: Float;
        var x: Float;
        var leftArm2: en.mob.boss.mamaTick.TickArm;
        var rightArm2: en.mob.boss.mamaTick.TickArm;
        var var10: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var e: tool.Team.TeamIterator;
        var var130: tool.Team;
        var e1: Entity;
        var harvestArea2: tool.Area;
        var var140: Float;
        var relativeTo3: Entity;
        var cx4: Int;
        var var145: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Xr: Float;
        var e1Radius: Float;
        var widPx2: Float;
        var relativeTo4: Entity;
        var cx5: Int;
        var xr3: Float;
        var relativeTo5: Entity;
        var e1Cx2: Int;
        var e1Cx3: Float;
        var e1Xr2: Float;
        var var176: Float;
        var e1Radius2: Float;
        var var178: Float;
        var widPx3: Float;
        var var35: Bool;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var yr2: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy3: Int;
        var yr3: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var221: Float;
        var e1Hei: Float;
        var var225: Float;
        var e1Hei2: Float;
        var var229: Float;
        var widPx4: Float;
        var var36: Bool;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy4: Int;
        var yr4: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy5: Int;
        var yr5: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var272: Float;
        var e1Hei3: Float;
        var var276: Float;
        var e1Hei4: Float;
        var var280: Float;
        var widPx5: Float;
        var var137: Bool;
        var var294: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var var299: Float;
        var relativeTo15: Entity;
        var e1Cx4: Int;
        var e1Xr3: Float;
        var e1Radius3: Float;
        var widPx6: Float;
        var relativeTo16: Entity;
        var cx7: Int;
        var xr4: Float;
        var relativeTo17: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr4: Float;
        var var325: Float;
        var e1Radius4: Float;
        var var327: Float;
        var widPx7: Float;
        var var332: Bool;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy6: Int;
        var yr6: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy7: Int;
        var yr7: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var365: Float;
        var e1Hei5: Float;
        var var369: Float;
        var e1Hei6: Float;
        var var373: Float;
        var heiPx2: Float;
        var var378: Bool;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy8: Int;
        var yr8: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy9: Int;
        var yr9: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var411: Float;
        var e1Hei7: Float;
        var var415: Float;
        var e1Hei8: Float;
        var var419: Float;
        var heiPx3: Float;
        var var429: Float;
        var relativeTo26: Entity;
        var cx8: Int;
        var var433: Float;
        var relativeTo27: Entity;
        var var440: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy10: Int;
        var yr10: Float;
        var relativeTo30: Entity;
        var y2: Float;
        var relativeTo31: Entity;
        var cy11: Int;
        var yr11: Float;
        var hei6: Float;
        var y3: Float;
        var e1Cx7: Int;
        var e1Xr5: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var475: Float;
        var e1Hei9: Float;
        var var479: Float;
        var widPx8: Float;
        var var493: Float;
        var e1Radius5: Float;
        var var495: Float;
        var widPx9: Float;
        var var498: Float;
        var e1Radius6: Float;
        var var509: Float;
        var relativeTo32: Entity;
        var cx9: Int;
        var var513: Float;
        var relativeTo33: Entity;
        var e1Cx8: Int;
        var var522: Float;
        var widPx10: Float;
        var e1Radius7: Float;
        var var530: Float;
        var relativeTo34: Entity;
        var cx10: Int;
        var xr5: Float;
        var relativeTo35: Entity;
        var e1Cx9: Int;
        var e1Xr6: Float;
        var widPx11: Float;
        var var546: Float;
        var e1Radius8: Float;
        var var551: Bool;
        var var553: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy12: Int;
        var yr12: Float;
        var relativeTo38: Entity;
        var y4: Float;
        var relativeTo39: Entity;
        var cy13: Int;
        var yr13: Float;
        var hei7: Float;
        var y5: Float;
        var e1Cy11: Int;
        var e1Yr6: Float;
        var e1Hei10: Float;
        var heiPx4: Float;
        var var589: Float;
        var e1Radius9: Float;
        var var594: Bool;
        var var596: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy14: Int;
        var yr14: Float;
        var relativeTo42: Entity;
        var y6: Float;
        var relativeTo43: Entity;
        var cy15: Int;
        var yr15: Float;
        var hei8: Float;
        var y7: Float;
        var e1Cy12: Int;
        var e1Yr7: Float;
        var e1Hei11: Float;
        var heiPx5: Float;
        var var632: Float;
        var e1Radius10: Float;
        var e1Cd2: tool.Cooldown;
        var harvestInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var harvestInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var tick2: Null<Float>;
        var tick3: Float;
        var e1Cd: tool.Cooldown;
        var var645: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var649: Bool;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var669: Bool;
        var harvestInf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var atk: tool.atk.AttackData;
        var harvestInf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var harvestInfProps2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var bump2: Null<Float>;
        var bump3: Float;
        var dir2: Int;
        var var680: Float;
        var var43: LevelMap;
        var var684: LevelMap;
        var e1Cx10: Int;
        var e1Cy13: Int;
        var var689: Int;
        var wid2: Int;
        var var702: Bool;
        var e1Yr8: Float;
        var var45: LevelMap;
        var e1Yr9: Float;
        var var734: Bool;
        var var716: LevelMap;
        var var718: Int;
        var var719: Int;
        var var740: Int;
        if (this.isEmerged) {
            var hero2: en.Hero = pr.Game.ME.hero;
            if (hero2 == null) {
                dist = 99999.0;
            } else {
                if (hero2 == null) {
                    var55 = 99999.0;
                } else {
                    var60 = this.cx + this.xr - (hero2.cx + hero2.xr);
                    var73 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero2.cy + hero2.yr - 0.020833333333333332 * hero2.hei);
                    var55 = var60 * var60 + var73 * var73;
                }
                dist = Math.sqrt(var55);
            }
            if (dist >= 22.0 || 10.0 >= dist) {
                this.publicSubmerge();
            }
        }
        var curDir: Int = this.dir;
        if (this.cd.fastCheck.exists(1814036480)) {
            if (!super.moveBlocked()) {
                var83 = (this.cx + this.xr) * 24.0;
                x = (this.cx + this.xr) * 24.0 + this.dir * cast(this.harvestInf.props.distance, Float) * 24.0 / cast(this.harvestInf.props.duration, Float) / 30.0 * super.getMoveSpeedMul();
                this.cx = Std.int(x / 24.0);
                this.xr = (x - this.cx * 24) / 24.0;
                this.lastSprX = (this.cx + this.xr) * 24.0;
                leftArm2 = this.leftArm;
                leftArm2.rx += (this.cx + this.xr) * 24.0 - var83;
                rightArm2 = this.rightArm;
                rightArm2.rx += (this.cx + this.xr) * 24.0 - var83;
                for (arm in this.furyArms) {
                    var10 = arm.rx;
                    cx2 = this.cx;
                    cx3 = this.cx;
                    xr2 = this.xr;
                    var10 += (cx3 + this.xr) * 24.0 - var83;
                    arm.rx = var10;
                }
            }
            if (this._team == null) {
                e = null;
            } else {
                var130 = this._team;
                e = var130.opponentsIterator.reset(var130);
            }
            while (e.hasNext()) {
                e1 = e.next();
                harvestArea2 = this.harvestArea;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (harvestArea2.isCircle) {
                            if (harvestArea2.relativeTo == null) {
                                var140 = harvestArea2.x;
                            } else {
                                relativeTo3 = harvestArea2.relativeTo;
                                cx4 = relativeTo3.cx;
                                var145 = (relativeTo3.cx + relativeTo3.xr) * 24.0;
                                var10 = harvestArea2.x;
                                relativeTo2 = harvestArea2.relativeTo;
                                var10 *= harvestArea2.relativeTo.dir;
                                var140 = var145 + var10;
                            }
                            e1Cx = e1.cx;
                            var10 = e1.cx;
                            e1Xr = e1.xr;
                            var10 += e1.xr;
                            var10 *= 24.0;
                            e1Radius = e1.radius;
                            var10 -= e1.radius;
                            widPx2 = harvestArea2.widPx;
                            var10 -= harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            if (var140 >= var10) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.x;
                                } else {
                                    relativeTo4 = harvestArea2.relativeTo;
                                    cx5 = relativeTo4.cx;
                                    var10 = relativeTo4.cx;
                                    xr3 = relativeTo4.xr;
                                    var10 += relativeTo4.xr;
                                    var10 *= 24.0;
                                    relativeTo5 = harvestArea2.relativeTo;
                                    var10 += harvestArea2.x * harvestArea2.relativeTo.dir;
                                }
                                e1Cx2 = e1.cx;
                                e1Cx3 = e1.cx;
                                e1Xr2 = e1.xr;
                                var176 = (e1Cx3 + e1.xr) * 24.0;
                                e1Radius2 = e1.radius;
                                var178 = var176 + e1.radius;
                                widPx3 = harvestArea2.widPx;
                                var35 = var10 < var178 + harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var35 = false;
                            }
                            if (var35) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.y;
                                } else {
                                    relativeTo6 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo7 = harvestArea2.relativeTo;
                                        cy2 = relativeTo7.cy;
                                        var10 = relativeTo7.cy;
                                        yr2 = relativeTo7.yr;
                                        var10 += relativeTo7.yr;
                                        var10 *= 24.0;
                                        relativeTo8 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    } else {
                                        relativeTo9 = harvestArea2.relativeTo;
                                        cy3 = relativeTo9.cy;
                                        var10 = relativeTo9.cy;
                                        yr3 = relativeTo9.yr;
                                        var10 += relativeTo9.yr;
                                        var10 *= 24.0;
                                        hei2 = relativeTo9.hei;
                                        var10 -= relativeTo9.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    }
                                }
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var221 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
                                var225 = var221 - e1.hei * 0.5;
                                e1Hei2 = e1.hei;
                                var229 = var225 - e1.hei * 0.5;
                                widPx4 = harvestArea2.widPx;
                                var36 = var10 >= var229 - harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var36 = false;
                            }
                            if (var36) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.y;
                                } else {
                                    relativeTo10 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo11 = harvestArea2.relativeTo;
                                        cy4 = relativeTo11.cy;
                                        var10 = relativeTo11.cy;
                                        yr4 = relativeTo11.yr;
                                        var10 += relativeTo11.yr;
                                        var10 *= 24.0;
                                        relativeTo12 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    } else {
                                        relativeTo13 = harvestArea2.relativeTo;
                                        cy5 = relativeTo13.cy;
                                        var10 = relativeTo13.cy;
                                        yr5 = relativeTo13.yr;
                                        var10 += relativeTo13.yr;
                                        var10 *= 24.0;
                                        hei3 = relativeTo13.hei;
                                        var10 -= relativeTo13.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    }
                                }
                                e1Cy3 = e1.cy;
                                e1Cy4 = e1.cy;
                                e1Yr2 = e1.yr;
                                var272 = (e1Cy4 + e1.yr) * 24.0;
                                e1Hei3 = e1.hei;
                                var276 = var272 - e1.hei * 0.5;
                                e1Hei4 = e1.hei;
                                var280 = var276 + e1.hei * 0.5;
                                widPx5 = harvestArea2.widPx;
                                var137 = var10 < var280 + harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var137 = false;
                            }
                        } else {
                            if (harvestArea2.relativeTo == null) {
                                var294 = harvestArea2.x;
                            } else {
                                relativeTo14 = harvestArea2.relativeTo;
                                cx6 = relativeTo14.cx;
                                var299 = (relativeTo14.cx + relativeTo14.xr) * 24.0;
                                var10 = harvestArea2.x;
                                relativeTo15 = harvestArea2.relativeTo;
                                var10 *= harvestArea2.relativeTo.dir;
                                var294 = var299 + var10;
                            }
                            e1Cx4 = e1.cx;
                            var10 = e1.cx;
                            e1Xr3 = e1.xr;
                            var10 += e1.xr;
                            var10 *= 24.0;
                            e1Radius3 = e1.radius;
                            var10 -= e1.radius;
                            widPx6 = harvestArea2.widPx;
                            var10 -= harvestArea2.widPx * 0.5;
                            if (var294 >= var10) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.x;
                                } else {
                                    relativeTo16 = harvestArea2.relativeTo;
                                    cx7 = relativeTo16.cx;
                                    var10 = relativeTo16.cx;
                                    xr4 = relativeTo16.xr;
                                    var10 += relativeTo16.xr;
                                    var10 *= 24.0;
                                    relativeTo17 = harvestArea2.relativeTo;
                                    var10 += harvestArea2.x * harvestArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr4 = e1.xr;
                                var325 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius4 = e1.radius;
                                var327 = var325 + e1.radius;
                                widPx7 = harvestArea2.widPx;
                                var332 = var10 < var327 + harvestArea2.widPx * 0.5;
                            } else {
                                var332 = false;
                            }
                            if (var332) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.y;
                                } else {
                                    relativeTo18 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = harvestArea2.relativeTo;
                                        cy6 = relativeTo19.cy;
                                        var10 = relativeTo19.cy;
                                        yr6 = relativeTo19.yr;
                                        var10 += relativeTo19.yr;
                                        var10 *= 24.0;
                                        relativeTo20 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    } else {
                                        relativeTo21 = harvestArea2.relativeTo;
                                        cy7 = relativeTo21.cy;
                                        var10 = relativeTo21.cy;
                                        yr7 = relativeTo21.yr;
                                        var10 += relativeTo21.yr;
                                        var10 *= 24.0;
                                        hei4 = relativeTo21.hei;
                                        var10 -= relativeTo21.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    }
                                }
                                e1Cy5 = e1.cy;
                                e1Cy6 = e1.cy;
                                e1Yr3 = e1.yr;
                                var365 = (e1Cy6 + e1.yr) * 24.0;
                                e1Hei5 = e1.hei;
                                var369 = var365 - e1.hei * 0.5;
                                e1Hei6 = e1.hei;
                                var373 = var369 - e1.hei * 0.5;
                                heiPx2 = harvestArea2.heiPx;
                                var378 = var10 >= var373 - harvestArea2.heiPx * 0.5;
                            } else {
                                var378 = false;
                            }
                            if (var378) {
                                if (harvestArea2.relativeTo == null) {
                                    var10 = harvestArea2.y;
                                } else {
                                    relativeTo22 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo23 = harvestArea2.relativeTo;
                                        cy8 = relativeTo23.cy;
                                        var10 = relativeTo23.cy;
                                        yr8 = relativeTo23.yr;
                                        var10 += relativeTo23.yr;
                                        var10 *= 24.0;
                                        relativeTo24 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    } else {
                                        relativeTo25 = harvestArea2.relativeTo;
                                        cy9 = relativeTo25.cy;
                                        var10 = relativeTo25.cy;
                                        yr9 = relativeTo25.yr;
                                        var10 += relativeTo25.yr;
                                        var10 *= 24.0;
                                        hei5 = relativeTo25.hei;
                                        var10 -= relativeTo25.hei * 0.5;
                                        var10 += harvestArea2.y;
                                    }
                                }
                                e1Cy7 = e1.cy;
                                e1Cy8 = e1.cy;
                                e1Yr4 = e1.yr;
                                var411 = (e1Cy8 + e1.yr) * 24.0;
                                e1Hei7 = e1.hei;
                                var415 = var411 - e1.hei * 0.5;
                                e1Hei8 = e1.hei;
                                var419 = var415 + e1.hei * 0.5;
                                heiPx3 = harvestArea2.heiPx;
                                var137 = var10 < var419 + harvestArea2.heiPx * 0.5;
                            } else {
                                var137 = false;
                            }
                        }
                    } else {
                        if (harvestArea2.isCircle) {
                            if (harvestArea2.relativeTo == null) {
                                var429 = harvestArea2.x;
                            } else {
                                relativeTo26 = harvestArea2.relativeTo;
                                cx8 = relativeTo26.cx;
                                var433 = relativeTo26.cx + relativeTo26.xr;
                                var10 = harvestArea2.x;
                                relativeTo27 = harvestArea2.relativeTo;
                                var10 *= harvestArea2.relativeTo.dir;
                                var429 = var433 * 24.0 + var10;
                            }
                            if (harvestArea2.relativeTo == null) {
                                var440 = harvestArea2.y;
                            } else {
                                relativeTo28 = harvestArea2.relativeTo;
                                if (harvestArea2.relativeTo.affects[0].length > 0) {
                                    relativeTo29 = harvestArea2.relativeTo;
                                    cy10 = relativeTo29.cy;
                                    var10 = relativeTo29.cy;
                                    yr10 = relativeTo29.yr;
                                    var10 += relativeTo29.yr;
                                    var10 *= 24.0;
                                    relativeTo30 = harvestArea2.relativeTo;
                                    var10 -= harvestArea2.relativeTo.hei * 0.5;
                                    y2 = harvestArea2.y;
                                    var10 += harvestArea2.y;
                                    var440 = var10;
                                } else {
                                    relativeTo31 = harvestArea2.relativeTo;
                                    cy11 = relativeTo31.cy;
                                    var10 = relativeTo31.cy;
                                    yr11 = relativeTo31.yr;
                                    var10 += relativeTo31.yr;
                                    var10 *= 24.0;
                                    hei6 = relativeTo31.hei;
                                    var10 -= relativeTo31.hei * 0.5;
                                    y3 = harvestArea2.y;
                                    var10 += harvestArea2.y;
                                    var440 = var10;
                                }
                            }
                            e1Cx7 = e1.cx;
                            var10 = e1.cx;
                            e1Xr5 = e1.xr;
                            var10 += e1.xr;
                            var10 *= 24.0;
                            e1Cy9 = e1.cy;
                            e1Cy10 = e1.cy;
                            e1Yr5 = e1.yr;
                            var475 = (e1Cy10 + e1.yr) * 24.0;
                            e1Hei9 = e1.hei;
                            var479 = var475 - e1.hei * 0.5;
                            widPx8 = harvestArea2.widPx;
                            var493 = harvestArea2.widPx / 24.0 * 24.0 * 0.5;
                            e1Radius5 = e1.radius;
                            var495 = var493 + e1.radius;
                            widPx9 = harvestArea2.widPx;
                            var498 = harvestArea2.widPx / 24.0;
                            e1Radius6 = e1.radius;
                            var137 = (var429 - var10) * (var429 - var10) + (var440 - var479) * (var440 - var479) <= var495 * (var498 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (harvestArea2.relativeTo == null) {
                                var509 = harvestArea2.x;
                            } else {
                                relativeTo32 = harvestArea2.relativeTo;
                                cx9 = relativeTo32.cx;
                                var513 = relativeTo32.cx + relativeTo32.xr;
                                var10 = harvestArea2.x;
                                relativeTo33 = harvestArea2.relativeTo;
                                var10 *= harvestArea2.relativeTo.dir;
                                var509 = var513 * 24.0 + var10;
                            }
                            e1Cx8 = e1.cx;
                            var522 = (e1.cx + e1.xr) * 24.0;
                            widPx10 = harvestArea2.widPx;
                            var10 = var509 - harvestArea2.widPx * 0.5;
                            e1Radius7 = e1.radius;
                            var10 -= e1.radius * 0.75;
                            if (var522 >= var10) {
                                if (harvestArea2.relativeTo == null) {
                                    var530 = harvestArea2.x;
                                } else {
                                    relativeTo34 = harvestArea2.relativeTo;
                                    cx10 = relativeTo34.cx;
                                    var10 = relativeTo34.cx;
                                    xr5 = relativeTo34.xr;
                                    var10 += relativeTo34.xr;
                                    var10 *= 24.0;
                                    relativeTo35 = harvestArea2.relativeTo;
                                    var10 += harvestArea2.x * harvestArea2.relativeTo.dir;
                                    var530 = var10;
                                }
                                e1Cx9 = e1.cx;
                                var10 = e1.cx;
                                e1Xr6 = e1.xr;
                                var10 += e1.xr;
                                var10 *= 24.0;
                                widPx11 = harvestArea2.widPx;
                                var546 = var530 + harvestArea2.widPx * 0.5;
                                e1Radius8 = e1.radius;
                                var551 = var10 < var546 + e1.radius * 0.75;
                            } else {
                                var551 = false;
                            }
                            if (var551) {
                                if (harvestArea2.relativeTo == null) {
                                    var553 = harvestArea2.y;
                                } else {
                                    relativeTo36 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo37 = harvestArea2.relativeTo;
                                        cy12 = relativeTo37.cy;
                                        var10 = relativeTo37.cy;
                                        yr12 = relativeTo37.yr;
                                        var10 += relativeTo37.yr;
                                        var10 *= 24.0;
                                        relativeTo38 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        y4 = harvestArea2.y;
                                        var10 += harvestArea2.y;
                                        var553 = var10;
                                    } else {
                                        relativeTo39 = harvestArea2.relativeTo;
                                        cy13 = relativeTo39.cy;
                                        var10 = relativeTo39.cy;
                                        yr13 = relativeTo39.yr;
                                        var10 += relativeTo39.yr;
                                        var10 *= 24.0;
                                        hei7 = relativeTo39.hei;
                                        var10 -= relativeTo39.hei * 0.5;
                                        y5 = harvestArea2.y;
                                        var10 += harvestArea2.y;
                                        var553 = var10;
                                    }
                                }
                                e1Cy11 = e1.cy;
                                var10 = e1.cy;
                                e1Yr6 = e1.yr;
                                var10 += e1.yr;
                                var10 *= 24.0;
                                e1Hei10 = e1.hei;
                                var10 -= e1.hei * 0.5;
                                heiPx4 = harvestArea2.heiPx;
                                var589 = var553 - harvestArea2.heiPx * 0.5;
                                e1Radius9 = e1.radius;
                                var594 = var10 >= var589 - e1.radius * 0.75;
                            } else {
                                var594 = false;
                            }
                            if (var594) {
                                if (harvestArea2.relativeTo == null) {
                                    var596 = harvestArea2.y;
                                } else {
                                    relativeTo40 = harvestArea2.relativeTo;
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo41 = harvestArea2.relativeTo;
                                        cy14 = relativeTo41.cy;
                                        var10 = relativeTo41.cy;
                                        yr14 = relativeTo41.yr;
                                        var10 += relativeTo41.yr;
                                        var10 *= 24.0;
                                        relativeTo42 = harvestArea2.relativeTo;
                                        var10 -= harvestArea2.relativeTo.hei * 0.5;
                                        y6 = harvestArea2.y;
                                        var10 += harvestArea2.y;
                                        var596 = var10;
                                    } else {
                                        relativeTo43 = harvestArea2.relativeTo;
                                        cy15 = relativeTo43.cy;
                                        var10 = relativeTo43.cy;
                                        yr15 = relativeTo43.yr;
                                        var10 += relativeTo43.yr;
                                        var10 *= 24.0;
                                        hei8 = relativeTo43.hei;
                                        var10 -= relativeTo43.hei * 0.5;
                                        y7 = harvestArea2.y;
                                        var10 += harvestArea2.y;
                                        var596 = var10;
                                    }
                                }
                                e1Cy12 = e1.cy;
                                var10 = e1.cy;
                                e1Yr7 = e1.yr;
                                var10 += e1.yr;
                                var10 *= 24.0;
                                e1Hei11 = e1.hei;
                                var10 -= e1.hei * 0.5;
                                heiPx5 = harvestArea2.heiPx;
                                var632 = var596 + harvestArea2.heiPx * 0.5;
                                e1Radius10 = e1.radius;
                                var137 = var10 < var632 + e1.radius * 0.75;
                            } else {
                                var137 = false;
                            }
                        }
                    }
                } else {
                    var137 = false;
                }
                if (var137) {
                    e1Cd2 = e1.cd;
                    harvestInf2 = this.harvestInf;
                    harvestInfProps = this.harvestInf.props;
                    tick2 = harvestInfProps.tick;
                    tick3 = cast(harvestInfProps.tick, Float);
                    e1Cd = e1.cd;
                    var645 = tick3 * e1.cd.baseFps;
                    fastCheck2 = e1Cd2.fastCheck;
                    if (e1Cd2.fastCheck.exists(1816133632)) {
                        var649 = true;
                    } else {
                        var10 = Math.ffloor(var645 * 1000.0);
                        var10 /= 1000.0;
                        fastCheck3 = e1Cd2.fastCheck;
                        get2 = e1Cd2.fastCheck.get(1816133632);
                        if (get2 == null || var10 >= get2.frames || !false) {
                            if (var10 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    cdList2 = cast e1Cd2.cdList;
                                    e1Cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var10;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1816133632, var10);
                                    fastCheck4 = e1Cd2.fastCheck;
                                    e1Cd2.fastCheck.set(1816133632, cdInst);
                                    e1Cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        var649 = false;
                    }
                    var669 = !var649;
                } else {
                    var669 = false;
                }
                if (var669) {
                    harvestInf3 = this.harvestInf;
                    atk = tool.atk.AttackUtils.createFromMob(this, this.harvestInf.power, null);
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess()) {
                        e1.cancelVelocities();
                        harvestInf4 = this.harvestInf;
                        harvestInfProps2 = this.harvestInf.props;
                        bump2 = harvestInfProps2.bump;
                        bump3 = cast(harvestInfProps2.bump, Float);
                        dir2 = this.dir;
                        var680 = bump3 * this.dir;
                        if (e1._level != null) {
                            if (e1._level == null) {
                                var43 = null;
                            } else {
                                var43 = e1._level.map;
                            }
                            if (var43 != null) {
                                if (e1._level == null) {
                                    var684 = null;
                                } else {
                                    var684 = e1._level.map;
                                }
                                e1Cx10 = e1.cx;
                                e1Cy13 = e1.cy;
                                var689 = e1.cy + 1;
                                if (e1Cx10 >= 0 && e1Cx10 < var684.wid && var689 >= 0 && var689 < var684.hei) {
                                    wid2 = var684.wid;
                                    var702 = var684.collisions[e1Cx10 + var689 * var684.wid] & 1 != 0;
                                } else {
                                    var702 = true;
                                }
                                if (var702) {
                                    e1Yr8 = e1.yr;
                                    if (e1._level == null) {
                                        var45 = null;
                                    } else {
                                        var45 = e1._level.map;
                                    }
                                    var10 = e1.xr;
                                    e1Yr9 = e1.yr;
                                    var10 = var45.getGroundYr(e1.cx, e1.cy, var10, e1.yr);
                                    if (e1Yr8 >= var10 && e1.dy == 0.0) {
                                        var734 = true;
                                    } else {
                                        if (!e1.ignoreSlopes && Math.abs(e1.dy) < 0.1) {
                                            if (e1._level == null) {
                                                var716 = null;
                                            } else {
                                                var716 = e1._level.map;
                                            }
                                            var718 = e1.cx;
                                            var719 = e1.cy;
                                            var734 = var718 >= 0 && var718 < var716.wid && var719 >= 0 && var719 < var716.hei && var716.collisions[var718 + var719 * var716.wid] & 512 != 0;
                                        } else {
                                            var734 = false;
                                        }
                                    }
                                } else {
                                    if (!e1.ignoreSlopes && Math.abs(e1.dy) < 0.1) {
                                        if (e1._level == null) {
                                            var716 = null;
                                        } else {
                                            var716 = e1._level.map;
                                        }
                                        var718 = e1.cx;
                                        var719 = e1.cy;
                                        var734 = var718 >= 0 && var718 < var716.wid && var719 >= 0 && var719 < var716.hei && var716.collisions[var718 + var719 * var716.wid] & 512 != 0;
                                    } else {
                                        var734 = false;
                                    }
                                }
                            } else {
                                var734 = false;
                            }
                        } else {
                            var734 = false;
                        }
                        e1.bump(var680, (var734 ? -0.2 : 0.0), null);
                    }
                }
            }
        }
        super.fixedUpdate();
        if (!super.isReady()) {
            var hero3: en.Hero = pr.Game.ME.hero;
            if (hero3 == null) {
                var740 = this.dir;
            } else {
                var740 = ((hero3.cx + hero3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var754: Int = (var740 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var754) {
                this.onDirChange(var754);
            }
            this.dir = var754;
        }
        if (this.isOnSide) {
            var var759: Int = (curDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var759) {
                this.onDirChange(var759);
            }
            this.dir = var759;
            var hero: en.Hero = pr.Game.ME.hero;
            var var772: Float = (hero.cx + hero.xr) * 24.0 - hero.radius;
            var var780: Float = (hero.cx + hero.xr) * 24.0 + hero.radius;
            var left: Float = (this.cx + this.xr) * 24.0 - this.radius;
            var right: Float = (this.cx + this.xr) * 24.0 + this.radius;
            if (this.dir == 1 && var780 < right) {
                hero.bump(0.2, 0.0, null);
            }
            if (this.dir == -1 && left < var772) {
                hero.bump(-0.2, 0.0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var eyeSocketSpr2: HSprite;
        var var16: h2d.col.IPoint;
        var var195: h2d.col.IPoint;
        var var32: Entity;
        var var308: Entity;
        var var42: Bool;
        var var354: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var372: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0 + this.sprOffsetX;
        spr2.posChanged = true;
        spr2.y = (this.cy + this.yr) * 24.0 + this.sprOffsetY;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = this.dir * (1.0 + this.breathRatio * 0.02);
        if (this.isOnSide) {
            var spr4: HSprite = this.spr;
            spr4.posChanged = true;
            spr4.scaleY = 1.0 + this.breathRatio * 0.02;
        } else {
            if (this.eyeSocketSpr.visible) {
                eyeSocketSpr2 = this.eyeSocketSpr;
                eyeSocketSpr2.posChanged = true;
                eyeSocketSpr2.y = -345.0 + this.breathRatio * 24.0 * 0.1;
                this.socketEye.y = -79.0 + this.breathRatio * 24.0 * 0.1;
            }
        }
        var frontSpr2: HSprite = this.frontSpr;
        if (!frontSpr2.destroyed && frontSpr2.lib != null && frontSpr2.groupName != null && frontSpr2.frameData != null) {
            var frameData2: FrameData = frontSpr2.frameData;
            frontSpr2.rawTile.setPosition(frameData2.x, frameData2.y);
            frontSpr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var16 = new h2d.col.IPoint();
            if (!frontSpr2.pivot.isUndefined && !frontSpr2.pivot.usingFactor) {
                var16.x = -Std.int(frontSpr2.pivot.coordX + realX2);
                var16.y = -Std.int(frontSpr2.pivot.coordY + realY2);
            } else {
                if (!frontSpr2.pivot.isUndefined && frontSpr2.pivot.usingFactor) {
                    var16.x = -Std.int(realWid2 * frontSpr2.pivot.centerFactorX + realX2);
                    var16.y = -Std.int(realHei2 * frontSpr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = frontSpr2.rawTile.width;
            var rawTileHeight: Float = frontSpr2.rawTile.height;
            var16 = new h2d.col.IPoint();
            if (!frontSpr2.pivot.isUndefined && !frontSpr2.pivot.usingFactor) {
                var16.x = -Std.int(frontSpr2.pivot.coordX);
                var16.y = -Std.int(frontSpr2.pivot.coordY);
            } else {
                if (!frontSpr2.pivot.isUndefined && frontSpr2.pivot.usingFactor) {
                    var16.x = -Std.int(rawTileWidth * frontSpr2.pivot.centerFactorX);
                    var16.y = -Std.int(rawTileHeight * frontSpr2.pivot.centerFactorY);
                }
            }
        }
        frontSpr2.rawTile.dx = var16.x;
        frontSpr2.rawTile.dy = var16.y;
        var baseX: Float = -frontSpr2.rawTile.width * this.spr.pivot.centerFactorX;
        var frontSpr3: HSprite = this.frontSpr;
        if (!frontSpr3.destroyed && frontSpr3.lib != null && frontSpr3.groupName != null && frontSpr3.frameData != null) {
            var frameData3: FrameData = frontSpr3.frameData;
            frontSpr3.rawTile.setPosition(frameData3.x, frameData3.y);
            frontSpr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var195 = new h2d.col.IPoint();
            if (!frontSpr3.pivot.isUndefined && !frontSpr3.pivot.usingFactor) {
                var195.x = -Std.int(frontSpr3.pivot.coordX + realX3);
                var195.y = -Std.int(frontSpr3.pivot.coordY + realY3);
            } else {
                if (!frontSpr3.pivot.isUndefined && frontSpr3.pivot.usingFactor) {
                    var195.x = -Std.int(realWid3 * frontSpr3.pivot.centerFactorX + realX3);
                    var195.y = -Std.int(realHei3 * frontSpr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = frontSpr3.rawTile.width;
            var rawTileHeight2: Float = frontSpr3.rawTile.height;
            var195 = new h2d.col.IPoint();
            if (!frontSpr3.pivot.isUndefined && !frontSpr3.pivot.usingFactor) {
                var195.x = -Std.int(frontSpr3.pivot.coordX);
                var195.y = -Std.int(frontSpr3.pivot.coordY);
            } else {
                if (!frontSpr3.pivot.isUndefined && frontSpr3.pivot.usingFactor) {
                    var195.x = -Std.int(rawTileWidth2 * frontSpr3.pivot.centerFactorX);
                    var195.y = -Std.int(rawTileHeight2 * frontSpr3.pivot.centerFactorY);
                }
            }
        }
        frontSpr3.rawTile.dx = var195.x;
        frontSpr3.rawTile.dy = var195.y;
        var baseY: Float = -frontSpr3.rawTile.height * this.spr.pivot.centerFactorY;
        var eyeSB2: h2d.SpriteBatch = this.eyeSB;
        eyeSB2.posChanged = true;
        eyeSB2.x = baseX;
        eyeSB2.posChanged = true;
        eyeSB2.y = baseY;
        for (eye in this.eyes) {
            if (this.cd.fastCheck.exists(1803550720)) {
                var32 = null;
            } else {
                var32 = this.aTarget;
            }
            eye.target = var32;
            eye.postUpdate((this.cx + this.xr) * 24.0 + this.sprOffsetX + baseX * this.dir, (this.cy + this.yr) * 24.0 + this.sprOffsetY + baseY);
        }
        this.leftArm.update();
        this.rightArm.update();
        for (arm in this.furyArms) {
            arm.update();
        }
        var var306: Bool = !super.isReady() && !this.cd.fastCheck.exists(1803550720);
        var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
        if (var306) {
            var308 = pr.Game.ME.hero;
        } else {
            var308 = this.aTarget;
        }
        socketEye2.target = var308;
        this.socketEye.postUpdate((this.cx + this.xr) * 24.0 + this.sprOffsetX + baseX * this.dir, (this.cy + this.yr) * 24.0 + this.sprOffsetY + baseY);
        if (super.hasOldSkill("change position") && super.getOldSkill("change position").coolDownF > 0.0 && !this.cd.fastCheck.exists(1805647872) && !this.cd.fastCheck.exists(1818230784)) {
            var cd2: tool.Cooldown = this.cd;
            var var346: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1807745024)) {
                var42 = true;
            } else {
                var354 = Math.ffloor(var346 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1807745024);
                if (get2 == null || var354 >= get2.frames || !false) {
                    if (var354 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var354;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1807745024, var354);
                            cd2.fastCheck.set(1807745024, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var42 = false;
            }
            var372 = !var42;
        } else {
            var372 = false;
        }
        if (var372) {
            var socketEye3: en.mob.boss.mamaTick.TickEye = this.socketEye;
            socketEye3.sprBack.visible = socketEye3.sprIris.visible = false;
            this.eyeSocketSpr.set_visible(false);
            this.blinkSocketSpr.set_visible(true);
            var cd3: tool.Cooldown = this.cd;
            var var395: Float = Math.ffloor((3.0 + Math.random() * 3.0) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1818230784);
            if (get3 == null || var395 >= get3.frames || !false) {
                if (var395 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var395;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1818230784, var395);
                        cd3.fastCheck.set(1818230784, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public override function onBossLevelUp(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onBossLevelUp();
        this.furryDone = false;
        var bossLevel2: Int = this.bossLevel;
        switch (bossLevel2) {
            case 2:
                this._level.lAudio.playEvent(this.changePosSfx, null, null, null);
                this.submerge(this.changePosInf.charge);
                var cd2: tool.Cooldown = this.cd;
                var var30: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(169869312);
                if (get2 == null || var30 >= get2.frames || !false) {
                    if (var30 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var30;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(169869312, var30);
                            cd2.fastCheck.set(169869312, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            case 3:
                var var47: Int = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var47) {
                    this.onDirChange(var47);
                }
                this.dir = var47;
                this.goToSide();
                super.getOldSkill("change side").startCooldown(null);
            case 4:
                this._level.lAudio.playEvent(this.changeSideSfx, null, null, null);
                this.submerge(this.changeSideInf.charge);
                var cd3: tool.Cooldown = this.cd;
                var var70: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(169869312);
                if (get3 == null || var70 >= get3.frames || !false) {
                    if (var70 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var70;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(169869312, var70);
                            cd3.fastCheck.set(169869312, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
            case 5:
                var var93: Int = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var93) {
                    this.onDirChange(var93);
                }
                this.dir = var93;
                this.goToSide();
                super.getOldSkill("change side").startCooldown(null);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var20: Bool;
        var var54: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var70: Bool;
        var cd4: tool.Cooldown;
        var var99: Float;
        var var103: Bool;
        var var108: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var tw2: Tweenie;
        var var35: (Void -> Dynamic);
        var var36: (Void -> Float);
        var var37: ((Dynamic) -> Void);
        var var38: ((Float) -> Void);
        var _tween: Tween;
        if (!super.isReady()) {
            if (!Std.is(a.source, en.Hero)) {
                return;
            }
            new EnterRoomBoss((cast a.source : en.Hero));
            this.isEmerged = false;
        }
        super.onDamage(a);
        if (a.dmgType == DamageType.Physical && super.hasOldSkill("change position") && super.getOldSkill("change position").coolDownF > 0.0) {
            var cd2: tool.Cooldown = this.cd;
            var var50: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1805647872)) {
                var20 = true;
            } else {
                var54 = Math.ffloor(var50 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1805647872);
                if (get2 == null || var54 >= get2.frames || !false) {
                    if (var54 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var54;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1805647872, var54);
                            cd2.fastCheck.set(1805647872, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var20 = false;
            }
            var70 = !var20;
        } else {
            var70 = false;
        }
        if (var70) {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1807745024);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
            socketEye2.sprBack.visible = socketEye2.sprIris.visible = false;
            this.eyeSocketSpr.set_visible(false);
            this.blinkSocketSpr.set_visible(false);
            this.hitSocketSpr.set_visible(true);
        } else {
            if (a.dmgType == DamageType.Physical && this.isOnSide) {
                cd4 = this.cd;
                var99 = 0.2 * this.cd.baseFps;
                if (cd4.fastCheck.exists(1803550720)) {
                    var103 = true;
                } else {
                    var108 = Math.ffloor(var99 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(1803550720);
                    if (get4 == null || var108 >= get4.frames || !false) {
                        if (var108 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var108;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1803550720, var108);
                                cd4.fastCheck.set(1803550720, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    var103 = false;
                }
                if (!var103) {
                    for (eye in this.eyes) {
                        eye.target = null;
                    }
                }
                this.breathRatio = -1.0;
                this.breathTween.endWithoutCallbacks();
                tw2 = this.tw;
                var35 = () -> this.breathRatio;
                if (var35 == null) {
                    var36 = null;
                } else {
                    var36 = () -> cast(var35(), Float);
                }
                var37 = (_setV) -> this.breathRatio = cast(_setV, Float);
                var38 = var37;
                _tween = tw2.create_(var36, var38, null, 1.0, TType.TEaseIn, 200.0);
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.onAffectChange(x, isActive);
        if (x == 8 && isActive) {
            this.leftArm.stopAnnounce();
            this.rightArm.stopAnnounce();
            this.onInterrupt();
            this.mouthSpr.set_visible(false);
            if (this.cd.fastCheck.exists(1814036480)) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(1814036480);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                this.cancelDelayers();
            }
        }
    }

    public function cancelDelayers(): Void {
        this.delayer.cancelEverything();
        if (this.cd.fastCheck.exists(169869312) || this.cd.fastCheck.exists(1065353216)) {
            for (atk in this.furiesAtk) {
                if (atk.chargeF > 0.0) {
                    atk.interrupt();
                }
            }
        }
    }

    public override function colorBlink(c: Int, pow_: Null<Float> = 1.0, t: Null<Float> = 0.1): Void {
        var blinkPow: Array<Null<Float>>;
        var tw2: Tweenie;
        var var24: (Void -> Dynamic);
        var var25: (Void -> Float);
        var var26: ((Dynamic) -> Void);
        var var27: ((Float) -> Void);
        var _tween: Tween;
        var tween: Tween;
        if (this.destroyed) {
            return;
        }
        var sprites: Array<h2d.Drawable> = [this.eyeSB, this.eyeSocketSpr, this.hitSocketSpr];
        for (spr in sprites) {
            if (spr == null) {
                continue;
            }
            if (spr.get_colorMatrix() == null) {
                spr.set_colorMatrix(h3d.Matrix.I());
            }
            blinkPow = [pow_];
            tw2 = this.tw;
            var24 = () -> blinkPow[0];
            if (var24 == null) {
                var25 = null;
            } else {
                var25 = () -> cast(var24(), Float);
            }
            var26 = (_setV) -> blinkPow[0] = _setV;
            var27 = var26;
            _tween = Tweenie.inlineL357(tw2, var25, var27, null, 0.0, cast(t, Float) * 1000.0);
            tween = _tween;
            _tween.onUpdate = () -> {
        if (this.destroyed) {
            _tween.endWithoutCallbacks();
            return;
        }
        var colorMatrix: h3d.Matrix = spr.get_colorMatrix();
        this.colorBlend(colorMatrix, c, cast(blinkPow[0], Float));
        return;
    };
            _tween.onEnd = () -> {
        if (this.destroyed) {
            return;
        }
        spr.set_colorMatrix(this.colorMatrix);
        return;
    };
        }
    }

    public function submerge(t: Float): Void {
        var var24: spine.AnimationState.TrackEntry;
        var tracks2: Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var114: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var var124: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects4: Array<Dynamic>;
        var var155: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var42: Float;
        var length3: Int;
        var var43: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var var45: spine.AnimationState.TrackEntry;
        var tracks3: Array<spine.AnimationState.TrackEntry>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects5: Array<Dynamic>;
        var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var236: Int;
        var dyn: Dynamic;
        var var239: Int;
        var dyn2: Dynamic;
        var var243: spine.AnimationState.TrackEntry;
        var var247: Int;
        var var255: Int;
        var var264: Int;
        var var272: Int;
        var var277: spine.AnimationState;
        var var282: Int;
        var var288: spine.AnimationState;
        var var293: Int;
        var var300: Int;
        var dyn3: Dynamic;
        var var54: spine.Event;
        var var306: Int;
        var objects2: Array<Dynamic>;
        var var340: spine.AnimationState.TrackEntry;
        var tracks4: Array<spine.AnimationState.TrackEntry>;
        var length5: Int;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var377: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var objects6: Array<Dynamic>;
        var var389: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var objects7: Array<Dynamic>;
        var var421: Float;
        var data3: spine.AnimationStateData;
        var animation3: spine.Animation;
        var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix3: Float;
        var get3: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var436: Float;
        var length6: Int;
        var var441: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key3: Dynamic;
        var value3: Dynamic;
        var var455: spine.AnimationState.TrackEntry;
        var tracks5: Array<spine.AnimationState.TrackEntry>;
        var length7: Int;
        var queue13: spine.AnimationState.EventQueue;
        var timelinesRotation3: Array<Float>;
        var objects8: Array<Dynamic>;
        var listeners3: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var515: Int;
        var dyn4: Dynamic;
        var var518: Int;
        var dyn5: Dynamic;
        var var522: spine.AnimationState.TrackEntry;
        var var527: Int;
        var var536: Int;
        var var545: Int;
        var var553: Int;
        var var559: spine.AnimationState;
        var var564: Int;
        var var570: spine.AnimationState;
        var var575: Int;
        var var582: Int;
        var dyn6: Dynamic;
        var var586: spine.Event;
        var var589: Int;
        var objects9: Array<Dynamic>;
        var armAnim: spine.SpineAnimation;
        var animState3: spine.AnimationState;
        var data4: spine.AnimationStateData;
        var findAnimation4: spine.Animation;
        var var624: Bool;
        var var631: spine.AnimationState.TrackEntry;
        var tracks6: Array<spine.AnimationState.TrackEntry>;
        var length8: Int;
        var tracks7: Array<spine.AnimationState.TrackEntry>;
        var mixingFrom2: spine.AnimationState.TrackEntry;
        var queue16: spine.AnimationState.EventQueue;
        var objects10: Array<Dynamic>;
        var queue17: spine.AnimationState.EventQueue;
        var objects11: Array<Dynamic>;
        var var665: spine.AnimationState;
        var var667: spine.AnimationState.TrackEntry;
        var queue18: spine.AnimationState.EventQueue;
        var objects12: Array<Dynamic>;
        var mixingFrom3: spine.AnimationState.TrackEntry;
        var var679: spine.AnimationState.TrackEntry;
        var queue19: spine.AnimationState.EventQueue;
        var objects13: Array<Dynamic>;
        var trackEntryPool2: spine.support.utils.Pool;
        var obtain4: spine.AnimationState.TrackEntry;
        var var711: Float;
        var data5: spine.AnimationStateData;
        var animation4: spine.Animation;
        var tempAnimationStateDataKey4: spine.AnimationStateData.AnimationStateDataKey;
        var tempAnimationStateDataKey5: spine.AnimationStateData.AnimationStateDataKey;
        var tempAnimationStateDataKey6: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix4: Float;
        var get4: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var726: Float;
        var length9: Int;
        var var731: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key4: Dynamic;
        var value4: Dynamic;
        var var745: spine.AnimationState.TrackEntry;
        var tracks8: Array<spine.AnimationState.TrackEntry>;
        var length10: Int;
        var tracks9: Array<spine.AnimationState.TrackEntry>;
        var queue20: spine.AnimationState.EventQueue;
        var mixDuration2: Float;
        var timelinesRotation4: Array<Float>;
        var length11: Int;
        var queue21: spine.AnimationState.EventQueue;
        var objects14: Array<Dynamic>;
        var var797: spine.AnimationState;
        var queue22: spine.AnimationState.EventQueue;
        var objects15: Array<Dynamic>;
        var var803: spine.AnimationState;
        var listeners4: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var805: Int;
        var dyn7: Dynamic;
        var var808: Int;
        var dyn8: Dynamic;
        var var812: spine.AnimationState.TrackEntry;
        var var817: Int;
        var var826: Int;
        var var835: Int;
        var var843: Int;
        var var848: spine.AnimationState;
        var var853: Int;
        var var859: spine.AnimationState;
        var var864: Int;
        var var871: Int;
        var dyn9: Dynamic;
        var var875: spine.Event;
        var var878: Int;
        var objects16: Array<Dynamic>;
        var var61: (Void -> Float);
        var var63: ((Float) -> Void);
        var var65: TType;
        this.isOnSide = false;
        super.set_targetable(false);
        this.cameraTrackingDisabled = true;
        super.lockAiS(t);
        super.setAffectS(5, 99999.0, 0.0, null);
        this.hasEntityTouchChecks = false;
        en.loot.Ammo.dropFromEntity(this, null, false);
        if (this.leftArm.anim.visible) {
            var animState: spine.AnimationState = this.leftArm.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("disappear");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "disappear");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var85: Bool = true;
            if (animState.tracks.length > 0) {
                var24 = animState.tracks[0];
            } else {
                tracks2 = cast animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var24 = null;
            }
            if (var24 != null) {
                if (var24.nextTrackLast == -1.0) {
                    animState.tracks[0] = var24.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var24);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var24);
                    queue3.AnimationState_this.animationsChanged = true;
                    var114 = var24.next;
                    while (var114 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        objects3 = queue4.objects;
                        queue4.objects.push(var114);
                        var114 = var114.next;
                    }
                    var24.next = null;
                    var24 = var24.mixingFrom;
                    var85 = false;
                } else {
                    var124 = var24.next;
                    while (var124 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        objects4 = queue5.objects;
                        queue5.objects.push(var124);
                        var124 = var124.next;
                    }
                    var24.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (var24 == null) {
                var155 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = var24.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var42 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var169 in 0...length3) {
                        var43 = get2[var169];
                        key2 = var43.key;
                        if ((var43.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            value2 = var43.value;
                            var42 = cast(var43.value, Float);
                            break;
                        }
                    }
                }
                var155 = var42;
            }
            obtain2.mixDuration = var155;
            if (animState.tracks.length > 0) {
                var45 = animState.tracks[0];
            } else {
                tracks3 = cast animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var45 = null;
            }
            animState.tracks[0] = obtain2;
            if (var45 != null) {
                if (var85) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var45);
                }
                obtain2.mixingFrom = var45;
                obtain2.mixTime = 0.0;
                if (var45.mixingFrom != null && var45.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var45.mixTime / var45.mixDuration)));
                }
                timelinesRotation2 = var45.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects5 = queue8.objects;
                listeners2 = cast queue8.AnimationState_this.listeners;
                var236 = 0;
                while (var236 < objects5.length) {
                    dyn = objects5[var236];
                    var239 = cast(dyn, Int);
                    dyn2 = objects5[var236 + 1];
                    var243 = dyn2;
                    if (true) {
                        switch (var239) {
                            case 0:
                                if (var243.listener != null) {
                                    var243.listener.start(var243);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].start(var243);
                                    var247++;
                                }
                            case 1:
                                if (var243.listener != null) {
                                    var243.listener.interrupt(var243);
                                }
                                var255 = 0;
                                while (var255 < listeners2.length) {
                                    listeners2[var255].interrupt(var243);
                                    var255++;
                                }
                            case 2:
                                if (var243.listener != null) {
                                    var243.listener.end(var243);
                                }
                                var264 = 0;
                                while (var264 < listeners2.length) {
                                    listeners2[var264].end(var243);
                                    var264++;
                                }
                                if (var243.listener != null) {
                                    var243.listener.dispose(var243);
                                }
                                var272 = 0;
                                while (var272 < listeners2.length) {
                                    listeners2[var272].dispose(var243);
                                    var272++;
                                }
                                var277 = queue8.AnimationState_this;
                                queue8.AnimationState_this.trackEntryPool.free(var243);
                            case 3:
                                if (var243.listener != null) {
                                    var243.listener.dispose(var243);
                                }
                                var282 = 0;
                                while (var282 < listeners2.length) {
                                    listeners2[var282].dispose(var243);
                                    var282++;
                                }
                                var288 = queue8.AnimationState_this;
                                queue8.AnimationState_this.trackEntryPool.free(var243);
                            case 4:
                                if (var243.listener != null) {
                                    var243.listener.complete(var243);
                                }
                                var293 = 0;
                                while (var293 < listeners2.length) {
                                    listeners2[var293].complete(var243);
                                    var293++;
                                }
                            case 5:
                                var300 = var236;
                                var236++;
                                dyn3 = objects5[var300 + 2];
                                var54 = dyn3;
                                if (var243.listener != null) {
                                    var243.listener.event(var243, var54);
                                }
                                var306 = 0;
                                while (var306 < listeners2.length) {
                                    listeners2[var306].event(var243, var54);
                                    var306++;
                                }
                        }
                    }
                    var236 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
        if (this.rightArm.anim.visible) {
            var animState2: spine.AnimationState = this.rightArm.anim.state;
            var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("disappear");
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "disappear");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var333: Bool = true;
            if (animState2.tracks.length > 0) {
                var340 = animState2.tracks[0];
            } else {
                tracks4 = cast animState2.tracks;
                length5 = tracks4.length;
                if (length5 > 1) {
                    tracks4.splice(1, 1 - length5);
                } else {
                    if (length5 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var340 = null;
            }
            if (var340 != null) {
                if (var340.nextTrackLast == -1.0) {
                    animState2.tracks[0] = var340.mixingFrom;
                    queue9 = animState2.queue;
                    queue9.objects.push(1);
                    queue9.objects.push(var340);
                    queue10 = animState2.queue;
                    queue10.objects.push(2);
                    queue10.objects.push(var340);
                    queue10.AnimationState_this.animationsChanged = true;
                    var377 = var340.next;
                    while (var377 != null) {
                        queue11 = animState2.queue;
                        queue11.objects.push(3);
                        objects6 = queue11.objects;
                        queue11.objects.push(var377);
                        var377 = var377.next;
                    }
                    var340.next = null;
                    var340 = var340.mixingFrom;
                    var333 = false;
                } else {
                    var389 = var340.next;
                    while (var389 != null) {
                        queue12 = animState2.queue;
                        queue12.objects.push(3);
                        objects7 = queue12.objects;
                        queue12.objects.push(var389);
                        var389 = var389.next;
                    }
                    var340.next = null;
                }
            }
            var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
            obtain3.trackIndex = 0;
            obtain3.animation = findAnimation3;
            obtain3.loop = false;
            obtain3.eventThreshold = 0.0;
            obtain3.attachmentThreshold = 0.0;
            obtain3.drawOrderThreshold = 0.0;
            obtain3.animationStart = 0.0;
            obtain3.animationEnd = findAnimation3.getDuration();
            obtain3.animationLast = -1.0;
            obtain3.nextAnimationLast = -1.0;
            obtain3.delay = 0.0;
            obtain3.trackTime = 0.0;
            obtain3.trackLast = -1.0;
            obtain3.nextTrackLast = -1.0;
            obtain3.trackEnd = 999999999.0;
            obtain3.timeScale = 1.0;
            obtain3.alpha = 1.0;
            obtain3.interruptAlpha = 1.0;
            obtain3.mixTime = 0.0;
            if (var340 == null) {
                var421 = 0.0;
            } else {
                data3 = animState2.data;
                animation3 = var340.animation;
                if (animation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation3 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation3;
                data3.tempAnimationStateDataKey.a2 = findAnimation3;
                tempAnimationStateDataKey3 = data3.tempAnimationStateDataKey;
                defaultMix3 = data3.defaultMix;
                get3 = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
                var436 = defaultMix3;
                if (get3 != null) {
                    length6 = get3.length;
                    for (var439 in 0...length6) {
                        var441 = get3[var439];
                        key3 = var441.key;
                        if ((var441.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                            value3 = var441.value;
                            var436 = cast(var441.value, Float);
                            break;
                        }
                    }
                }
                var421 = var436;
            }
            obtain3.mixDuration = var421;
            if (animState2.tracks.length > 0) {
                var455 = animState2.tracks[0];
            } else {
                tracks5 = cast animState2.tracks;
                length7 = tracks5.length;
                if (length7 > 1) {
                    tracks5.splice(1, 1 - length7);
                } else {
                    if (length7 < 1) {
                        tracks5[1 - 1] = null;
                    }
                }
                var455 = null;
            }
            animState2.tracks[0] = obtain3;
            if (var455 != null) {
                if (var333) {
                    queue13 = animState2.queue;
                    queue13.objects.push(1);
                    queue13.objects.push(var455);
                }
                obtain3.mixingFrom = var455;
                obtain3.mixTime = 0.0;
                if (var455.mixingFrom != null && var455.mixDuration > 0.0) {
                    obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var455.mixTime / var455.mixDuration)));
                }
                timelinesRotation3 = var455.timelinesRotation;
                (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
            }
            var queue14: spine.AnimationState.EventQueue = animState2.queue;
            queue14.objects.push(0);
            queue14.objects.push(obtain3);
            queue14.AnimationState_this.animationsChanged = true;
            var queue15: spine.AnimationState.EventQueue = animState2.queue;
            if (!queue15.drainDisabled) {
                queue15.drainDisabled = true;
                objects8 = queue15.objects;
                listeners3 = cast queue15.AnimationState_this.listeners;
                var515 = 0;
                while (var515 < objects8.length) {
                    dyn4 = objects8[var515];
                    var518 = cast(dyn4, Int);
                    dyn5 = objects8[var515 + 1];
                    var522 = dyn5;
                    if (true) {
                        switch (var518) {
                            case 0:
                                if (var522.listener != null) {
                                    var522.listener.start(var522);
                                }
                                var527 = 0;
                                while (var527 < listeners3.length) {
                                    listeners3[var527].start(var522);
                                    var527++;
                                }
                            case 1:
                                if (var522.listener != null) {
                                    var522.listener.interrupt(var522);
                                }
                                var536 = 0;
                                while (var536 < listeners3.length) {
                                    listeners3[var536].interrupt(var522);
                                    var536++;
                                }
                            case 2:
                                if (var522.listener != null) {
                                    var522.listener.end(var522);
                                }
                                var545 = 0;
                                while (var545 < listeners3.length) {
                                    listeners3[var545].end(var522);
                                    var545++;
                                }
                                if (var522.listener != null) {
                                    var522.listener.dispose(var522);
                                }
                                var553 = 0;
                                while (var553 < listeners3.length) {
                                    listeners3[var553].dispose(var522);
                                    var553++;
                                }
                                var559 = queue15.AnimationState_this;
                                queue15.AnimationState_this.trackEntryPool.free(var522);
                            case 3:
                                if (var522.listener != null) {
                                    var522.listener.dispose(var522);
                                }
                                var564 = 0;
                                while (var564 < listeners3.length) {
                                    listeners3[var564].dispose(var522);
                                    var564++;
                                }
                                var570 = queue15.AnimationState_this;
                                queue15.AnimationState_this.trackEntryPool.free(var522);
                            case 4:
                                if (var522.listener != null) {
                                    var522.listener.complete(var522);
                                }
                                var575 = 0;
                                while (var575 < listeners3.length) {
                                    listeners3[var575].complete(var522);
                                    var575++;
                                }
                            case 5:
                                var582 = var515;
                                var515++;
                                dyn6 = objects8[var582 + 2];
                                var586 = dyn6;
                                if (var522.listener != null) {
                                    var522.listener.event(var522, var586);
                                }
                                var589 = 0;
                                while (var589 < listeners3.length) {
                                    listeners3[var589].event(var522, var586);
                                    var589++;
                                }
                        }
                    }
                    var515 += 2;
                }
                objects9 = queue15.objects;
                objects9.splice(0, objects9.length);
                queue15.drainDisabled = false;
            }
        }
        this.leftArm.stopAnnounce();
        this.rightArm.stopAnnounce();
        for (arm in this.furyArms) {
            if (arm.anim.visible) {
                armAnim = arm.anim;
                animState3 = arm.anim.state;
                data4 = animState3.data;
                findAnimation4 = animState3.data.skeletonData.findAnimation("disappear");
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("Animation not found: " + "disappear");
                }
                if (findAnimation4 == null) {
                    throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
                }
                var624 = true;
                if (animState3.tracks.length > 0) {
                    var631 = animState3.tracks[0];
                } else {
                    tracks6 = cast animState3.tracks;
                    length8 = tracks6.length;
                    if (length8 > 1) {
                        tracks6.splice(1, 1 - length8);
                    } else {
                        if (length8 < 1) {
                            tracks6[1 - 1] = null;
                        }
                    }
                    var631 = null;
                }
                if (var631 != null) {
                    if (var631.nextTrackLast == -1.0) {
                        tracks7 = cast animState3.tracks;
                        mixingFrom2 = var631.mixingFrom;
                        tracks7[0] = var631.mixingFrom;
                        queue16 = animState3.queue;
                        queue16.objects.push(1);
                        objects10 = queue16.objects;
                        queue16.objects.push(var631);
                        queue17 = animState3.queue;
                        queue17.objects.push(2);
                        objects11 = queue17.objects;
                        queue17.objects.push(var631);
                        var665 = queue17.AnimationState_this;
                        queue17.AnimationState_this.animationsChanged = true;
                        var667 = var631.next;
                        while (var667 != null) {
                            queue18 = animState3.queue;
                            queue18.objects.push(3);
                            objects12 = queue18.objects;
                            queue18.objects.push(var667);
                            var667 = var667.next;
                        }
                        var631.next = null;
                        mixingFrom3 = var631.mixingFrom;
                        var631 = var631.mixingFrom;
                        var624 = false;
                    } else {
                        var679 = var631.next;
                        while (var679 != null) {
                            queue19 = animState3.queue;
                            queue19.objects.push(3);
                            objects13 = queue19.objects;
                            queue19.objects.push(var679);
                            var679 = var679.next;
                        }
                        var631.next = null;
                    }
                }
                trackEntryPool2 = animState3.trackEntryPool;
                obtain4 = animState3.trackEntryPool.obtain();
                obtain4.trackIndex = 0;
                obtain4.animation = findAnimation4;
                obtain4.loop = false;
                obtain4.eventThreshold = 0.0;
                obtain4.attachmentThreshold = 0.0;
                obtain4.drawOrderThreshold = 0.0;
                obtain4.animationStart = 0.0;
                obtain4.animationEnd = findAnimation4.getDuration();
                obtain4.animationLast = -1.0;
                obtain4.nextAnimationLast = -1.0;
                obtain4.delay = 0.0;
                obtain4.trackTime = 0.0;
                obtain4.trackLast = -1.0;
                obtain4.nextTrackLast = -1.0;
                obtain4.trackEnd = 999999999.0;
                obtain4.timeScale = 1.0;
                obtain4.alpha = 1.0;
                obtain4.interruptAlpha = 1.0;
                obtain4.mixTime = 0.0;
                if (var631 == null) {
                    var711 = 0.0;
                } else {
                    data5 = animState3.data;
                    animation4 = var631.animation;
                    if (animation4 == null) {
                        throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                    }
                    if (findAnimation4 == null) {
                        throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                    }
                    tempAnimationStateDataKey4 = data5.tempAnimationStateDataKey;
                    data5.tempAnimationStateDataKey.a1 = animation4;
                    tempAnimationStateDataKey5 = data5.tempAnimationStateDataKey;
                    data5.tempAnimationStateDataKey.a2 = findAnimation4;
                    tempAnimationStateDataKey6 = data5.tempAnimationStateDataKey;
                    defaultMix4 = data5.defaultMix;
                    get4 = cast data5.animationToMixTime.get(tempAnimationStateDataKey6.getHashCode());
                    var726 = defaultMix4;
                    if (get4 != null) {
                        length9 = get4.length;
                        for (var729 in 0...length9) {
                            var731 = get4[var729];
                            key4 = var731.key;
                            if ((var731.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey6)) {
                                value4 = var731.value;
                                var726 = cast(var731.value, Float);
                                break;
                            }
                        }
                    }
                    var711 = var726;
                }
                obtain4.mixDuration = var711;
                if (animState3.tracks.length > 0) {
                    var745 = animState3.tracks[0];
                } else {
                    tracks8 = cast animState3.tracks;
                    length10 = tracks8.length;
                    if (length10 > 1) {
                        tracks8.splice(1, 1 - length10);
                    } else {
                        if (length10 < 1) {
                            tracks8[1 - 1] = null;
                        }
                    }
                    var745 = null;
                }
                tracks9 = cast animState3.tracks;
                animState3.tracks[0] = obtain4;
                if (var745 != null) {
                    if (var624) {
                        queue20 = animState3.queue;
                        queue20.objects.push(1);
                        queue20.objects.push(var745);
                    }
                    obtain4.mixingFrom = var745;
                    obtain4.mixTime = 0.0;
                    if (var745.mixingFrom != null && var745.mixDuration > 0.0) {
                        mixDuration2 = var745.mixDuration;
                        obtain4.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var745.mixTime / var745.mixDuration)));
                    }
                    timelinesRotation4 = var745.timelinesRotation;
                    length11 = timelinesRotation4.length;
                    (cast timelinesRotation4.splice(0, timelinesRotation4.length) : Array<Float>);
                }
                queue21 = animState3.queue;
                queue21.objects.push(0);
                objects14 = queue21.objects;
                queue21.objects.push(obtain4);
                var797 = queue21.AnimationState_this;
                queue21.AnimationState_this.animationsChanged = true;
                queue22 = animState3.queue;
                if (!queue22.drainDisabled) {
                    queue22.drainDisabled = true;
                    objects15 = queue22.objects;
                    var803 = queue22.AnimationState_this;
                    listeners4 = cast queue22.AnimationState_this.listeners;
                    var805 = 0;
                    while (var805 < objects15.length) {
                        dyn7 = objects15[var805];
                        var808 = cast(dyn7, Int);
                        dyn8 = objects15[var805 + 1];
                        var812 = dyn8;
                        if (true) {
                            switch (var808) {
                                case 0:
                                    if (var812.listener != null) {
                                        var812.listener.start(var812);
                                    }
                                    var817 = 0;
                                    while (var817 < listeners4.length) {
                                        listeners4[var817].start(var812);
                                        var817++;
                                    }
                                case 1:
                                    if (var812.listener != null) {
                                        var812.listener.interrupt(var812);
                                    }
                                    var826 = 0;
                                    while (var826 < listeners4.length) {
                                        listeners4[var826].interrupt(var812);
                                        var826++;
                                    }
                                case 2:
                                    if (var812.listener != null) {
                                        var812.listener.end(var812);
                                    }
                                    var835 = 0;
                                    while (var835 < listeners4.length) {
                                        listeners4[var835].end(var812);
                                        var835++;
                                    }
                                    if (var812.listener != null) {
                                        var812.listener.dispose(var812);
                                    }
                                    var843 = 0;
                                    while (var843 < listeners4.length) {
                                        listeners4[var843].dispose(var812);
                                        var843++;
                                    }
                                    var848 = queue22.AnimationState_this;
                                    queue22.AnimationState_this.trackEntryPool.free(var812);
                                case 3:
                                    if (var812.listener != null) {
                                        var812.listener.dispose(var812);
                                    }
                                    var853 = 0;
                                    while (var853 < listeners4.length) {
                                        listeners4[var853].dispose(var812);
                                        var853++;
                                    }
                                    var859 = queue22.AnimationState_this;
                                    queue22.AnimationState_this.trackEntryPool.free(var812);
                                case 4:
                                    if (var812.listener != null) {
                                        var812.listener.complete(var812);
                                    }
                                    var864 = 0;
                                    while (var864 < listeners4.length) {
                                        listeners4[var864].complete(var812);
                                        var864++;
                                    }
                                case 5:
                                    var871 = var805;
                                    var805++;
                                    dyn9 = objects15[var871 + 2];
                                    var875 = dyn9;
                                    if (var812.listener != null) {
                                        var812.listener.event(var812, var875);
                                    }
                                    var878 = 0;
                                    while (var878 < listeners4.length) {
                                        listeners4[var878].event(var812, var875);
                                        var878++;
                                    }
                            }
                        }
                        var805 += 2;
                    }
                    objects16 = queue22.objects;
                    objects16.splice(0, objects16.length);
                    queue22.drainDisabled = false;
                }
            }
            arm.stopAnnounce();
        }
        var tw2: Tweenie = this.tw;
        var var60: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var60 == null) {
            var61 = null;
        } else {
            var61 = () -> cast(var60(), Float);
        }
        var var62: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var63 = var62;
        if (t == this.changePosInf.charge) {
            var65 = TType.TElasticStart;
        } else {
            var65 = TType.TEaseOut;
        }
        var _tween: Tween = tw2.create_(var61, var63, null, 610.0, var65, t * 1000.0);
        super.cleanDOT();
        super.removeAllAffects(94);
        this.cancelDelayers();
        if (this.bossRushModifiers.furiesOnEveryPhase && (this.bossLevel : Int) % 2 == 1) {
            this.furryDone = false;
        }
        this.leftWall.show();
        this.rightWall.show();
    }

    public function emerge(t: Float, target: Float): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var var12: TType;
        var var19: (Void -> Void);
        super.lockAiS(t);
        this.hasEntityTouchChecks = true;
        super.set_targetable(true);
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var10 = var9;
        if (target == 410.0) {
            var12 = TType.TElasticEnd;
        } else {
            var12 = TType.TEaseOut;
        }
        var _tween: Tween = tw2.create_(var8, var10, null, target, var12, t * 1000.0);
        var var18: (Void -> Bool) = function(): Bool {
        this.removeAllAffects(5);
        this.cameraTrackingDisabled = false;
        return false;
    };
        var19 = var18;
        _tween.end(var19);
    }

    public function initSkillsInf(): Void {
        this.impaleInf = super.getOldSkillInfos("impale");
        var var3: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }> = ([] : Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }>);
        var3.push(cast super.getOldSkillInfos("slash " + 1));
        var3.push(cast super.getOldSkillInfos("slash " + 2));
        var3.push(cast super.getOldSkillInfos("slash " + 3));
        this.slashInf = var3;
        this.spitInf = super.getOldSkillInfos("spit");
        this.changePosInf = super.getOldSkillInfos("change position");
        this.changeSideInf = super.getOldSkillInfos("change side");
        this.diagoSlashInf = super.getOldSkillInfos("diagonal slash");
        this.harvestInf = super.getOldSkillInfos("harvest");
        this.changePosSfx = hxd.Res.load(this.changePosInf.sfxCharge).toSound();
        this.changeSideSfx = hxd.Res.load(this.changeSideInf.sfxCharge).toSound();
        this.harvestArea = new tool.Area((cast(this.harvestInf.props.range, Int) : Int) * 24, cast 480);
        this.harvestArea.setRelativePos(this, this.harvestArea.widPx * 0.5 + this.radius * 0.5 - 192.0, -this.harvestArea.heiPx * 0.5 + 60.0);
    }

    public override function initSkills(): Void {
        var var36: Int;
        var furies2: Array<(Void -> Void)>;
        var initFury: (Void -> Void);
        var var42: Int;
        var furies3: Array<(Void -> Void)>;
        var var54: Int;
        var furies4: Array<(Void -> Void)>;
        super.initSkills();
        if (this.furies == null || this.furies.length == 0) {
            this.furies = [this.initPyramidFury, this.initReversePyramidFury, this.initLeftWaveFury, this.initRightWaveFury];
        }
        this.furiesAtk = ([] : Array<tool.skill.OldMobSkill>);
        var bossLevel2: Int = this.bossLevel;
        switch (bossLevel2) {
            case 1:
                this.initChangePosition();
                this.initImpale();
                if (this.bossRushModifiers.furiesOnEveryPhase) {
                    var42 = 0;
                    furies3 = cast this.furies;
                    while (true) {
                        if (var42 >= furies3.length) {
                            break;
                        }
                        initFury = furies3[var42];
                        var42++;
                        initFury();
                    }
                }
            case 2:
                this.initRandomFury();
            case 3:
                this.initChangeSide();
                this.initSpit();
                this.initDiagonalSlash();
                this.initSlash(0, 2);
                this.initSlash(2);
                if (this.bossRushModifiers.furiesOnEveryPhase) {
                    var54 = 0;
                    furies4 = cast this.furies;
                    while (true) {
                        if (var54 >= furies4.length) {
                            break;
                        }
                        initFury = furies4[var54];
                        var54++;
                        initFury();
                    }
                }
            case 4:
                this.initRandomFury();
            default:
                this.initChangeSide();
                this.initSpit();
                this.initDiagonalSlash();
                this.initHarvest();
                this.initSlash(0, 1);
                this.initSlash(1, 2);
                this.initSlash(2);
                if (this.bossRushModifiers.furiesOnEveryPhase) {
                    var36 = 0;
                    furies2 = cast this.furies;
                    while (true) {
                        if (var36 >= furies2.length) {
                            break;
                        }
                        initFury = furies2[var36];
                        var36++;
                        initFury();
                    }
                }
        }
    }

    public function initChangePosition(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.changePosInf);
        var area: tool.Area = new tool.Area((this.battleground.length + 2) * 24, cast 144);
        area.setAbsolutePos((this.leftSide - 1) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - 72.0);
        atk.areas.push(area);
        atk.ignoreInterrupt = true;
        atk.canUse = function(): Bool {
        if (!this.moveBlocked()) {
            return !this.cd.fastCheck.exists(58720256);
        }
        return false;
    };
        atk.dynOnChargeStart = (__anon_29722).bind(__ClosureCtx_15003.Ctx(atk, this));
        atk.dynOnChargeComplete = (__anon_29724).bind(__ClosureCtx_15003.Ctx(atk, this));
    }

    public function goToSide(): Void {
        var var114: Int;
        var var33: spine.AnimationState.TrackEntry;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var162: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var172: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var203: Float;
        var length6: Int;
        var var49: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var51: spine.AnimationState.TrackEntry;
        var queue13: spine.AnimationState.EventQueue;
        var dyn4: Dynamic;
        var var288: Int;
        var dyn5: Dynamic;
        var var292: spine.AnimationState.TrackEntry;
        var var296: Int;
        var var304: Int;
        var var313: Int;
        var var321: Int;
        var var331: Int;
        var var342: Int;
        var var349: Int;
        var dyn6: Dynamic;
        var var60: spine.Event;
        var var355: Int;
        var var78: (Void -> Float);
        var var80: ((Float) -> Void);
        var side: Int = this.dir;
        this.hei = 144.0;
        this.radius = 48.0;
        this.eyeSocketSpr.set_visible(false);
        this.blinkSocketSpr.set_visible(false);
        this.hitSocketSpr.set_visible(false);
        var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
        socketEye2.sprBack.visible = socketEye2.sprIris.visible = false;
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1807745024);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        var cd4: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1805647872);
        if (get4 != null) {
            cd4.cdList.remove(get4);
            get4.frames = 0.0;
            cd4.fastCheck.remove(get4.k);
        }
        var var110: Int = (-side >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var110) {
            this.onDirChange(var110);
        }
        this.dir = var110;
        if (side == 1) {
            var114 = this.rightSide;
        } else {
            var114 = this.leftSide;
        }
        super.setPosCase(var114, this.cy, null, null);
        this.sprOffsetX = -this.dir * 96.0;
        this.sprOffsetY = 610.0;
        this.leftArm.anim.set_visible(true);
        var animState2: spine.AnimationState = this.leftArm.anim.state;
        var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("appear");
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "appear");
        }
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var129: Bool = true;
        if (animState2.tracks.length > 0) {
            var33 = animState2.tracks[0];
        } else {
            var tracks4: Array<spine.AnimationState.TrackEntry> = cast animState2.tracks;
            var length5: Int = tracks4.length;
            if (length5 > 1) {
                tracks4.splice(1, 1 - length5);
            } else {
                if (length5 < 1) {
                    tracks4[1 - 1] = null;
                }
            }
            var33 = null;
        }
        if (var33 != null) {
            if (var33.nextTrackLast == -1.0) {
                animState2.tracks[0] = var33.mixingFrom;
                queue9 = animState2.queue;
                queue9.objects.push(1);
                queue9.objects.push(var33);
                queue10 = animState2.queue;
                queue10.objects.push(2);
                queue10.objects.push(var33);
                queue10.AnimationState_this.animationsChanged = true;
                var162 = var33.next;
                while (var162 != null) {
                    queue11 = animState2.queue;
                    queue11.objects.push(3);
                    queue11.objects.push(var162);
                    var162 = var162.next;
                }
                var33.next = null;
                var33 = var33.mixingFrom;
                var129 = false;
            } else {
                var172 = var33.next;
                while (var172 != null) {
                    queue12 = animState2.queue;
                    queue12.objects.push(3);
                    queue12.objects.push(var172);
                    var172 = var172.next;
                }
                var33.next = null;
            }
        }
        var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
        obtain3.trackIndex = 0;
        obtain3.animation = findAnimation3;
        obtain3.loop = false;
        obtain3.eventThreshold = 0.0;
        obtain3.attachmentThreshold = 0.0;
        obtain3.drawOrderThreshold = 0.0;
        obtain3.animationStart = 0.0;
        obtain3.animationEnd = findAnimation3.getDuration();
        obtain3.animationLast = -1.0;
        obtain3.nextAnimationLast = -1.0;
        obtain3.delay = 0.0;
        obtain3.trackTime = 0.0;
        obtain3.trackLast = -1.0;
        obtain3.nextTrackLast = -1.0;
        obtain3.trackEnd = 999999999.0;
        obtain3.timeScale = 1.0;
        obtain3.alpha = 1.0;
        obtain3.interruptAlpha = 1.0;
        obtain3.mixTime = 0.0;
        if (var33 == null) {
            var203 = 0.0;
        } else {
            var data3: spine.AnimationStateData = animState2.data;
            var animation3: spine.Animation = var33.animation;
            if (animation3 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data3.tempAnimationStateDataKey.a1 = animation3;
            data3.tempAnimationStateDataKey.a2 = findAnimation3;
            var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey = data3.tempAnimationStateDataKey;
            var defaultMix3: Float = data3.defaultMix;
            var get5: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
            var var48: Float = defaultMix3;
            if (get5 != null) {
                length6 = get5.length;
                for (var218 in 0...length6) {
                    var49 = get5[var218];
                    if ((var49.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                        var48 = cast(var49.value, Float);
                        break;
                    }
                }
            }
            var203 = var48;
        }
        obtain3.mixDuration = var203;
        if (animState2.tracks.length > 0) {
            var51 = animState2.tracks[0];
        } else {
            var tracks5: Array<spine.AnimationState.TrackEntry> = cast animState2.tracks;
            var length7: Int = tracks5.length;
            if (length7 > 1) {
                tracks5.splice(1, 1 - length7);
            } else {
                if (length7 < 1) {
                    tracks5[1 - 1] = null;
                }
            }
            var51 = null;
        }
        animState2.tracks[0] = obtain3;
        if (var51 != null) {
            if (var129) {
                queue13 = animState2.queue;
                queue13.objects.push(1);
                queue13.objects.push(var51);
            }
            obtain3.mixingFrom = var51;
            obtain3.mixTime = 0.0;
            if (var51.mixingFrom != null && var51.mixDuration > 0.0) {
                obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var51.mixTime / var51.mixDuration)));
            }
            var timelinesRotation3: Array<Float> = var51.timelinesRotation;
            (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
        }
        var queue14: spine.AnimationState.EventQueue = animState2.queue;
        queue14.objects.push(0);
        queue14.objects.push(obtain3);
        queue14.AnimationState_this.animationsChanged = true;
        var queue15: spine.AnimationState.EventQueue = animState2.queue;
        if (!queue15.drainDisabled) {
            queue15.drainDisabled = true;
            var objects5: Array<Dynamic> = queue15.objects;
            var listeners3: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue15.AnimationState_this.listeners;
            var var285: Int = 0;
            while (var285 < objects5.length) {
                dyn4 = objects5[var285];
                var288 = cast(dyn4, Int);
                dyn5 = objects5[var285 + 1];
                var292 = dyn5;
                if (true) {
                    switch (var288) {
                        case 0:
                            if (var292.listener != null) {
                                var292.listener.start(var292);
                            }
                            var296 = 0;
                            while (var296 < listeners3.length) {
                                listeners3[var296].start(var292);
                                var296++;
                            }
                        case 1:
                            if (var292.listener != null) {
                                var292.listener.interrupt(var292);
                            }
                            var304 = 0;
                            while (var304 < listeners3.length) {
                                listeners3[var304].interrupt(var292);
                                var304++;
                            }
                        case 2:
                            if (var292.listener != null) {
                                var292.listener.end(var292);
                            }
                            var313 = 0;
                            while (var313 < listeners3.length) {
                                listeners3[var313].end(var292);
                                var313++;
                            }
                            if (var292.listener != null) {
                                var292.listener.dispose(var292);
                            }
                            var321 = 0;
                            while (var321 < listeners3.length) {
                                listeners3[var321].dispose(var292);
                                var321++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var292);
                        case 3:
                            if (var292.listener != null) {
                                var292.listener.dispose(var292);
                            }
                            var331 = 0;
                            while (var331 < listeners3.length) {
                                listeners3[var331].dispose(var292);
                                var331++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var292);
                        case 4:
                            if (var292.listener != null) {
                                var292.listener.complete(var292);
                            }
                            var342 = 0;
                            while (var342 < listeners3.length) {
                                listeners3[var342].complete(var292);
                                var342++;
                            }
                        case 5:
                            var349 = var285;
                            var285++;
                            dyn6 = objects5[var349 + 2];
                            var60 = dyn6;
                            if (var292.listener != null) {
                                var292.listener.event(var292, var60);
                            }
                            var355 = 0;
                            while (var355 < listeners3.length) {
                                listeners3[var355].event(var292, var60);
                                var355++;
                            }
                    }
                }
                var285 += 2;
            }
            var objects4: Array<Dynamic> = queue15.objects;
            objects4.splice(0, objects4.length);
            queue15.drainDisabled = false;
        }
        this.leftArm.rx = this.spr.x + this.dir * 2 * 24;
        this.leftArm.ry = 0.0;
        this.rightArm.rx = this.spr.x + this.dir * 4 * 24;
        this.rightArm.ry = 24.0;
        this.delayer.addS(null, function() {
        var var18: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var85: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var95: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var126: Float;
        var length3: Int;
        var var38: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var queue9: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var tempAnimationStateDataKey3: Int;
        var dyn2: Dynamic;
        var var214: spine.AnimationState.TrackEntry;
        var var218: Int;
        var var226: Int;
        var var235: Int;
        var var243: Int;
        var var253: Int;
        var var264: Int;
        var var271: Int;
        var dyn3: Dynamic;
        var var49: spine.Event;
        var var277: Int;
        this.rightArm.anim.set_visible(true);
        var animState: spine.AnimationState = this.rightArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("appear");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "appear");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var58: Bool = true;
        if (animState.tracks.length > 0) {
            var18 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var18 = null;
        }
        if (var18 != null) {
            if (var18.nextTrackLast == -1.0) {
                animState.tracks[0] = var18.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var18);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var18);
                queue3.AnimationState_this.animationsChanged = true;
                var85 = var18.next;
                while (var85 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var85);
                    var85 = var85.next;
                }
                var18.next = null;
                var18 = var18.mixingFrom;
                var58 = false;
            } else {
                var95 = var18.next;
                while (var95 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var95);
                    var95 = var95.next;
                }
                var18.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var18 == null) {
            var126 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var18.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var37: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var140 in 0...length3) {
                    var38 = get2[var140];
                    if ((var38.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var37 = cast(var38.value, Float);
                        break;
                    }
                }
            }
            var126 = var37;
        }
        obtain2.mixDuration = var126;
        if (animState.tracks.length > 0) {
            queue9 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            queue9 = null;
        }
        animState.tracks[0] = obtain2;
        if (queue9 != null) {
            if (var58) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(queue9);
            }
            obtain2.mixingFrom = queue9;
            obtain2.mixTime = 0.0;
            if (queue9.mixingFrom != null && queue9.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(queue9.mixTime / queue9.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = queue9.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var207: Int = 0;
            while (var207 < objects3.length) {
                dyn = objects3[var207];
                tempAnimationStateDataKey3 = cast(dyn, Int);
                dyn2 = objects3[var207 + 1];
                var214 = dyn2;
                if (true) {
                    switch (tempAnimationStateDataKey3) {
                        case 0:
                            if (var214.listener != null) {
                                var214.listener.start(var214);
                            }
                            var218 = 0;
                            while (var218 < listeners2.length) {
                                listeners2[var218].start(var214);
                                var218++;
                            }
                        case 1:
                            if (var214.listener != null) {
                                var214.listener.interrupt(var214);
                            }
                            var226 = 0;
                            while (var226 < listeners2.length) {
                                listeners2[var226].interrupt(var214);
                                var226++;
                            }
                        case 2:
                            if (var214.listener != null) {
                                var214.listener.end(var214);
                            }
                            var235 = 0;
                            while (var235 < listeners2.length) {
                                listeners2[var235].end(var214);
                                var235++;
                            }
                            if (var214.listener != null) {
                                var214.listener.dispose(var214);
                            }
                            var243 = 0;
                            while (var243 < listeners2.length) {
                                listeners2[var243].dispose(var214);
                                var243++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var214);
                        case 3:
                            if (var214.listener != null) {
                                var214.listener.dispose(var214);
                            }
                            var253 = 0;
                            while (var253 < listeners2.length) {
                                listeners2[var253].dispose(var214);
                                var253++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var214);
                        case 4:
                            if (var214.listener != null) {
                                var214.listener.complete(var214);
                            }
                            var264 = 0;
                            while (var264 < listeners2.length) {
                                listeners2[var264].complete(var214);
                                var264++;
                            }
                        case 5:
                            var271 = var207;
                            var207++;
                            dyn3 = objects3[var271 + 2];
                            var49 = dyn3;
                            if (var214.listener != null) {
                                var214.listener.event(var214, var49);
                            }
                            var277 = 0;
                            while (var277 < listeners2.length) {
                                listeners2[var277].event(var214, var49);
                                var277++;
                            }
                    }
                }
                var207 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
    }, 0.1);
        if (side == 1) {
            this.rightWall.hide();
        } else {
            this.leftWall.hide();
        }
        this.isOnSide = true;
        this.emerge(this.changeSideInf.charge, 24.0);
        this._level.viewport.shakeS(0.0, 2.0, this.changeSideInf.charge * 1.3);
        var oldSkill: OldSkill = super.getOldSkill("change side");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "change side";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null, false, 0.0, null);
        var offset: Array<Float> = [0.2];
        var width: Int = 10;
        var tw2: Tweenie = this.tw;
        var var77: (Void -> Dynamic) = () -> offset[0];
        if (var77 == null) {
            var78 = null;
        } else {
            var78 = () -> cast(var77(), Float);
        }
        var var79: ((Dynamic) -> Void) = (_setV) -> offset[0] = cast(_setV, Float);
        var80 = var79;
        var _tween: Tween = tw2.create_(var78, var80, null, 1.0, TType.TEaseOut, this.changeSideInf.charge * 0.3 * 1000.0);
        _tween.update(() -> {
        var cd3: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var x: Float;
        var cd2: tool.Cooldown = this.cd;
        var animation3: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1820327936)) {
            cd3 = true;
        } else {
            var var33: Float = Math.ffloor(animation3 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1820327936);
            if (get2 == null || var33 >= get2.frames || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1820327936, var33);
                        cd2.fastCheck.set(1820327936, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            cd3 = false;
        }
        if (cd3) {
            return;
        }
        var curOff: Float = offset[0] * width;
        if (side == 1) {
            x = this.rightSide + 4.5;
        } else {
            x = this.leftSide - 3.5;
        }
        this._level.fx.waterHeavyHit(x * 24.0, this.lastWaterY, false);
        this._level.fx.landDirt(x * 24.0, this.lastWaterY);
        var var75: Int = Math.floor(curOff);
        for (i in 1...var75) {
            this.delayer.addS(null, (__anon_29730).bind(__ClosureCtx_15005.Ctx(this, x, i)), i * 0.1);
        }
        return;
    });
    }

    public function initChangeSide(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.changeSideInf);
        var area: tool.Area = new tool.Area((this.battleground.length + 2) * 24, cast 144);
        area.setAbsolutePos((this.leftSide - 1) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - 72.0);
        atk.areas.push(area);
        atk.ignoreInterrupt = true;
        atk.canUse = () -> !this.moveBlocked();
        atk.dynOnChargeStart = () -> {
        var var31: Float;
        var var51: Float;
        var var68: en.mob.boss.MamaTick;
        var var69: pr.Level;
        var fx2: Fx;
        var var73: Float;
        var var74: en.mob.boss.MamaTick;
        var lastWaterY2: Float;
        var var77: en.mob.boss.MamaTick;
        var var78: pr.Level;
        var fx3: Fx;
        var var83: Float;
        var var84: en.mob.boss.MamaTick;
        var lastWaterY3: Float;
        var var87: en.mob.boss.MamaTick;
        var var88: pr.Level;
        var fx4: Fx;
        var var93: Float;
        var var94: en.mob.boss.MamaTick;
        var lastWaterY4: Float;
        var var97: en.mob.boss.MamaTick;
        var var98: pr.Level;
        var var29: Bool = this.hasOldSkill("change position") && this.getOldSkill("change position").coolDownF > 0.0;
        var var30: en.mob.boss.MamaTick = this;
        if (var29) {
            var31 = this.changePosInf.charge;
        } else {
            var31 = this.changeSideInf.charge;
        }
        var30.submerge(var31);
        this._level.viewport.shakeS(0.0, 1.5, this.changeSideInf.charge);
        if (this.hasOldSkill("change position")) {
            var coolDownF2: Float = this.getOldSkill("change position").coolDownF;
            if (coolDownF2 > 0.0) {
                return;
            }
        }
        var dir2: Int = this.dir;
        if (dir2 == 1) {
            var51 = this.cx - 3.5;
        } else {
            var51 = this.cx + 4.5;
        }
        var x: Float = var51 * 24.0;
        this._level.fx.waterHeavyHit(x, this.lastWaterY, false);
        this._level.fx.landDirt(x, this.lastWaterY);
        for (i in 1...9) {
            var68 = this;
            var69 = var68._level;
            fx2 = var68._level.fx;
            var73 = x + i * 24;
            var74 = this;
            lastWaterY2 = var74.lastWaterY;
            fx2.waterHeavyHit(var73, var74.lastWaterY, false);
            var77 = this;
            var78 = var77._level;
            fx3 = var77._level.fx;
            var83 = x - i * 24;
            var84 = this;
            lastWaterY3 = var84.lastWaterY;
            fx3.waterHeavyHit(var83, var84.lastWaterY, false);
            var87 = this;
            var88 = var87._level;
            fx4 = var87._level.fx;
            var93 = x + i * 24;
            var94 = this;
            lastWaterY4 = var94.lastWaterY;
            fx4.landDirt(var93, var94.lastWaterY);
            var97 = this;
            var98 = var97._level;
            var97._level.fx.landDirt(x - i * 24, this.lastWaterY);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnChargeComplete = () -> this.goToSide();
    }

    public function onInterrupt(): Void {
        var var18: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var81: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var91: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var122: Float;
        var length3: Int;
        var var38: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var40: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var206: Int;
        var dyn2: Dynamic;
        var var210: spine.AnimationState.TrackEntry;
        var var214: Int;
        var var222: Int;
        var var231: Int;
        var var239: Int;
        var var249: Int;
        var var260: Int;
        var var267: Int;
        var dyn3: Dynamic;
        var var49: spine.Event;
        var var273: Int;
        var var304: spine.AnimationState.TrackEntry;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var341: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var353: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var385: Float;
        var length6: Int;
        var var405: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var419: spine.AnimationState.TrackEntry;
        var queue13: spine.AnimationState.EventQueue;
        var dyn4: Dynamic;
        var var482: Int;
        var dyn5: Dynamic;
        var var486: spine.AnimationState.TrackEntry;
        var var491: Int;
        var var500: Int;
        var var509: Int;
        var var517: Int;
        var var528: Int;
        var var539: Int;
        var var546: Int;
        var dyn6: Dynamic;
        var var550: spine.Event;
        var var553: Int;
        var animState: spine.AnimationState = this.leftArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var14: Bool = true;
        if (animState.tracks.length > 0) {
            var18 = animState.tracks[0];
        } else {
            var tracks2: Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var18 = null;
        }
        if (var18 != null) {
            if (var18.nextTrackLast == -1.0) {
                animState.tracks[0] = var18.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var18);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var18);
                queue3.AnimationState_this.animationsChanged = true;
                var81 = var18.next;
                while (var81 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var81);
                    var81 = var81.next;
                }
                var18.next = null;
                var18 = var18.mixingFrom;
                var14 = false;
            } else {
                var91 = var18.next;
                while (var91 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var91);
                    var91 = var91.next;
                }
                var18.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = true;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var18 == null) {
            var122 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var18.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var37: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var136 in 0...length3) {
                    var38 = get2[var136];
                    if ((var38.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var37 = cast(var38.value, Float);
                        break;
                    }
                }
            }
            var122 = var37;
        }
        obtain2.mixDuration = var122;
        if (animState.tracks.length > 0) {
            var40 = animState.tracks[0];
        } else {
            var tracks3: Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var40 = null;
        }
        animState.tracks[0] = obtain2;
        if (var40 != null) {
            if (var14) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var40);
            }
            obtain2.mixingFrom = var40;
            obtain2.mixTime = 0.0;
            if (var40.mixingFrom != null && var40.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var40.mixTime / var40.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var40.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue8.AnimationState_this.listeners;
            var var203: Int = 0;
            while (var203 < objects3.length) {
                dyn = objects3[var203];
                var206 = cast(dyn, Int);
                dyn2 = objects3[var203 + 1];
                var210 = dyn2;
                if (true) {
                    switch (var206) {
                        case 0:
                            if (var210.listener != null) {
                                var210.listener.start(var210);
                            }
                            var214 = 0;
                            while (var214 < listeners2.length) {
                                listeners2[var214].start(var210);
                                var214++;
                            }
                        case 1:
                            if (var210.listener != null) {
                                var210.listener.interrupt(var210);
                            }
                            var222 = 0;
                            while (var222 < listeners2.length) {
                                listeners2[var222].interrupt(var210);
                                var222++;
                            }
                        case 2:
                            if (var210.listener != null) {
                                var210.listener.end(var210);
                            }
                            var231 = 0;
                            while (var231 < listeners2.length) {
                                listeners2[var231].end(var210);
                                var231++;
                            }
                            if (var210.listener != null) {
                                var210.listener.dispose(var210);
                            }
                            var239 = 0;
                            while (var239 < listeners2.length) {
                                listeners2[var239].dispose(var210);
                                var239++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var210);
                        case 3:
                            if (var210.listener != null) {
                                var210.listener.dispose(var210);
                            }
                            var249 = 0;
                            while (var249 < listeners2.length) {
                                listeners2[var249].dispose(var210);
                                var249++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var210);
                        case 4:
                            if (var210.listener != null) {
                                var210.listener.complete(var210);
                            }
                            var260 = 0;
                            while (var260 < listeners2.length) {
                                listeners2[var260].complete(var210);
                                var260++;
                            }
                        case 5:
                            var267 = var203;
                            var203++;
                            dyn3 = objects3[var267 + 2];
                            var49 = dyn3;
                            if (var210.listener != null) {
                                var210.listener.event(var210, var49);
                            }
                            var273 = 0;
                            while (var273 < listeners2.length) {
                                listeners2[var273].event(var210, var49);
                                var273++;
                            }
                    }
                }
                var203 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        var animState2: spine.AnimationState = this.rightArm.anim.state;
        var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("idle");
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
        }
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var297: Bool = true;
        if (animState2.tracks.length > 0) {
            var304 = animState2.tracks[0];
        } else {
            var tracks4: Array<spine.AnimationState.TrackEntry> = cast animState2.tracks;
            var length5: Int = tracks4.length;
            if (length5 > 1) {
                tracks4.splice(1, 1 - length5);
            } else {
                if (length5 < 1) {
                    tracks4[1 - 1] = null;
                }
            }
            var304 = null;
        }
        if (var304 != null) {
            if (var304.nextTrackLast == -1.0) {
                animState2.tracks[0] = var304.mixingFrom;
                queue9 = animState2.queue;
                queue9.objects.push(1);
                queue9.objects.push(var304);
                queue10 = animState2.queue;
                queue10.objects.push(2);
                queue10.objects.push(var304);
                queue10.AnimationState_this.animationsChanged = true;
                var341 = var304.next;
                while (var341 != null) {
                    queue11 = animState2.queue;
                    queue11.objects.push(3);
                    queue11.objects.push(var341);
                    var341 = var341.next;
                }
                var304.next = null;
                var304 = var304.mixingFrom;
                var297 = false;
            } else {
                var353 = var304.next;
                while (var353 != null) {
                    queue12 = animState2.queue;
                    queue12.objects.push(3);
                    queue12.objects.push(var353);
                    var353 = var353.next;
                }
                var304.next = null;
            }
        }
        var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
        obtain3.trackIndex = 0;
        obtain3.animation = findAnimation3;
        obtain3.loop = true;
        obtain3.eventThreshold = 0.0;
        obtain3.attachmentThreshold = 0.0;
        obtain3.drawOrderThreshold = 0.0;
        obtain3.animationStart = 0.0;
        obtain3.animationEnd = findAnimation3.getDuration();
        obtain3.animationLast = -1.0;
        obtain3.nextAnimationLast = -1.0;
        obtain3.delay = 0.0;
        obtain3.trackTime = 0.0;
        obtain3.trackLast = -1.0;
        obtain3.nextTrackLast = -1.0;
        obtain3.trackEnd = 999999999.0;
        obtain3.timeScale = 1.0;
        obtain3.alpha = 1.0;
        obtain3.interruptAlpha = 1.0;
        obtain3.mixTime = 0.0;
        if (var304 == null) {
            var385 = 0.0;
        } else {
            var data3: spine.AnimationStateData = animState2.data;
            var animation3: spine.Animation = var304.animation;
            if (animation3 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data3.tempAnimationStateDataKey.a1 = animation3;
            data3.tempAnimationStateDataKey.a2 = findAnimation3;
            var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey = data3.tempAnimationStateDataKey;
            var defaultMix3: Float = data3.defaultMix;
            var get3: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
            var var400: Float = defaultMix3;
            if (get3 != null) {
                length6 = get3.length;
                for (var403 in 0...length6) {
                    var405 = get3[var403];
                    if ((var405.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                        var400 = cast(var405.value, Float);
                        break;
                    }
                }
            }
            var385 = var400;
        }
        obtain3.mixDuration = var385;
        if (animState2.tracks.length > 0) {
            var419 = animState2.tracks[0];
        } else {
            var tracks5: Array<spine.AnimationState.TrackEntry> = cast animState2.tracks;
            var length7: Int = tracks5.length;
            if (length7 > 1) {
                tracks5.splice(1, 1 - length7);
            } else {
                if (length7 < 1) {
                    tracks5[1 - 1] = null;
                }
            }
            var419 = null;
        }
        animState2.tracks[0] = obtain3;
        if (var419 != null) {
            if (var297) {
                queue13 = animState2.queue;
                queue13.objects.push(1);
                queue13.objects.push(var419);
            }
            obtain3.mixingFrom = var419;
            obtain3.mixTime = 0.0;
            if (var419.mixingFrom != null && var419.mixDuration > 0.0) {
                obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var419.mixTime / var419.mixDuration)));
            }
            var timelinesRotation3: Array<Float> = var419.timelinesRotation;
            (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
        }
        var queue14: spine.AnimationState.EventQueue = animState2.queue;
        queue14.objects.push(0);
        queue14.objects.push(obtain3);
        queue14.AnimationState_this.animationsChanged = true;
        var queue15: spine.AnimationState.EventQueue = animState2.queue;
        if (!queue15.drainDisabled) {
            queue15.drainDisabled = true;
            var objects4: Array<Dynamic> = queue15.objects;
            var listeners3: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue15.AnimationState_this.listeners;
            var var479: Int = 0;
            while (var479 < objects4.length) {
                dyn4 = objects4[var479];
                var482 = cast(dyn4, Int);
                dyn5 = objects4[var479 + 1];
                var486 = dyn5;
                if (true) {
                    switch (var482) {
                        case 0:
                            if (var486.listener != null) {
                                var486.listener.start(var486);
                            }
                            var491 = 0;
                            while (var491 < listeners3.length) {
                                listeners3[var491].start(var486);
                                var491++;
                            }
                        case 1:
                            if (var486.listener != null) {
                                var486.listener.interrupt(var486);
                            }
                            var500 = 0;
                            while (var500 < listeners3.length) {
                                listeners3[var500].interrupt(var486);
                                var500++;
                            }
                        case 2:
                            if (var486.listener != null) {
                                var486.listener.end(var486);
                            }
                            var509 = 0;
                            while (var509 < listeners3.length) {
                                listeners3[var509].end(var486);
                                var509++;
                            }
                            if (var486.listener != null) {
                                var486.listener.dispose(var486);
                            }
                            var517 = 0;
                            while (var517 < listeners3.length) {
                                listeners3[var517].dispose(var486);
                                var517++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var486);
                        case 3:
                            if (var486.listener != null) {
                                var486.listener.dispose(var486);
                            }
                            var528 = 0;
                            while (var528 < listeners3.length) {
                                listeners3[var528].dispose(var486);
                                var528++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var486);
                        case 4:
                            if (var486.listener != null) {
                                var486.listener.complete(var486);
                            }
                            var539 = 0;
                            while (var539 < listeners3.length) {
                                listeners3[var539].complete(var486);
                                var539++;
                            }
                        case 5:
                            var546 = var479;
                            var479++;
                            dyn6 = objects4[var546 + 2];
                            var550 = dyn6;
                            if (var486.listener != null) {
                                var486.listener.event(var486, var550);
                            }
                            var553 = 0;
                            while (var553 < listeners3.length) {
                                listeners3[var553].event(var486, var550);
                                var553++;
                            }
                    }
                }
                var479 += 2;
            }
            var objects5: Array<Dynamic> = queue15.objects;
            objects5.splice(0, objects5.length);
            queue15.drainDisabled = false;
        }
    }

    public function impale(arm: en.mob.boss.mamaTick.TickArm, x: Float): Void {
        var var26: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var136: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var var146: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var objects4: Array<Dynamic>;
        var var177: Float;
        var length3: Int;
        var var44: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var key2: Dynamic;
        var value2: Dynamic;
        var var46: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var261: Int;
        var dyn2: Dynamic;
        var var265: spine.AnimationState.TrackEntry;
        var var269: Int;
        var var277: Int;
        var var286: Int;
        var var294: Int;
        var var299: spine.AnimationState;
        var var304: Int;
        var var310: spine.AnimationState;
        var var315: Int;
        var var322: Int;
        var dyn3: Dynamic;
        var var55: spine.Event;
        var var328: Int;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var377: Float;
        var areaRelativeTo2: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var384: Float;
        var areaRelativeTo: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var394: Float;
        var e1Radius: Float;
        var var396: Float;
        var areaWidPx: Float;
        var var408: Float;
        var areaRelativeTo3: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var415: Float;
        var areaRelativeTo4: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var426: Float;
        var e1Radius2: Float;
        var var428: Float;
        var areaWidPx2: Float;
        var var73: Bool;
        var var439: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var455: Float;
        var areaRelativeTo7: Entity;
        var areaRelativeTo8: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var468: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var479: Float;
        var e1Hei: Float;
        var var483: Float;
        var e1Hei2: Float;
        var var487: Float;
        var areaWidPx3: Float;
        var var75: Bool;
        var var499: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var515: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var528: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var539: Float;
        var e1Hei3: Float;
        var var543: Float;
        var e1Hei4: Float;
        var var547: Float;
        var areaWidPx4: Float;
        var var374: Bool;
        var var561: Float;
        var areaRelativeTo13: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var568: Float;
        var areaRelativeTo14: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var579: Float;
        var e1Radius3: Float;
        var var581: Float;
        var areaWidPx5: Float;
        var var587: Float;
        var areaRelativeTo15: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var594: Float;
        var areaRelativeTo16: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var605: Float;
        var e1Radius4: Float;
        var var607: Float;
        var areaWidPx6: Float;
        var var612: Bool;
        var var614: Float;
        var areaRelativeTo17: Entity;
        var areaRelativeTo18: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var630: Float;
        var areaRelativeTo19: Entity;
        var areaRelativeTo20: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var643: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var654: Float;
        var e1Hei5: Float;
        var var658: Float;
        var e1Hei6: Float;
        var var662: Float;
        var areaHeiPx: Float;
        var var667: Bool;
        var var669: Float;
        var areaRelativeTo21: Entity;
        var areaRelativeTo22: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var685: Float;
        var areaRelativeTo23: Entity;
        var areaRelativeTo24: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var698: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var709: Float;
        var e1Hei7: Float;
        var var713: Float;
        var e1Hei8: Float;
        var var717: Float;
        var areaHeiPx2: Float;
        var var727: Float;
        var areaRelativeTo25: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var732: Float;
        var areaRelativeTo26: Entity;
        var var743: Float;
        var areaRelativeTo27: Entity;
        var areaRelativeTo28: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var757: Float;
        var areaRelativeTo29: Entity;
        var areaRelativeTo30: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var771: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var785: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var791: Float;
        var e1Hei9: Float;
        var var795: Float;
        var areaWidPx7: Float;
        var var808: Float;
        var e1Radius5: Float;
        var var810: Float;
        var areaWidPx8: Float;
        var var812: Float;
        var e1Radius6: Float;
        var var823: Float;
        var areaRelativeTo31: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var828: Float;
        var areaRelativeTo32: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var842: Float;
        var areaWidPx9: Float;
        var var846: Float;
        var e1Radius7: Float;
        var var853: Float;
        var areaRelativeTo33: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var858: Float;
        var areaRelativeTo34: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var870: Float;
        var areaWidPx10: Float;
        var var876: Float;
        var e1Radius8: Float;
        var var881: Bool;
        var var884: Float;
        var areaRelativeTo35: Entity;
        var areaRelativeTo36: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var898: Float;
        var areaRelativeTo37: Entity;
        var areaRelativeTo38: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var912: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var926: Float;
        var e1Hei10: Float;
        var var930: Float;
        var areaHeiPx3: Float;
        var var934: Float;
        var e1Radius9: Float;
        var var939: Bool;
        var var942: Float;
        var areaRelativeTo39: Entity;
        var areaRelativeTo40: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var956: Float;
        var areaRelativeTo41: Entity;
        var areaRelativeTo42: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var970: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var984: Float;
        var e1Hei11: Float;
        var var988: Float;
        var areaHeiPx4: Float;
        var var992: Float;
        var e1Radius10: Float;
        var area: tool.Area = new tool.Area(36.0, cast(this.impaleInf.props.height, Float) * 24.0);
        var y: Float = (this.cy + this.yr) * 24.0 - cast(this.impaleInf.props.height, Float) * 0.5 * 24.0;
        area.setAbsolutePos(x, y);
        arm.rx = x;
        arm.anim.set_visible(true);
        var animState: spine.AnimationState = arm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atk1");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atk1");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var106: Bool = true;
        if (animState.tracks.length > 0) {
            var26 = animState.tracks[0];
        } else {
            var tracks2: Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var26 = null;
        }
        if (var26 != null) {
            if (var26.nextTrackLast == -1.0) {
                animState.tracks[0] = var26.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var26);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var26);
                queue3.AnimationState_this.animationsChanged = true;
                var136 = var26.next;
                while (var136 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    objects3 = queue4.objects;
                    queue4.objects.push(var136);
                    var136 = var136.next;
                }
                var26.next = null;
                var26 = var26.mixingFrom;
                var106 = false;
            } else {
                var146 = var26.next;
                while (var146 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    objects4 = queue5.objects;
                    queue5.objects.push(var146);
                    var146 = var146.next;
                }
                var26.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var26 == null) {
            var177 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var26.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>> = cast data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var43: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var191 in 0...length3) {
                    var44 = get2[var191];
                    key2 = var44.key;
                    if ((var44.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        value2 = var44.value;
                        var43 = cast(var44.value, Float);
                        break;
                    }
                }
            }
            var177 = var43;
        }
        obtain2.mixDuration = var177;
        if (animState.tracks.length > 0) {
            var46 = animState.tracks[0];
        } else {
            var tracks3: Array<spine.AnimationState.TrackEntry> = cast animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var46 = null;
        }
        animState.tracks[0] = obtain2;
        if (var46 != null) {
            if (var106) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var46);
            }
            obtain2.mixingFrom = var46;
            obtain2.mixTime = 0.0;
            if (var46.mixingFrom != null && var46.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var46.mixTime / var46.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var46.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects5: Array<Dynamic> = queue8.objects;
            var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue8.AnimationState_this.listeners;
            var var258: Int = 0;
            while (var258 < objects5.length) {
                dyn = objects5[var258];
                var261 = cast(dyn, Int);
                dyn2 = objects5[var258 + 1];
                var265 = dyn2;
                if (true) {
                    switch (var261) {
                        case 0:
                            if (var265.listener != null) {
                                var265.listener.start(var265);
                            }
                            var269 = 0;
                            while (var269 < listeners2.length) {
                                listeners2[var269].start(var265);
                                var269++;
                            }
                        case 1:
                            if (var265.listener != null) {
                                var265.listener.interrupt(var265);
                            }
                            var277 = 0;
                            while (var277 < listeners2.length) {
                                listeners2[var277].interrupt(var265);
                                var277++;
                            }
                        case 2:
                            if (var265.listener != null) {
                                var265.listener.end(var265);
                            }
                            var286 = 0;
                            while (var286 < listeners2.length) {
                                listeners2[var286].end(var265);
                                var286++;
                            }
                            if (var265.listener != null) {
                                var265.listener.dispose(var265);
                            }
                            var294 = 0;
                            while (var294 < listeners2.length) {
                                listeners2[var294].dispose(var265);
                                var294++;
                            }
                            var299 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var265);
                        case 3:
                            if (var265.listener != null) {
                                var265.listener.dispose(var265);
                            }
                            var304 = 0;
                            while (var304 < listeners2.length) {
                                listeners2[var304].dispose(var265);
                                var304++;
                            }
                            var310 = queue8.AnimationState_this;
                            queue8.AnimationState_this.trackEntryPool.free(var265);
                        case 4:
                            if (var265.listener != null) {
                                var265.listener.complete(var265);
                            }
                            var315 = 0;
                            while (var315 < listeners2.length) {
                                listeners2[var315].complete(var265);
                                var315++;
                            }
                        case 5:
                            var322 = var258;
                            var258++;
                            dyn3 = objects5[var322 + 2];
                            var55 = dyn3;
                            if (var265.listener != null) {
                                var265.listener.event(var265, var55);
                            }
                            var328 = 0;
                            while (var328 < listeners2.length) {
                                listeners2[var328].event(var265, var55);
                                var328++;
                            }
                    }
                }
                var258 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        this._level.fx.waterHeavyHit(x, this.lastWaterY);
        this._level.fx.landDirt(x, this.lastWaterY);
        var fx2: Fx = this._level.fx;
        var lDisp2: LevelDisp = this._level.lDisp;
        fx2.playMamaAnim(Std.downcast(lDisp2, SwampHeart).mTickVfxTop, "fxMamaTickAtk1", x, this.lastWaterY + (cast(this.impaleInf.props.height, Float) - 2.5) * 24.0, this.dir, 0.7, null);
        this._level.viewport.shakeS(0.0, 0.6, 0.3);
        if (this._team == null) {
            e = null;
        } else {
            var var366: tool.Team = this._team;
            e = var366.opponentsIterator.reset(var366);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                if (e1.useRectHitbox) {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var377 = area.x;
                        } else {
                            areaRelativeTo2 = area.relativeTo;
                            cx2 = areaRelativeTo2.cx;
                            cx3 = areaRelativeTo2.cx;
                            xr2 = areaRelativeTo2.xr;
                            var384 = (cx3 + areaRelativeTo2.xr) * 24.0;
                            areaRelativeTo = area.relativeTo;
                            var377 = var384 + area.x * area.relativeTo.dir;
                        }
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var394 = (e1Cx2 + e1.xr) * 24.0;
                        e1Radius = e1.radius;
                        var396 = var394 - e1.radius;
                        areaWidPx = area.widPx;
                        if (var377 >= var396 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area.relativeTo == null) {
                                var408 = area.x;
                            } else {
                                areaRelativeTo3 = area.relativeTo;
                                cx4 = areaRelativeTo3.cx;
                                cx5 = areaRelativeTo3.cx;
                                xr3 = areaRelativeTo3.xr;
                                var415 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                areaRelativeTo4 = area.relativeTo;
                                var408 = var415 + area.x * area.relativeTo.dir;
                            }
                            e1Cx3 = e1.cx;
                            e1Cx4 = e1.cx;
                            e1Xr2 = e1.xr;
                            var426 = (e1Cx4 + e1.xr) * 24.0;
                            e1Radius2 = e1.radius;
                            var428 = var426 + e1.radius;
                            areaWidPx2 = area.widPx;
                            var73 = var408 < var428 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var73 = false;
                        }
                        if (var73) {
                            if (area.relativeTo == null) {
                                var439 = area.y;
                            } else {
                                areaRelativeTo5 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo6 = area.relativeTo;
                                    cy2 = areaRelativeTo6.cy;
                                    cy3 = areaRelativeTo6.cy;
                                    yr2 = areaRelativeTo6.yr;
                                    var455 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                    areaRelativeTo7 = area.relativeTo;
                                    var439 = var455 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo8 = area.relativeTo;
                                    cy4 = areaRelativeTo8.cy;
                                    cy5 = areaRelativeTo8.cy;
                                    yr3 = areaRelativeTo8.yr;
                                    var468 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                    hei2 = areaRelativeTo8.hei;
                                    var439 = var468 - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy = e1.cy;
                            e1Cy2 = e1.cy;
                            e1Yr = e1.yr;
                            var479 = (e1Cy2 + e1.yr) * 24.0;
                            e1Hei = e1.hei;
                            var483 = var479 - e1.hei * 0.5;
                            e1Hei2 = e1.hei;
                            var487 = var483 - e1.hei * 0.5;
                            areaWidPx3 = area.widPx;
                            var75 = var439 >= var487 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var75 = false;
                        }
                        if (var75) {
                            if (area.relativeTo == null) {
                                var499 = area.y;
                            } else {
                                areaRelativeTo9 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo10 = area.relativeTo;
                                    cy6 = areaRelativeTo10.cy;
                                    cy7 = areaRelativeTo10.cy;
                                    yr4 = areaRelativeTo10.yr;
                                    var515 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                    areaRelativeTo11 = area.relativeTo;
                                    var499 = var515 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo12 = area.relativeTo;
                                    cy8 = areaRelativeTo12.cy;
                                    cy9 = areaRelativeTo12.cy;
                                    yr5 = areaRelativeTo12.yr;
                                    var528 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                    hei3 = areaRelativeTo12.hei;
                                    var499 = var528 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy3 = e1.cy;
                            e1Cy4 = e1.cy;
                            e1Yr2 = e1.yr;
                            var539 = (e1Cy4 + e1.yr) * 24.0;
                            e1Hei3 = e1.hei;
                            var543 = var539 - e1.hei * 0.5;
                            e1Hei4 = e1.hei;
                            var547 = var543 + e1.hei * 0.5;
                            areaWidPx4 = area.widPx;
                            var374 = var499 < var547 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var374 = false;
                        }
                    } else {
                        if (area.relativeTo == null) {
                            var561 = area.x;
                        } else {
                            areaRelativeTo13 = area.relativeTo;
                            cx6 = areaRelativeTo13.cx;
                            cx7 = areaRelativeTo13.cx;
                            xr4 = areaRelativeTo13.xr;
                            var568 = (cx7 + areaRelativeTo13.xr) * 24.0;
                            areaRelativeTo14 = area.relativeTo;
                            var561 = var568 + area.x * area.relativeTo.dir;
                        }
                        e1Cx5 = e1.cx;
                        e1Cx6 = e1.cx;
                        e1Xr3 = e1.xr;
                        var579 = (e1Cx6 + e1.xr) * 24.0;
                        e1Radius3 = e1.radius;
                        var581 = var579 - e1.radius;
                        areaWidPx5 = area.widPx;
                        if (var561 >= var581 - area.widPx * 0.5) {
                            if (area.relativeTo == null) {
                                var587 = area.x;
                            } else {
                                areaRelativeTo15 = area.relativeTo;
                                cx8 = areaRelativeTo15.cx;
                                cx9 = areaRelativeTo15.cx;
                                xr5 = areaRelativeTo15.xr;
                                var594 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                areaRelativeTo16 = area.relativeTo;
                                var587 = var594 + area.x * area.relativeTo.dir;
                            }
                            e1Cx7 = e1.cx;
                            e1Cx8 = e1.cx;
                            e1Xr4 = e1.xr;
                            var605 = (e1Cx8 + e1.xr) * 24.0;
                            e1Radius4 = e1.radius;
                            var607 = var605 + e1.radius;
                            areaWidPx6 = area.widPx;
                            var612 = var587 < var607 + area.widPx * 0.5;
                        } else {
                            var612 = false;
                        }
                        if (var612) {
                            if (area.relativeTo == null) {
                                var614 = area.y;
                            } else {
                                areaRelativeTo17 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo18 = area.relativeTo;
                                    cy10 = areaRelativeTo18.cy;
                                    cy11 = areaRelativeTo18.cy;
                                    yr6 = areaRelativeTo18.yr;
                                    var630 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                    areaRelativeTo19 = area.relativeTo;
                                    var614 = var630 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo20 = area.relativeTo;
                                    cy12 = areaRelativeTo20.cy;
                                    cy13 = areaRelativeTo20.cy;
                                    yr7 = areaRelativeTo20.yr;
                                    var643 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                    hei4 = areaRelativeTo20.hei;
                                    var614 = var643 - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy5 = e1.cy;
                            e1Cy6 = e1.cy;
                            e1Yr3 = e1.yr;
                            var654 = (e1Cy6 + e1.yr) * 24.0;
                            e1Hei5 = e1.hei;
                            var658 = var654 - e1.hei * 0.5;
                            e1Hei6 = e1.hei;
                            var662 = var658 - e1.hei * 0.5;
                            areaHeiPx = area.heiPx;
                            var667 = var614 >= var662 - area.heiPx * 0.5;
                        } else {
                            var667 = false;
                        }
                        if (var667) {
                            if (area.relativeTo == null) {
                                var669 = area.y;
                            } else {
                                areaRelativeTo21 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo22 = area.relativeTo;
                                    cy14 = areaRelativeTo22.cy;
                                    cy15 = areaRelativeTo22.cy;
                                    yr8 = areaRelativeTo22.yr;
                                    var685 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                    areaRelativeTo23 = area.relativeTo;
                                    var669 = var685 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo24 = area.relativeTo;
                                    cy16 = areaRelativeTo24.cy;
                                    cy17 = areaRelativeTo24.cy;
                                    yr9 = areaRelativeTo24.yr;
                                    var698 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                    hei5 = areaRelativeTo24.hei;
                                    var669 = var698 - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy7 = e1.cy;
                            e1Cy8 = e1.cy;
                            e1Yr4 = e1.yr;
                            var709 = (e1Cy8 + e1.yr) * 24.0;
                            e1Hei7 = e1.hei;
                            var713 = var709 - e1.hei * 0.5;
                            e1Hei8 = e1.hei;
                            var717 = var713 + e1.hei * 0.5;
                            areaHeiPx2 = area.heiPx;
                            var374 = var669 < var717 + area.heiPx * 0.5;
                        } else {
                            var374 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var727 = area.x;
                        } else {
                            areaRelativeTo25 = area.relativeTo;
                            cx10 = areaRelativeTo25.cx;
                            cx11 = areaRelativeTo25.cx;
                            xr6 = areaRelativeTo25.xr;
                            var732 = cx11 + areaRelativeTo25.xr;
                            areaRelativeTo26 = area.relativeTo;
                            var727 = var732 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (area.relativeTo == null) {
                            var743 = area.y;
                        } else {
                            areaRelativeTo27 = area.relativeTo;
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo28 = area.relativeTo;
                                cy18 = areaRelativeTo28.cy;
                                cy19 = areaRelativeTo28.cy;
                                yr10 = areaRelativeTo28.yr;
                                var757 = cy19 + areaRelativeTo28.yr;
                                areaRelativeTo29 = area.relativeTo;
                                var743 = var757 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo30 = area.relativeTo;
                                cy20 = areaRelativeTo30.cy;
                                cy21 = areaRelativeTo30.cy;
                                yr11 = areaRelativeTo30.yr;
                                var771 = cy21 + areaRelativeTo30.yr;
                                hei6 = areaRelativeTo30.hei;
                                var743 = var771 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        e1Cx9 = e1.cx;
                        e1Cx10 = e1.cx;
                        e1Xr5 = e1.xr;
                        var785 = (e1Cx10 + e1.xr) * 24.0;
                        e1Cy9 = e1.cy;
                        e1Cy10 = e1.cy;
                        e1Yr5 = e1.yr;
                        var791 = (e1Cy10 + e1.yr) * 24.0;
                        e1Hei9 = e1.hei;
                        var795 = var791 - e1.hei * 0.5;
                        areaWidPx7 = area.widPx;
                        var808 = area.widPx / 24.0 * 24.0 * 0.5;
                        e1Radius5 = e1.radius;
                        var810 = var808 + e1.radius;
                        areaWidPx8 = area.widPx;
                        var812 = area.widPx / 24.0;
                        e1Radius6 = e1.radius;
                        var374 = (var727 - var785) * (var727 - var785) + (var743 - var795) * (var743 - var795) <= var810 * (var812 * 24.0 * 0.5 + e1.radius);
                    } else {
                        if (area.relativeTo == null) {
                            var823 = area.x;
                        } else {
                            areaRelativeTo31 = area.relativeTo;
                            cx12 = areaRelativeTo31.cx;
                            cx13 = areaRelativeTo31.cx;
                            xr7 = areaRelativeTo31.xr;
                            var828 = cx13 + areaRelativeTo31.xr;
                            areaRelativeTo32 = area.relativeTo;
                            var823 = var828 * 24.0 + area.x * area.relativeTo.dir;
                        }
                        e1Cx11 = e1.cx;
                        e1Cx12 = e1.cx;
                        e1Xr6 = e1.xr;
                        var842 = (e1Cx12 + e1.xr) * 24.0;
                        areaWidPx9 = area.widPx;
                        var846 = var823 - area.widPx * 0.5;
                        e1Radius7 = e1.radius;
                        if (var842 >= var846 - e1.radius * 0.75) {
                            if (area.relativeTo == null) {
                                var853 = area.x;
                            } else {
                                areaRelativeTo33 = area.relativeTo;
                                cx14 = areaRelativeTo33.cx;
                                cx15 = areaRelativeTo33.cx;
                                xr8 = areaRelativeTo33.xr;
                                var858 = cx15 + areaRelativeTo33.xr;
                                areaRelativeTo34 = area.relativeTo;
                                var853 = var858 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            e1Cx13 = e1.cx;
                            e1Cx14 = e1.cx;
                            e1Xr7 = e1.xr;
                            var870 = e1Cx14 + e1.xr;
                            areaWidPx10 = area.widPx;
                            var876 = var853 + area.widPx * 0.5;
                            e1Radius8 = e1.radius;
                            var881 = var870 * 24.0 < var876 + e1.radius * 0.75;
                        } else {
                            var881 = false;
                        }
                        if (var881) {
                            if (area.relativeTo == null) {
                                var884 = area.y;
                            } else {
                                areaRelativeTo35 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo36 = area.relativeTo;
                                    cy22 = areaRelativeTo36.cy;
                                    cy23 = areaRelativeTo36.cy;
                                    yr12 = areaRelativeTo36.yr;
                                    var898 = cy23 + areaRelativeTo36.yr;
                                    areaRelativeTo37 = area.relativeTo;
                                    var884 = var898 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo38 = area.relativeTo;
                                    cy24 = areaRelativeTo38.cy;
                                    cy25 = areaRelativeTo38.cy;
                                    yr13 = areaRelativeTo38.yr;
                                    var912 = cy25 + areaRelativeTo38.yr;
                                    hei7 = areaRelativeTo38.hei;
                                    var884 = var912 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy11 = e1.cy;
                            e1Cy12 = e1.cy;
                            e1Yr6 = e1.yr;
                            var926 = (e1Cy12 + e1.yr) * 24.0;
                            e1Hei10 = e1.hei;
                            var930 = var926 - e1.hei * 0.5;
                            areaHeiPx3 = area.heiPx;
                            var934 = var884 - area.heiPx * 0.5;
                            e1Radius9 = e1.radius;
                            var939 = var930 >= var934 - e1.radius * 0.75;
                        } else {
                            var939 = false;
                        }
                        if (var939) {
                            if (area.relativeTo == null) {
                                var942 = area.y;
                            } else {
                                areaRelativeTo39 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo40 = area.relativeTo;
                                    cy26 = areaRelativeTo40.cy;
                                    cy27 = areaRelativeTo40.cy;
                                    yr14 = areaRelativeTo40.yr;
                                    var956 = cy27 + areaRelativeTo40.yr;
                                    areaRelativeTo41 = area.relativeTo;
                                    var942 = var956 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo42 = area.relativeTo;
                                    cy28 = areaRelativeTo42.cy;
                                    cy29 = areaRelativeTo42.cy;
                                    yr15 = areaRelativeTo42.yr;
                                    var970 = cy29 + areaRelativeTo42.yr;
                                    hei8 = areaRelativeTo42.hei;
                                    var942 = var970 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            e1Cy13 = e1.cy;
                            e1Cy14 = e1.cy;
                            e1Yr7 = e1.yr;
                            var984 = (e1Cy14 + e1.yr) * 24.0;
                            e1Hei11 = e1.hei;
                            var988 = var984 - e1.hei * 0.5;
                            areaHeiPx4 = area.heiPx;
                            var992 = var942 + area.heiPx * 0.5;
                            e1Radius10 = e1.radius;
                            var374 = var988 < var992 + e1.radius * 0.75;
                        } else {
                            var374 = false;
                        }
                    }
                }
            } else {
                var374 = false;
            }
            if (var374) {
                var impaleInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.impaleInf;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.impaleInf.power, null);
                atk.addTag(14);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        var oldSkill: OldSkill = super.getOldSkill("impale");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "impale";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null, false, 0.0, null);
    }

    public function initImpale(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.impaleInf);
        var x: Array<Float> = [0.0];
        var area: tool.Area = new tool.Area(this.battleZone.width * 24, cast 144);
        area.setAbsolutePos((this.bossRoom.x + this.battleZone.cx) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - 72.0);
        atk.areas.push(area);
        atk.dynOnChargeStart = () -> {
        var var98: Array<Float>;
        var var106: Int;
        var var1: Array<Float> = x;
        var heroCx: Int = this._level.game.hero.cx;
        var1[0] = heroCx;
        var heroDx: Float = this._level.game.hero.dx;
        var propsX: Float = cast(this.impaleInf.props.x, Float);
        var var37: Array<Float> = x;
        var37[0] = var37[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX);
        var var49: Float = x[0];
        if (var49 >= this.battleZone.cx + this.battleZone.width + this.bossRoom.x) {
            var var63: Array<Float> = x;
            var var75: Int = this.battleZone.cx + this.battleZone.width + this.bossRoom.x;
            var63[0] = var75 - 1;
        } else {
            var var86: Float = x[0];
            if (this.bossRoom.x + this.battleZone.cx >= var86) {
                var98 = x;
                var106 = this.bossRoom.x + this.battleZone.cx;
                var98[0] = var106 + 1;
            }
        }
        var var114: Array<Float> = x;
        var114[0] = (x[0] + 0.5) * 24.0;
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (__anon_29735).bind(__ClosureCtx_15012.Ctx(x, this), _);
        atk.dynOnAnnounce = (__anon_29737).bind(__ClosureCtx_15012.Ctx(x, this));
        atk.dynOnChargeComplete = (__anon_29739).bind(__ClosureCtx_15012.Ctx(x, this));
        atk.dynOnInterrupt = function(_arg: Float) {
        this.leftArm.anim.set_visible(false);
        this.rightArm.anim.set_visible(false);
        for (arm in this.furyArms) {
            arm.anim.set_visible(false);
        }
    };
    }

    public function initFury(duration: Float, delays: Array<Float>): tool.skill.OldMobSkill {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.impaleInf);
        var area: tool.Area = new tool.Area((this.battleground.length + 2) * 24, cast 240);
        area.setAbsolutePos((this.leftSide - 1) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - 120.0);
        atk.areas.push(area);
        atk.canUse = function(): Bool {
        if (!this.furryDone) {
            return !this.cd.fastCheck.exists(1065353216);
        }
        return false;
    };
        atk.dynOnChargeStart = (__anon_29743).bind(__ClosureCtx_15015.Ctx(delays, atk, this));
        atk.dynOnCharging = (this_) -> {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1822425088)) {
            var11 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1822425088);
            if (get2 == null || var31 >= get2.frames || !false) {
                if (var31 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var31;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1822425088, var31);
                        cd2.fastCheck.set(1822425088, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var furyArmsLength: Int = this.furyArms.length;
            for (i in 0...furyArmsLength) {
                this.delayer.addS("furyFx", () -> this._level.fx.waterHeavyHit(this.furyArms[i].rx, this.lastWaterY), delays[i]);
            }
        }
        return;
    };
        atk.dynOnAnnounce = () -> {
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            this.delayer.addS("furyFx", () -> this._level.fx.attackAnnounceFree(this.furyArms[i].rx, this.lastWaterY, null), delays[i]);
        }
        return;
    };
        atk.dynOnChargeComplete = (__anon_29749).bind(__ClosureCtx_15019.Ctx(duration, delays, this));
        atk.dynOnInterrupt = (_arg) -> this.delayer.cancelById("furyFx");
        return atk;
    }

    public function initPyramidFury(): Void {
        var duration: Float = 4.0;
        var count: Int = Math.floor(this.battleground.length / 2.0);
        var delays: Array<Float> = ([] : Array<Float>);
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            delays.push(Math.abs(i - count) * duration / (count + 1));
        }
        this.furiesAtk.push(this.initFury(duration, delays));
    }

    public function initReversePyramidFury(): Void {
        var duration: Float = 4.0;
        var count: Int = Math.floor(this.battleground.length / 2.0);
        var delays: Array<Float> = ([] : Array<Float>);
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            delays.push((count - Math.abs(i - count)) * duration / (count + 1));
        }
        this.furiesAtk.push(this.initFury(duration, delays));
    }

    public function initLeftWaveFury(): Void {
        var var17: (Void -> Void);
        var duration: Float = 4.0;
        var delays: Array<Float> = ([] : Array<Float>);
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            delays.push(i * duration / (this.battleground.length / 2.0 + 1.0));
        }
        var atk: tool.skill.OldMobSkill = this.initFury(duration, delays);
        var var16: (Void -> Int) = function(): Int {
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        return 1;
    };
        var17 = var16;
        atk.dynOnChargeStart = var17;
        this.furiesAtk.push(atk);
    }

    public function initRightWaveFury(): Void {
        var var18: (Void -> Void);
        var duration: Float = 4.0;
        var delays: Array<Float> = ([] : Array<Float>);
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            delays.push((this.battleground.length - 1 - i) * duration / (this.battleground.length / 2.0 + 1.0));
        }
        var atk: tool.skill.OldMobSkill = this.initFury(duration, delays);
        var var17: (Void -> Int) = function(): Int {
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
        return -1;
    };
        var18 = var17;
        atk.dynOnChargeStart = var18;
        this.furiesAtk.push(atk);
    }

    public function initRandomFury(): Void {
        var duration: Float = 5.0;
        var var3: Array<Float> = ([] : Array<Float>);
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            var3.push(i * duration / (this.battleground.length / 2.0 + 1.0));
        }
        var temp: Array<Float> = var3;
        var delays: Array<Float> = ([] : Array<Float>);
        while (temp.length > 0) {
            delays.push(cast(this.rseed.arraySplice((cast temp : Array<Dynamic>)), Float));
        }
        this.initFury(duration, delays);
    }

    public function initSlash(id: Int, followUp: Int = -1): Void {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.slashInf[id];
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = cast(inf.props.height, Float) * 24.0;
        var var33: Int = this.battleZone.width * 24;
        var var37: Float = cast(inf.props.height, Float) * 24.0;
        var area: tool.Area = new tool.Area(var33, var37);
        area.setAbsolutePos((this.bossRoom.x + this.battleZone.cx) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float) * 0.5 * 24.0);
        atk.areas.push(area);
        var left: Bool = true;
        atk.dynOnChargeStart = () -> {
        var var7: en.mob.boss.mamaTick.TickArm;
        var var21: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var97: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var107: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var138: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var222: Int;
        var dyn2: Dynamic;
        var var226: spine.AnimationState.TrackEntry;
        var var230: Int;
        var var238: Int;
        var var247: Int;
        var var255: Int;
        var var265: Int;
        var var276: Int;
        var var283: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var289: Int;
        this.lookAt(this.aTarget);
        if ((this.slashHit : Int) % 2 == 0) {
            var7 = this.leftArm;
        } else {
            var7 = this.rightArm;
        }
        var animState: spine.AnimationState = var7.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idleLoadAtk2");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idleLoadAtk2");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var19: Bool = true;
        if (animState.tracks.length > 0) {
            var21 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var21 = null;
        }
        if (var21 != null) {
            if (var21.nextTrackLast == -1.0) {
                animState.tracks[0] = var21.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var21);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var21);
                queue3.AnimationState_this.animationsChanged = true;
                var97 = var21.next;
                while (var97 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var97);
                    var97 = var97.next;
                }
                var21.next = null;
                var21 = var21.mixingFrom;
                var19 = false;
            } else {
                var107 = var21.next;
                while (var107 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var107);
                    var107 = var107.next;
                }
                var21.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var21 == null) {
            var138 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var21.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var40: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var152 in 0...length3) {
                    var41 = get2[var152];
                    if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var40 = cast(var41.value, Float);
                        break;
                    }
                }
            }
            var138 = var40;
        }
        obtain2.mixDuration = var138;
        if (animState.tracks.length > 0) {
            var43 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var43 = null;
        }
        animState.tracks[0] = obtain2;
        if (var43 != null) {
            if (var19) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var43);
            }
            obtain2.mixingFrom = var43;
            obtain2.mixTime = 0.0;
            if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var43.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var219: Int = 0;
            while (var219 < objects3.length) {
                dyn = objects3[var219];
                var222 = cast(dyn, Int);
                dyn2 = objects3[var219 + 1];
                var226 = dyn2;
                if (true) {
                    switch (var222) {
                        case 0:
                            if (var226.listener != null) {
                                var226.listener.start(var226);
                            }
                            var230 = 0;
                            while (var230 < listeners2.length) {
                                listeners2[var230].start(var226);
                                var230++;
                            }
                        case 1:
                            if (var226.listener != null) {
                                var226.listener.interrupt(var226);
                            }
                            var238 = 0;
                            while (var238 < listeners2.length) {
                                listeners2[var238].interrupt(var226);
                                var238++;
                            }
                        case 2:
                            if (var226.listener != null) {
                                var226.listener.end(var226);
                            }
                            var247 = 0;
                            while (var247 < listeners2.length) {
                                listeners2[var247].end(var226);
                                var247++;
                            }
                            if (var226.listener != null) {
                                var226.listener.dispose(var226);
                            }
                            var255 = 0;
                            while (var255 < listeners2.length) {
                                listeners2[var255].dispose(var226);
                                var255++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var226);
                        case 3:
                            if (var226.listener != null) {
                                var226.listener.dispose(var226);
                            }
                            var265 = 0;
                            while (var265 < listeners2.length) {
                                listeners2[var265].dispose(var226);
                                var265++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var226);
                        case 4:
                            if (var226.listener != null) {
                                var226.listener.complete(var226);
                            }
                            var276 = 0;
                            while (var276 < listeners2.length) {
                                listeners2[var276].complete(var226);
                                var276++;
                            }
                        case 5:
                            var283 = var219;
                            var219++;
                            dyn3 = objects3[var283 + 2];
                            var52 = dyn3;
                            if (var226.listener != null) {
                                var226.listener.event(var226, var52);
                            }
                            var289 = 0;
                            while (var289 < listeners2.length) {
                                listeners2[var289].event(var226, var52);
                                var289++;
                            }
                    }
                }
                var219 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (t) -> this._level.fx.timeKeeperDash((this.cx + this.xr) * 24.0, this.lastWaterY - 12.0, this.battleground.length * 24, this.dir, t, 10178815);
        atk.dynOnAttackAnim = () -> {
        var arm: en.mob.boss.mamaTick.TickArm;
        var var25: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var107: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var117: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var148: Float;
        var length3: Int;
        var var45: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var47: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var232: Int;
        var dyn2: Dynamic;
        var var236: spine.AnimationState.TrackEntry;
        var var240: Int;
        var var248: Int;
        var var257: Int;
        var var265: Int;
        var var275: Int;
        var var286: Int;
        var var293: Int;
        var dyn3: Dynamic;
        var var56: spine.Event;
        var var299: Int;
        var var316: Int;
        atk.playReleaseSfx(null, null, false, 0.0, null);
        if ((this.slashHit : Int) % 2 == 0) {
            arm = this.leftArm;
        } else {
            arm = this.rightArm;
        }
        var animState: spine.AnimationState = arm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atk2");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atk2");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var23: Bool = true;
        if (animState.tracks.length > 0) {
            var25 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var25 = null;
        }
        if (var25 != null) {
            if (var25.nextTrackLast == -1.0) {
                animState.tracks[0] = var25.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var25);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var25);
                queue3.AnimationState_this.animationsChanged = true;
                var107 = var25.next;
                while (var107 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var107);
                    var107 = var107.next;
                }
                var25.next = null;
                var25 = var25.mixingFrom;
                var23 = false;
            } else {
                var117 = var25.next;
                while (var117 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var117);
                    var117 = var117.next;
                }
                var25.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var25 == null) {
            var148 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var25.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var44: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var162 in 0...length3) {
                    var45 = get2[var162];
                    if ((var45.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var44 = cast(var45.value, Float);
                        break;
                    }
                }
            }
            var148 = var44;
        }
        obtain2.mixDuration = var148;
        if (animState.tracks.length > 0) {
            var47 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var47 = null;
        }
        animState.tracks[0] = obtain2;
        if (var47 != null) {
            if (var23) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var47);
            }
            obtain2.mixingFrom = var47;
            obtain2.mixTime = 0.0;
            if (var47.mixingFrom != null && var47.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var47.mixTime / var47.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var47.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var229: Int = 0;
            while (var229 < objects3.length) {
                dyn = objects3[var229];
                var232 = cast(dyn, Int);
                dyn2 = objects3[var229 + 1];
                var236 = dyn2;
                if (true) {
                    switch (var232) {
                        case 0:
                            if (var236.listener != null) {
                                var236.listener.start(var236);
                            }
                            var240 = 0;
                            while (var240 < listeners2.length) {
                                listeners2[var240].start(var236);
                                var240++;
                            }
                        case 1:
                            if (var236.listener != null) {
                                var236.listener.interrupt(var236);
                            }
                            var248 = 0;
                            while (var248 < listeners2.length) {
                                listeners2[var248].interrupt(var236);
                                var248++;
                            }
                        case 2:
                            if (var236.listener != null) {
                                var236.listener.end(var236);
                            }
                            var257 = 0;
                            while (var257 < listeners2.length) {
                                listeners2[var257].end(var236);
                                var257++;
                            }
                            if (var236.listener != null) {
                                var236.listener.dispose(var236);
                            }
                            var265 = 0;
                            while (var265 < listeners2.length) {
                                listeners2[var265].dispose(var236);
                                var265++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var236);
                        case 3:
                            if (var236.listener != null) {
                                var236.listener.dispose(var236);
                            }
                            var275 = 0;
                            while (var275 < listeners2.length) {
                                listeners2[var275].dispose(var236);
                                var275++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var236);
                        case 4:
                            if (var236.listener != null) {
                                var236.listener.complete(var236);
                            }
                            var286 = 0;
                            while (var286 < listeners2.length) {
                                listeners2[var286].complete(var236);
                                var286++;
                            }
                        case 5:
                            var293 = var229;
                            var229++;
                            dyn3 = objects3[var293 + 2];
                            var56 = dyn3;
                            if (var236.listener != null) {
                                var236.listener.event(var236, var56);
                            }
                            var299 = 0;
                            while (var299 < listeners2.length) {
                                listeners2[var299].event(var236, var56);
                                var299++;
                            }
                    }
                }
                var229 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        arm.stopAnnounce();
        var dir3: Int = this.dir;
        if (dir3 > 0) {
            var316 = this.cx - 3;
        } else {
            var316 = this.cx + 3;
        }
        var px: Int = var316 * 24;
        var py: Float = this.lastWaterY - 20.0;
        var fx2: Fx = this._level.fx;
        var lDisp2: LevelDisp = this._level.lDisp;
        var mTickVfxTop2: HSpriteBatch = Std.downcast(lDisp2, SwampHeart).mTickVfxTop;
        var var330: en.mob.boss.MamaTick = this;
        var p: HParticle = fx2.playMamaAnim(mTickVfxTop2, "fxMamaTickAtk2", px, py, var330.dir, null, null);
        if (p != null) {
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            p.scaleX = this.dir * 0.7;
            p.scaleY = 0.7;
        }
        this._level.viewport.shakeS(0.5, 0.0, 0.5);
        var var363: Int = Std.int(area.widPx / 24.0);
        for (i in 0...var363) {
            this.delayer.addS(null, () -> {
        var var8: Float;
        var relativeTo2: Entity;
        var var32: Float;
        var var36: Float;
        var relativeTo3: Entity;
        var dir2: Int = this.dir;
        if (dir2 > 0) {
            if (area.relativeTo == null) {
                var8 = area.x;
            } else {
                relativeTo2 = area.relativeTo;
                var8 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
            }
            var32 = var8 - area.widPx * 0.5;
        } else {
            if (area.relativeTo == null) {
                var36 = area.x;
            } else {
                relativeTo3 = area.relativeTo;
                var36 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
            }
            var32 = var36 + area.widPx * 0.5;
        }
        this._level.fx.waterHeavyHit(var32 + this.dir * (i + 0.5) * 24.0, this.lastWaterY);
        return;
        }, i * 0.01);
        }
        return;
    };
        atk.dynOnChargeComplete = () -> {
        if (followUp > 0) {
            var id2: String = this.slashInf[followUp].id;
            var oldSkill: OldSkill = this.getOldSkill(id2);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + id2;
            }
            var var14: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(var14, false, null);
            var var24: en.mob.boss.MamaTick = this;
            var24.slashHit++;
        } else {
            this.slashHit = 0;
        }
        return;
    };
        atk.dynOnAnnounce = function() {
        var var2: en.mob.boss.mamaTick.TickArm;
        if ((this.slashHit : Int) % 2 == 0) {
            var2 = this.leftArm;
        } else {
            var2 = this.rightArm;
        }
        var2.announce();
    };
        atk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        atk.dynOnInterrupt = (_arg) -> this.onInterrupt();
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 50.0;
    }

    public function spit(cx: Int, cy: Int): Void {
        var var35: (Void -> Void);
        var g: en.gr.EnemyPoisonGrenade = new en.gr.EnemyPoisonGrenade(this, null);
        g.init();
        g.triggerOnGround = true;
        g.triggerOnTouchOpponent = true;
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var84: Float;
        var var92: Float;
        var var104: Float;
        var var110: Float;
        var var118: Float;
        var var28: Bool;
        var var132: Int;
        var var138: Float;
        var var159: Float;
        var var47: String;
        var var42: Array<Float>;
        var var176: Float;
        var var185: Float;
        var var190: Float;
        var var203: Float;
        var var216: Float;
        var var234: Float;
        var var250: Float;
        var var258: Float;
        var var293: Float;
        var var295: Float;
        var var307: Float;
        var var323: Float;
        var var330: Float;
        var var332: Bool;
        var r: Float = this.spitInf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 65280, 3329342);
        g._level.viewport.shakeS(0.5, 0.5, 0.5);
        if (this._team == null) {
            e = null;
        } else {
            var var78: tool.Team = this._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var84 = 99999.0;
                } else {
                    var92 = (g.cx + g.xr) * 24.0;
                    var104 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var110 = (e1.cx + e1.xr) * 24.0;
                    var118 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var84 = (var92 - var110) * (var92 - var110) + (var104 - var118) * (var104 - var118);
                }
                var28 = var84 <= r * r;
            } else {
                var28 = false;
            }
            if (var28) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.spitInf.power, null);
                a.carrier = g;
                a.addTag(9);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    if (e1 == null) {
                        var132 = g.dir;
                    } else {
                        var138 = g.cx + g.xr;
                        var132 = ((e1.cx + e1.xr) * 24.0 < var138 * 24.0 ? -1 : 1);
                    }
                    e1.bump(var132 * 0.3, -0.2, null);
                }
            }
        }
        var spitInfRadius: Float = this.spitInf.radius;
        var spitInfPower: Dynamic = this.spitInf.power;
        if (spitInfPower == null) {
            var159 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(spitInfPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var159 = cast(spitInfPower, Float);
                case TBool:
                    var159 = (cast(spitInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var39):
                    if (var39 != hl.types.ArrayBase) {
                        if (var39 != String) {
                            var159 = 0.0;
                        } else {
                            if (spitInfPower == null) {
                                var47 = null;
                            } else {
                                var47 = Std.string(spitInfPower);
                            }
                            var159 = cast(Std.parseInt("0x" + var47.substr(1, 999)), Int);
                        }
                    } else {
                        var42 = spitInfPower;
                        if (var42.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var176 = var42[0];
                                if (null == null) {
                                    var185 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var190 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var190;
                                    var185 = 0.9 + ((Std.int(var190) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var203 = var176 * var185;
                                if (Type.typeof(var42[0]) == Type.ValueType.TInt) {
                                    var216 = Std.int((var203 > 0.0 ? var203 + 0.5 : (var203 < 0.0 ? var203 - 0.5 : 0.0)));
                                } else {
                                    var216 = var203;
                                }
                                var159 = var216;
                            } else {
                                var159 = var42[0];
                            }
                        } else {
                            if (false) {
                                var159 = (var42[0] + var42[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var234 = var42[0];
                                    var159 = var234 + Math.random() * (var42[1] - var234);
                                } else {
                                    var250 = var42[0];
                                    var258 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var258;
                                    var159 = var250 + ((Std.int(var258) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var250);
                                }
                            }
                        }
                    }
                default:
                    var159 = 0.0;
            }
        }
        if (!(0.0 >= var159) && g._level != null) {
            for (var21 in g._level.listCurrentQuadElements) {
                if (var21 == null) {
                    var293 = 99999.0;
                } else {
                    if (var21 == null) {
                        var295 = 99999.0;
                    } else {
                        var307 = g.cx + g.xr - (var21.cx + var21.xr);
                        var323 = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var295 = var307 * var307 + var323 * var323;
                    }
                    var293 = Math.sqrt(var295);
                }
                if (var293 < spitInfRadius) {
                    var330 = var159 * g.getIntensityFromDist(var21, spitInfRadius);
                    if (var330 <= 0.0) {
                        continue;
                    }
                    var332 = true;
                    if (g.parent != null) {
                        var332 = Std.is(g.parent, en.Hero);
                    }
                    if (var332) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var330, null, var21);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var330, null, var21);
                    }
                }
            }
        }
        return;
    };
        g.throwUsingFakePhysics(cx, cy);
        var mouthSpr2: HSprite = this.mouthSpr;
        mouthSpr2.posChanged = true;
        mouthSpr2.x -= 10.0;
        var mouthSpr3: HSprite = this.mouthSpr;
        mouthSpr3.posChanged = true;
        mouthSpr3.y += 10.0;
        var delayer2: Delayer = this.delayer;
        var var14: (Void -> Float) = function(): Float {
        var arg0MouthSpr: HSprite = this.mouthSpr;
        arg0MouthSpr.posChanged = true;
        arg0MouthSpr.x += 10.0;
        var arg0MouthSpr2: HSprite = this.mouthSpr;
        arg0MouthSpr2.posChanged = true;
        var var10: Float = arg0MouthSpr2.y - 10.0;
        arg0MouthSpr2.y = var10;
        return var10;
    };
        var35 = var14;
        delayer2.addS(null, var35, cast(this.spitInf.props.delay, Float) - 0.1);
        var oldSkill: OldSkill = super.getOldSkill("spit");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spit";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null, false, 0.0, null);
    }

    public function initSpit(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.spitInf);
        var wid: Float = (this.battleground.length + 1) * 0.5;
        atk.addFrontRect(wid, 20.0, wid, null, null);
        atk.dynOnChargeStart = (__anon_29765).bind(__ClosureCtx_15003.Ctx(atk, this));
        atk.dynOnExecute = (__anon_29768).bind(__ClosureCtx_15040.Ctx(wid, this), _);
    }

    public function initDiagonalSlash(): Void {
        var var10: Null<Float>;
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.diagoSlashInf);
        var diagoSlashInfRadius: Float = this.diagoSlashInf.radius;
        var propsRange: Null<Int> = this.diagoSlashInf.props.range;
        if (propsRange != null) {
            var10 = (cast(propsRange, Int) : Float);
        } else {
            var10 = null;
        }
        atk.addFrontRect(diagoSlashInfRadius, 20.0, var10, null, null);
        var originalX: Array<Float> = ([] : Array<Float>);
        var originalY: Array<Float> = ([] : Array<Float>);
        var move: Array<Dynamic> = [];
        atk.dynOnChargeStart = () -> {
        var var30: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var123: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var133: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var164: Float;
        var length3: Int;
        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var48: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var250: Int;
        var dyn2: Dynamic;
        var var254: spine.AnimationState.TrackEntry;
        var var258: Int;
        var var266: Int;
        var var275: Int;
        var var283: Int;
        var var293: Int;
        var var304: Int;
        var var311: Int;
        var dyn3: Dynamic;
        var var56: spine.Event;
        var var317: Int;
        this.lookAt(this.aTarget);
        var var5: Array<Float> = originalX;
        var5[0] = this.leftArm.rx;
        var var66: Array<Float> = originalY;
        var66[0] = this.leftArm.ry;
        var var11: Array<Dynamic> = move;
        var11[0] = true;
        var leftArm2: en.mob.boss.mamaTick.TickArm = this.leftArm;
        leftArm2.ry += cast(this.diagoSlashInf.props.height, Float) * 24.0;
        var animState: spine.AnimationState = this.leftArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idleLoadAtk3");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idleLoadAtk3");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var89: Bool = true;
        if (animState.tracks.length > 0) {
            var30 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var30 = null;
        }
        if (var30 != null) {
            if (var30.nextTrackLast == -1.0) {
                animState.tracks[0] = var30.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var30);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var30);
                queue3.AnimationState_this.animationsChanged = true;
                var123 = var30.next;
                while (var123 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var123);
                    var123 = var123.next;
                }
                var30.next = null;
                var30 = var30.mixingFrom;
                var89 = false;
            } else {
                var133 = var30.next;
                while (var133 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var133);
                    var133 = var133.next;
                }
                var30.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var30 == null) {
            var164 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var30.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var176: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var179 in 0...length3) {
                    var46 = get2[var179];
                    if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var176 = cast(var46.value, Float);
                        break;
                    }
                }
            }
            var164 = var176;
        }
        obtain2.mixDuration = var164;
        if (animState.tracks.length > 0) {
            var48 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var48 = null;
        }
        animState.tracks[0] = obtain2;
        if (var48 != null) {
            if (var89) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var48);
            }
            obtain2.mixingFrom = var48;
            obtain2.mixTime = 0.0;
            if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var48.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var247: Int = 0;
            while (var247 < objects3.length) {
                dyn = objects3[var247];
                var250 = cast(dyn, Int);
                dyn2 = objects3[var247 + 1];
                var254 = dyn2;
                if (true) {
                    switch (var250) {
                        case 0:
                            if (var254.listener != null) {
                                var254.listener.start(var254);
                            }
                            var258 = 0;
                            while (var258 < listeners2.length) {
                                listeners2[var258].start(var254);
                                var258++;
                            }
                        case 1:
                            if (var254.listener != null) {
                                var254.listener.interrupt(var254);
                            }
                            var266 = 0;
                            while (var266 < listeners2.length) {
                                listeners2[var266].interrupt(var254);
                                var266++;
                            }
                        case 2:
                            if (var254.listener != null) {
                                var254.listener.end(var254);
                            }
                            var275 = 0;
                            while (var275 < listeners2.length) {
                                listeners2[var275].end(var254);
                                var275++;
                            }
                            if (var254.listener != null) {
                                var254.listener.dispose(var254);
                            }
                            var283 = 0;
                            while (var283 < listeners2.length) {
                                listeners2[var283].dispose(var254);
                                var283++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var254);
                        case 3:
                            if (var254.listener != null) {
                                var254.listener.dispose(var254);
                            }
                            var293 = 0;
                            while (var293 < listeners2.length) {
                                listeners2[var293].dispose(var254);
                                var293++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var254);
                        case 4:
                            if (var254.listener != null) {
                                var254.listener.complete(var254);
                            }
                            var304 = 0;
                            while (var304 < listeners2.length) {
                                listeners2[var304].complete(var254);
                                var304++;
                            }
                        case 5:
                            var311 = var247;
                            var247++;
                            dyn3 = objects3[var311 + 2];
                            var56 = dyn3;
                            if (var254.listener != null) {
                                var254.listener.event(var254, var56);
                            }
                            var317 = 0;
                            while (var317 < listeners2.length) {
                                listeners2[var317].event(var254, var56);
                                var317++;
                            }
                    }
                }
                var247 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var propsRange: Bool = move[0];
        if (propsRange) {
            var aTarget2: Entity = this.aTarget;
            var x: Float = (aTarget2.cx + aTarget2.xr) * 24.0 - this.dir * cast(this.diagoSlashInf.props.distance, Float) * 24.0;
            x = Math.max((this.leftSide - 4) * 24, x);
            this.leftArm.rx = Math.min((this.rightSide + 4) * 24, x);
        }
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var var25: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var100: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var110: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var141: Float;
        var length3: Int;
        var var45: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var47: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var225: Int;
        var dyn2: Dynamic;
        var var229: spine.AnimationState.TrackEntry;
        var var233: Int;
        var var241: Int;
        var var250: Int;
        var var258: Int;
        var var268: Int;
        var var279: Int;
        var var286: Int;
        var dyn3: Dynamic;
        var var56: spine.Event;
        var var292: Int;
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var animState: spine.AnimationState = this.leftArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atk3");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atk3");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var21: Bool = true;
        if (animState.tracks.length > 0) {
            var25 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var25 = null;
        }
        if (var25 != null) {
            if (var25.nextTrackLast == -1.0) {
                animState.tracks[0] = var25.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var25);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var25);
                queue3.AnimationState_this.animationsChanged = true;
                var100 = var25.next;
                while (var100 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var100);
                    var100 = var100.next;
                }
                var25.next = null;
                var25 = var25.mixingFrom;
                var21 = false;
            } else {
                var110 = var25.next;
                while (var110 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var110);
                    var110 = var110.next;
                }
                var25.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var25 == null) {
            var141 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var25.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var44: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var155 in 0...length3) {
                    var45 = get2[var155];
                    if ((var45.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var44 = cast(var45.value, Float);
                        break;
                    }
                }
            }
            var141 = var44;
        }
        obtain2.mixDuration = var141;
        if (animState.tracks.length > 0) {
            var47 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var47 = null;
        }
        animState.tracks[0] = obtain2;
        if (var47 != null) {
            if (var21) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var47);
            }
            obtain2.mixingFrom = var47;
            obtain2.mixTime = 0.0;
            if (var47.mixingFrom != null && var47.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var47.mixTime / var47.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var47.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var222: Int = 0;
            while (var222 < objects3.length) {
                dyn = objects3[var222];
                var225 = cast(dyn, Int);
                dyn2 = objects3[var222 + 1];
                var229 = dyn2;
                if (true) {
                    switch (var225) {
                        case 0:
                            if (var229.listener != null) {
                                var229.listener.start(var229);
                            }
                            var233 = 0;
                            while (var233 < listeners2.length) {
                                listeners2[var233].start(var229);
                                var233++;
                            }
                        case 1:
                            if (var229.listener != null) {
                                var229.listener.interrupt(var229);
                            }
                            var241 = 0;
                            while (var241 < listeners2.length) {
                                listeners2[var241].interrupt(var229);
                                var241++;
                            }
                        case 2:
                            if (var229.listener != null) {
                                var229.listener.end(var229);
                            }
                            var250 = 0;
                            while (var250 < listeners2.length) {
                                listeners2[var250].end(var229);
                                var250++;
                            }
                            if (var229.listener != null) {
                                var229.listener.dispose(var229);
                            }
                            var258 = 0;
                            while (var258 < listeners2.length) {
                                listeners2[var258].dispose(var229);
                                var258++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var229);
                        case 3:
                            if (var229.listener != null) {
                                var229.listener.dispose(var229);
                            }
                            var268 = 0;
                            while (var268 < listeners2.length) {
                                listeners2[var268].dispose(var229);
                                var268++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var229);
                        case 4:
                            if (var229.listener != null) {
                                var229.listener.complete(var229);
                            }
                            var279 = 0;
                            while (var279 < listeners2.length) {
                                listeners2[var279].complete(var229);
                                var279++;
                            }
                        case 5:
                            var286 = var222;
                            var222++;
                            dyn3 = objects3[var286 + 2];
                            var56 = dyn3;
                            if (var229.listener != null) {
                                var229.listener.event(var229, var56);
                            }
                            var292 = 0;
                            while (var292 < listeners2.length) {
                                listeners2[var292].event(var229, var56);
                                var292++;
                            }
                    }
                }
                var222 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        var px: Float = this.leftArm.rx + this.dir * (cast(this.diagoSlashInf.props.x, Float) + 5.5) * 24.0;
        var py: Float = this.lastWaterY - (cast(this.diagoSlashInf.props.y, Float) - 2.0) * 24.0;
        var fx2: Fx = this._level.fx;
        var lDisp2: LevelDisp = this._level.lDisp;
        fx2.playMamaAnim(Std.downcast(lDisp2, SwampHeart).mTickVfxNormal, "fxMamaTickAtk3", px, py, this.dir, 0.7, 1.0);
        var tx: Float = this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.distance, Float) * 24.0;
        var ty: Float = this.lastWaterY;
        this._level.fx.waterHeavyHit(tx, ty);
        this._level.fx.landDirt(tx, ty);
        this._level.viewport.shakeS(1.0, 1.0, 1.0);
        this.leftArm.stopAnnounce();
        return;
    };
        atk.dynOnAnnounce = () -> {
        this._level.fx.attackAnnounceFree(this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.x, Float) * 24.0, this.lastWaterY - cast(this.diagoSlashInf.props.y, Float) * 24.0, null);
        var var15: Array<Dynamic> = move;
        var15[0] = false;
        this.leftArm.announce();
        return;
    };
        atk.dynOnExecute = function(_arg: Float) {
        var e: tool.Team.TeamIterator;
        var var83: Float;
        var d: Float;
        var fx: Float = this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.x, Float) * 24.0;
        var fy: Float = this.lastWaterY - cast(this.diagoSlashInf.props.y, Float) * 24.0;
        var tx: Float = this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.distance, Float) * 24.0;
        var ty: Float = this.lastWaterY;
        if (this._team == null) {
            e = null;
        } else {
            var var52: tool.Team = this._team;
            e = var52.opponentsIterator.reset(var52);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var61: Float = (e1.cx + e1.xr) * 24.0 - 24.0;
            var var69: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var71: Float = fx - 24.0;
            var var76: Float = (fx - 24.0 - tx) * (fx - 24.0 - tx) + (fy - ty) * (fy - ty);
            if (var76 == 0.0) {
                var83 = (var61 - var71) * (var61 - var71) + (var69 - fy) * (var69 - fy);
            } else {
                var var91: Float = ((var61 - var71) * (tx - var71) + (var69 - fy) * (ty - fy)) / var76;
                var var93: Float = (var91 < 0.0 ? 0.0 : (var91 > 1.0 ? 1.0 : var91));
                var var95: Float = var71 + var93 * (tx - var71);
                var83 = (var61 - var95) * (var61 - var95) + (var69 - (fy + var93 * (ty - fy))) * (var69 - (fy + var93 * (ty - fy)));
            }
            d = Math.sqrt(var83);
            if (d < 48.0) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.diagoSlashInf.power, null);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1.cancelVelocities();
                    e1.bump(this.dir * cast(this.diagoSlashInf.props.bump, Float), 0.0, null);
                }
            }
        }
    };
        atk.dynOnChargeComplete = (__anon_29779).bind(__ClosureCtx_15050.Ctx(originalX, originalY, this));
        atk.dynOnInterrupt = (__anon_29785).bind(__ClosureCtx_15050.Ctx(originalX, originalY, this), _);
    }

    public function initHarvest(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.harvestInf);
        atk.addFrontRect(this.harvestInf.radius, 20.0, cast -2, null, null);
        atk.dynOnChargeStart = (__anon_29790).bind(__ClosureCtx_15003.Ctx(atk, this));
        atk.dynOnAnnounce = function() {
        this.leftArm.announce();
        this.rightArm.announce();
    };
        atk.dynOnChargeComplete = function() {
        var cdInst: tool.Cooldown.CdInst;
        var var29: spine.AnimationState.TrackEntry;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var120: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var130: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var161: Float;
        var length6: Int;
        var var45: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var47: spine.AnimationState.TrackEntry;
        var queue13: spine.AnimationState.EventQueue;
        var dyn4: Dynamic;
        var var247: Int;
        var dyn5: Dynamic;
        var var251: spine.AnimationState.TrackEntry;
        var var255: Int;
        var var263: Int;
        var var272: Int;
        var var280: Int;
        var var290: Int;
        var var301: Int;
        var var308: Int;
        var dyn6: Dynamic;
        var var56: spine.Event;
        var var314: Int;
        var arg0Cd: tool.Cooldown = this.cd;
        var var67: Float = Math.ffloor(cast(this.harvestInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1814036480);
        if (get3 == null || var67 >= get3.frames || !false) {
            if (var67 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    arg0Cd.cdList.remove(get3);
                    get3.frames = 0.0;
                    arg0Cd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var67;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1814036480, var67);
                    arg0Cd.fastCheck.set(1814036480, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.lockAiS(cast(this.harvestInf.props.duration, Float));
        var animState2: spine.AnimationState = this.leftArm.anim.state;
        var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("atk4");
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atk4");
        }
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var88: Bool = true;
        if (animState2.tracks.length > 0) {
            var29 = animState2.tracks[0];
        } else {
            var tracks4: Array<Dynamic> = animState2.tracks;
            var length5: Int = tracks4.length;
            if (length5 > 1) {
                tracks4.splice(1, 1 - length5);
            } else {
                if (length5 < 1) {
                    tracks4[1 - 1] = null;
                }
            }
            var29 = null;
        }
        if (var29 != null) {
            if (var29.nextTrackLast == -1.0) {
                animState2.tracks[0] = var29.mixingFrom;
                queue9 = animState2.queue;
                queue9.objects.push(1);
                queue9.objects.push(var29);
                queue10 = animState2.queue;
                queue10.objects.push(2);
                queue10.objects.push(var29);
                queue10.AnimationState_this.animationsChanged = true;
                var120 = var29.next;
                while (var120 != null) {
                    queue11 = animState2.queue;
                    queue11.objects.push(3);
                    queue11.objects.push(var120);
                    var120 = var120.next;
                }
                var29.next = null;
                var29 = var29.mixingFrom;
                var88 = false;
            } else {
                var130 = var29.next;
                while (var130 != null) {
                    queue12 = animState2.queue;
                    queue12.objects.push(3);
                    queue12.objects.push(var130);
                    var130 = var130.next;
                }
                var29.next = null;
            }
        }
        var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
        obtain3.trackIndex = 0;
        obtain3.animation = findAnimation3;
        obtain3.loop = true;
        obtain3.eventThreshold = 0.0;
        obtain3.attachmentThreshold = 0.0;
        obtain3.drawOrderThreshold = 0.0;
        obtain3.animationStart = 0.0;
        obtain3.animationEnd = findAnimation3.getDuration();
        obtain3.animationLast = -1.0;
        obtain3.nextAnimationLast = -1.0;
        obtain3.delay = 0.0;
        obtain3.trackTime = 0.0;
        obtain3.trackLast = -1.0;
        obtain3.nextTrackLast = -1.0;
        obtain3.trackEnd = 999999999.0;
        obtain3.timeScale = 1.0;
        obtain3.alpha = 1.0;
        obtain3.interruptAlpha = 1.0;
        obtain3.mixTime = 0.0;
        if (var29 == null) {
            var161 = 0.0;
        } else {
            var data3: spine.AnimationStateData = animState2.data;
            var animation3: spine.Animation = var29.animation;
            if (animation3 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data3.tempAnimationStateDataKey.a1 = animation3;
            data3.tempAnimationStateDataKey.a2 = findAnimation3;
            var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey = data3.tempAnimationStateDataKey;
            var defaultMix3: Float = data3.defaultMix;
            var get4: Array<Dynamic> = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
            var var174: Float = defaultMix3;
            if (get4 != null) {
                length6 = get4.length;
                for (var177 in 0...length6) {
                    var45 = get4[var177];
                    if ((var45.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                        var174 = cast(var45.value, Float);
                        break;
                    }
                }
            }
            var161 = var174;
        }
        obtain3.mixDuration = var161;
        if (animState2.tracks.length > 0) {
            var47 = animState2.tracks[0];
        } else {
            var tracks5: Array<Dynamic> = animState2.tracks;
            var length7: Int = tracks5.length;
            if (length7 > 1) {
                tracks5.splice(1, 1 - length7);
            } else {
                if (length7 < 1) {
                    tracks5[1 - 1] = null;
                }
            }
            var47 = null;
        }
        animState2.tracks[0] = obtain3;
        if (var47 != null) {
            if (var88) {
                queue13 = animState2.queue;
                queue13.objects.push(1);
                queue13.objects.push(var47);
            }
            obtain3.mixingFrom = var47;
            obtain3.mixTime = 0.0;
            if (var47.mixingFrom != null && var47.mixDuration > 0.0) {
                obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var47.mixTime / var47.mixDuration)));
            }
            var timelinesRotation3: Array<Float> = var47.timelinesRotation;
            (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
        }
        var queue14: spine.AnimationState.EventQueue = animState2.queue;
        queue14.objects.push(0);
        queue14.objects.push(obtain3);
        queue14.AnimationState_this.animationsChanged = true;
        var queue15: spine.AnimationState.EventQueue = animState2.queue;
        if (!queue15.drainDisabled) {
            queue15.drainDisabled = true;
            var objects5: Array<Dynamic> = queue15.objects;
            var listeners3: Array<Dynamic> = queue15.AnimationState_this.listeners;
            var var244: Int = 0;
            while (var244 < objects5.length) {
                dyn4 = objects5[var244];
                var247 = cast(dyn4, Int);
                dyn5 = objects5[var244 + 1];
                var251 = dyn5;
                if (true) {
                    switch (var247) {
                        case 0:
                            if (var251.listener != null) {
                                var251.listener.start(var251);
                            }
                            var255 = 0;
                            while (var255 < listeners3.length) {
                                listeners3[var255].start(var251);
                                var255++;
                            }
                        case 1:
                            if (var251.listener != null) {
                                var251.listener.interrupt(var251);
                            }
                            var263 = 0;
                            while (var263 < listeners3.length) {
                                listeners3[var263].interrupt(var251);
                                var263++;
                            }
                        case 2:
                            if (var251.listener != null) {
                                var251.listener.end(var251);
                            }
                            var272 = 0;
                            while (var272 < listeners3.length) {
                                listeners3[var272].end(var251);
                                var272++;
                            }
                            if (var251.listener != null) {
                                var251.listener.dispose(var251);
                            }
                            var280 = 0;
                            while (var280 < listeners3.length) {
                                listeners3[var280].dispose(var251);
                                var280++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var251);
                        case 3:
                            if (var251.listener != null) {
                                var251.listener.dispose(var251);
                            }
                            var290 = 0;
                            while (var290 < listeners3.length) {
                                listeners3[var290].dispose(var251);
                                var290++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var251);
                        case 4:
                            if (var251.listener != null) {
                                var251.listener.complete(var251);
                            }
                            var301 = 0;
                            while (var301 < listeners3.length) {
                                listeners3[var301].complete(var251);
                                var301++;
                            }
                        case 5:
                            var308 = var244;
                            var244++;
                            dyn6 = objects5[var308 + 2];
                            var56 = dyn6;
                            if (var251.listener != null) {
                                var251.listener.event(var251, var56);
                            }
                            var314 = 0;
                            while (var314 < listeners3.length) {
                                listeners3[var314].event(var251, var56);
                                var314++;
                            }
                    }
                }
                var244 += 2;
            }
            var objects4: Array<Dynamic> = queue15.objects;
            objects4.splice(0, objects4.length);
            queue15.drainDisabled = false;
        }
        this.delayer.addS(null, function() {
        var var18: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var81: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var91: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var122: Float;
        var length3: Int;
        var var38: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var40: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var queue13: Int;
        var dyn2: Dynamic;
        var var210: spine.AnimationState.TrackEntry;
        var var214: Int;
        var var222: Int;
        var var231: Int;
        var var239: Int;
        var var249: Int;
        var var260: Int;
        var var267: Int;
        var dyn3: Dynamic;
        var var49: spine.Event;
        var var273: Int;
        var animState: spine.AnimationState = this.rightArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("atk4");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "atk4");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var cdInst: Bool = true;
        if (animState.tracks.length > 0) {
            var18 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var18 = null;
        }
        if (var18 != null) {
            if (var18.nextTrackLast == -1.0) {
                animState.tracks[0] = var18.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var18);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var18);
                queue3.AnimationState_this.animationsChanged = true;
                var81 = var18.next;
                while (var81 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var81);
                    var81 = var81.next;
                }
                var18.next = null;
                var18 = var18.mixingFrom;
                cdInst = false;
            } else {
                var91 = var18.next;
                while (var91 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var91);
                    var91 = var91.next;
                }
                var18.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = true;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var18 == null) {
            var122 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var18.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var queue9: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var136 in 0...length3) {
                    var38 = get2[var136];
                    if ((var38.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        queue9 = cast(var38.value, Float);
                        break;
                    }
                }
            }
            var122 = queue9;
        }
        obtain2.mixDuration = var122;
        if (animState.tracks.length > 0) {
            var40 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var40 = null;
        }
        animState.tracks[0] = obtain2;
        if (var40 != null) {
            if (cdInst) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var40);
            }
            obtain2.mixingFrom = var40;
            obtain2.mixTime = 0.0;
            if (var40.mixingFrom != null && var40.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var40.mixTime / var40.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var40.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var203: Int = 0;
            while (var203 < objects3.length) {
                dyn = objects3[var203];
                queue13 = cast(dyn, Int);
                dyn2 = objects3[var203 + 1];
                var210 = dyn2;
                if (true) {
                    switch (queue13) {
                        case 0:
                            if (var210.listener != null) {
                                var210.listener.start(var210);
                            }
                            var214 = 0;
                            while (var214 < listeners2.length) {
                                listeners2[var214].start(var210);
                                var214++;
                            }
                        case 1:
                            if (var210.listener != null) {
                                var210.listener.interrupt(var210);
                            }
                            var222 = 0;
                            while (var222 < listeners2.length) {
                                listeners2[var222].interrupt(var210);
                                var222++;
                            }
                        case 2:
                            if (var210.listener != null) {
                                var210.listener.end(var210);
                            }
                            var231 = 0;
                            while (var231 < listeners2.length) {
                                listeners2[var231].end(var210);
                                var231++;
                            }
                            if (var210.listener != null) {
                                var210.listener.dispose(var210);
                            }
                            var239 = 0;
                            while (var239 < listeners2.length) {
                                listeners2[var239].dispose(var210);
                                var239++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var210);
                        case 3:
                            if (var210.listener != null) {
                                var210.listener.dispose(var210);
                            }
                            var249 = 0;
                            while (var249 < listeners2.length) {
                                listeners2[var249].dispose(var210);
                                var249++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var210);
                        case 4:
                            if (var210.listener != null) {
                                var210.listener.complete(var210);
                            }
                            var260 = 0;
                            while (var260 < listeners2.length) {
                                listeners2[var260].complete(var210);
                                var260++;
                            }
                        case 5:
                            var267 = var203;
                            var203++;
                            dyn3 = objects3[var267 + 2];
                            var49 = dyn3;
                            if (var210.listener != null) {
                                var210.listener.event(var210, var49);
                            }
                            var273 = 0;
                            while (var273 < listeners2.length) {
                                listeners2[var273].event(var210, var49);
                                var273++;
                            }
                    }
                }
                var203 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
        }, 0.1);
        var oldSkill: OldSkill = this.getOldSkill("change side");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "change side";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).resetCoolDown();
    };
        atk.dynOnInterrupt = (_arg) -> this.onInterrupt();
    }

    public function publicEmerge(): Void {
        var var15: (Void -> Float);
        var var17: ((Float) -> Void);
        if (this.isEmerged) {
            return;
        }
        this.isEmerged = true;
        this.cancelDelayers();
        this._level.lAudio.playEvent(hxd.Res.load(this.changePosInf.sfxRelease).toSound(), null, null, null);
        var tw2: Tweenie = this.tw;
        var var14: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var14 == null) {
            var15 = null;
        } else {
            var15 = () -> cast(var14(), Float);
        }
        var var16: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var17 = var16;
        var _tween: Tween = tw2.create_(var15, var17, null, 410.0, TType.TElasticEnd, 400.0);
        this.delayer.addS(null, () -> this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY), 0.1);
        super.removeAllAffects(5);
    }

    public function publicSubmerge(): Void {
        var var13: (Void -> Float);
        var var15: ((Float) -> Void);
        var var39: (Void -> Void);
        if (!this.isEmerged) {
            return;
        }
        super.setAffectS(5, 10.0, 0.0, null);
        this.isEmerged = false;
        this.cancelDelayers();
        this._level.game.data.maxKillCount = -99999;
        var tw2: Tweenie = this.tw;
        var var12: (Void -> Dynamic) = () -> this.sprOffsetY;
        if (var12 == null) {
            var13 = null;
        } else {
            var13 = () -> cast(var12(), Float);
        }
        var var14: ((Dynamic) -> Void) = (_setV) -> this.sprOffsetY = cast(_setV, Float);
        var15 = var14;
        var _tween: Tween = tw2.create_(var13, var15, null, 610.0, TType.TElasticStart, 500.0);
        _tween.end(function() {
        this.destroy();
        this._level.game.user.story.setNpcProgress(NpcId.TickPriest, 0);
        if (!this._level.game.user.itemMeta.hasRevealedItem("TickSacrifice") && !this._level.game.user.itemMeta.hasUnlockedItem("TickSacrifice")) {
            (new en.loot.Blueprint(this._level, this.cx, this.cy, "TickSacrifice")).init();
        }
        Achievements.setAchievement(EAchievement.FEAT_SACRIFICE_MUSHROOM_BOI);
    });
        this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
        var delayer2: Delayer = this.delayer;
        var var26: (Void -> Event) = () -> this._level.lAudio.playEvent(this.changePosSfx, null, null, null);
        var39 = var26;
        delayer2.addS(null, var39, 0.2);
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.extraAtk != null) {
            this.bossRushModifiers.furiesOnEveryPhase = cast(bossRushProps.extraAtk, Bool);
        }
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        this.furryDone = false;
    }

    public override function getCLID(): Int {
        return en.mob.boss.MamaTick.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var v: { var enabled: Bool; var furiesOnEveryPhase: Bool; } = this.bossRushModifiers;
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
            var var17: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var17;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var17);
                @:privateAccess out5.pos += 4;
            }
            var var46: Int = (v.enabled ? 1 : 0);
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = var46;
            var var56: Int = (v.furiesOnEveryPhase ? 1 : 0);
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = var56;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var7[0] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "furiesOnEveryPhase", opt: false, type: hxbit.PropTypeDesc.PBool };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.MamaTick.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.eyes = ([] : Array<en.mob.boss.mamaTick.TickEye>);
        this.furyArms = ([] : Array<en.mob.boss.mamaTick.TickArm>);
        this.isOnSide = false;
        this.furryDone = false;
        this.slashHit = 0;
        this.isEmerged = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var12: Int = input2.get(inPos2);
        if (var12 == 128) {
            var12 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var12;
        if (var12 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var input3: haxe.io.Bytes = __ctx.input;
            var inPos3: Int = __ctx.inPos;
            __ctx.inPos = inPos3 + 1;
            var enabled: Bool = input3.get(inPos3) != 0;
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            __ctx.inPos = inPos4 + 1;
            var furiesOnEveryPhase: Bool = input4.get(inPos4) != 0;
            this.bossRushModifiers = { enabled: enabled, furiesOnEveryPhase: furiesOnEveryPhase };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.MamaTick.__eclids;
    }

    public static function __anon_29703(gc: __ClosureCtx_14991): Void {
        (switch (gc) { case __ClosureCtx_14991.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_29705(gc: __ClosureCtx_14991): Void {
        (switch (gc) { case __ClosureCtx_14991.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_29707(): Void {
    }

    public static function __anon_29722(atk: __ClosureCtx_15003): Void {
        var var3: Float;
        var var2: en.mob.boss.MamaTick = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; });
        if ((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).isOnSide) {
            var3 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).changeSideInf.charge;
        } else {
            var3 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).changePosInf.charge;
        }
        var2.submerge(var3);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.fx.waterHeavyHit(((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).xr) * 24.0, (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).lastWaterY), 0.4);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }

    public static function __anon_29724(atk: __ClosureCtx_15003): Void {
        var cdInst: tool.Cooldown.CdInst;
        var item2: Int;
        var gameHero: en.Hero;
        var var136: Float;
        var var146: Float;
        var var156: Float;
        var var160: Float;
        var var33: Bool;
        var gameHero2: en.Hero;
        var var190: Float;
        var var198: Float;
        var var208: Float;
        var var215: Float;
        var var225: Bool;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hei = 48.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).radius = 24.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).eyeSocketSpr.set_visible(true);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).blinkSocketSpr.set_visible(false);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hitSocketSpr.set_visible(false);
        var socketEye2: en.mob.boss.mamaTick.TickEye = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).socketEye;
        socketEye2.sprBack.visible = socketEye2.sprIris.visible = true;
        var cd2: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        var cd3: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        var var78: Float = Math.ffloor((1.0 + Math.random() * 4.0) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1818230784);
        if (get2 == null || var78 >= get2.frames || !false) {
            if (var78 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var78;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1818230784, var78);
                    cd2.fastCheck.set(1818230784, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var eyeSocketSpr2: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).eyeSocketSpr;
        eyeSocketSpr2.posChanged = true;
        eyeSocketSpr2.y = -345.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).socketEye.y = -92.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).sprOffsetX = 0.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).sprOffsetY = 610.0;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast ((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).battleground) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var23 in 0...dhElementsCount) {
            if (!dh.all[var23].out) {
                item2 = cast(dh.all[var23].item, Int);
                gameHero = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.game.hero;
                if (item2 == gameHero.cx) {
                    dh.all[var23].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var124 in 0...dhElementsCount2) {
            if (!dh.all[var124].out) {
                var136 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).xr;
                var146 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).yr - 0.020833333333333332 * (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hei;
                var156 = cast(dh.all[var124].item, Int) + 0.5;
                var160 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cy + 0.5;
                var33 = Math.sqrt((var136 - var156) * (var136 - var156) + (var146 - var160) * (var146 - var160)) <= 3.0;
            } else {
                var33 = false;
            }
            if (var33) {
                dh.all[var124].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var176 in 0...dhElementsCount3) {
            if (!dh.all[var176].out) {
                gameHero2 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.game.hero;
                var190 = gameHero2.cx + gameHero2.xr;
                var198 = gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei;
                var208 = cast(dh.all[var176].item, Int) + 0.5;
                var215 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.game.hero.cy + 0.5;
                var225 = Math.sqrt((var190 - var208) * (var190 - var208) + (var198 - var215) * (var198 - var215)) <= 3.0;
            } else {
                var225 = false;
            }
            if (var225) {
                dh.all[var176].out = true;
            }
        }
        var best: Null<Int> = dh.getRemainingRandom((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).rseed.random);
        if (best != null) {
            (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).setPosCase(cast(best, Int), (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cy, null, null);
            (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.fx.waterHeavyHit(((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).xr) * 24.0, (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).lastWaterY), 0.4);
            (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).leftArm.anim.set_visible(false);
            (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).rightArm.anim.set_visible(false);
            for (arm in (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).furyArms) {
                arm.anim.set_visible(false);
            }
            (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).emerge((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).changePosInf.charge, 410.0);
            (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        }
    }

    public static function __anon_29730(arg0: __ClosureCtx_15005): Void {
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.waterHeavyHit(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) + (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY, false);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.waterHeavyHit(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) - (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY, false);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.landDirt(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) + (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.landDirt(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) - (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY);
    }

    public static function __anon_29735(x: __ClosureCtx_15012, this_: Float): Void {
        var var11: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd;
        var var28: Float = 0.2 * (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd.baseFps;
        if (cd3.fastCheck.exists(1822425088)) {
            var11 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1822425088);
            if (get3 == null || var31 >= get3.frames || !false) {
                if (var31 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var31;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1822425088, var31);
                        cd3.fastCheck.set(1822425088, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.waterHeavyHit((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.landDirt((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
        }
        var bossLevel2: Int = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).bossLevel;
        if (bossLevel2 >= 5) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd;
        var var32: Float = 0.1 * (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(1824522240)) {
            var10 = true;
        } else {
            var var35: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1824522240);
            if (get2 == null || var35 >= get2.frames || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1824522240, var35);
                        cd2.fastCheck.set(1824522240, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var heroDx: Float = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.game.hero.dx;
            var propsX: Float = cast((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impaleInf.props.x, Float);
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.waterSmallHit((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX) * 24 + Math.random() * 24.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
        }
    }, 0.5);
        }
    }

    public static function __anon_29737(x: __ClosureCtx_15012): Void {
        (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.attackAnnounceFree((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0], ((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cy + (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).yr) * 24.0, null);
        var bossLevel2: Int = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).bossLevel;
        if (bossLevel2 >= 5) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        var heroDx: Float = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.game.hero.dx;
        var propsX: Float = cast((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impaleInf.props.x, Float);
        (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.attackAnnounceFree((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX) * 24, ((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cy + (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).yr) * 24.0, null);
    }, 0.5);
        }
    }

    public static function __anon_29739(x: __ClosureCtx_15012): Void {
        (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impale((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).leftArm, (switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0]);
        var bossLevel2: Int = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).bossLevel;
        if (bossLevel2 >= 5) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        var leftArm2: en.mob.boss.mamaTick.TickArm = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).leftArm;
        var heroDx: Float = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.game.hero.dx;
        var propsX: Float = cast((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impaleInf.props.x, Float);
        var var29: Float = (switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX) * 24;
        (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impale(leftArm2, var29);
    }, 0.5);
        }
    }

    public static function __anon_29743(delays: __ClosureCtx_15015): Void {
        var furyArmsLength: Int = (switch (delays) { case __ClosureCtx_15015.Ctx(_, _, __param): __param; }).furyArms.length;
        for (i in 0...furyArmsLength) {
            (switch (delays) { case __ClosureCtx_15015.Ctx(_, _, __param): __param; }).delayer.addS("furyFx", () -> (switch (delays) { case __ClosureCtx_15015.Ctx(_, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null), (switch (delays) { case __ClosureCtx_15015.Ctx(__param, _, _): __param; })[i]);
        }
    }

    public static function __anon_29749(duration: __ClosureCtx_15019): Void {
        (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furryDone = true;
        (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(169869312);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd;
        var var32: Float = Math.ffloor(cast((switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).impaleInf.props.effectCD, Float) * (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1065353216);
        if (get3 == null || var32 >= get3.frames || !false) {
            if (var32 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1065353216, var32);
                    cd3.fastCheck.set(1065353216, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        var bossRushModifiers2: { var enabled: Bool; var furiesOnEveryPhase: Bool; } = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).bossRushModifiers;
        if (bossRushModifiers2.furiesOnEveryPhase && ((switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).bossLevel : Int) % 2 == 1) {
            (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furryDone = false;
        }
    }, (switch (duration) { case __ClosureCtx_15019.Ctx(__param, _, _): __param; }));
        var furyArmsLength: Int = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furyArms.length;
        for (i in 0...furyArmsLength) {
            (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).delayer.addS(null, () -> (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).impale((switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furyArms[i], (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furyArms[i].rx), (switch (duration) { case __ClosureCtx_15019.Ctx(_, __param, _): __param; })[i]);
        }
    }

    public static function __anon_29765(atk: __ClosureCtx_15003): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr.set_visible(true);
        var mouthSpr3: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr3.posChanged = true;
        mouthSpr3.x = 100.80000000000001;
        var mouthSpr4: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr4.posChanged = true;
        mouthSpr4.y = 200.0;
        var tw2: Tweenie = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).tw;
        var var8: (Void -> Dynamic) = () -> (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr.y;
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var mouthSpr2: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr2.posChanged = true;
        mouthSpr2.y = cast(this_, Float);
    };
        var11 = var10;
        var _tween: Tween = tw2.create_(var9, var11, null, 24.0, TType.TElasticEnd, (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).spitInf.charge * 1000.0);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }

    public static function __anon_29768(wid: __ClosureCtx_15040, this_: Float): Void {
        var var210: Null<Int>;
        var delayer2: Delayer;
        var var16: (Void -> Void);
        var var29: en.mob.boss.MamaTick;
        var spitInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var spitInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var delay2: Null<Float>;
        var count: Null<Int> = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.props.count;
        var bossLevel2: Int = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).bossLevel;
        if (bossLevel2 >= 5) {
            var var21: Int = cast(count, Int);
            var210 = var21 + 1;
        } else {
            var210 = count;
        }
        var dx: Int = Std.int((switch (wid) { case __ClosureCtx_15040.Ctx(__param, _): __param; }) / cast(var210, Int));
        for (i in 0...cast(var210, Int)) {
            delayer2 = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).delayer;
            var16 = () -> {
        var delayer2: Int = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).cx + (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).dir * (dx * i + Std.int((switch (wid) { case __ClosureCtx_15040.Ctx(__param, _): __param; })));
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spit(delayer2, (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).cy);
        return;
    };
            var29 = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; });
            spitInf2 = var29.spitInf;
            spitInfProps = var29.spitInf.props;
            delay2 = spitInfProps.delay;
            delayer2.addS(null, var16, cast(spitInfProps.delay, Float) * i);
        }
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.setFrame(1);
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.setFrame(0);
        var tw2: Tweenie = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).tw;
        var bossLevel2: (Void -> Dynamic) = () -> (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.y;
        if (bossLevel2 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(bossLevel2(), Float);
        }
        var var9: ((Dynamic) -> Void) = function(this_: Dynamic) {
        var mouthSpr2: HSprite = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr2.posChanged = true;
        mouthSpr2.y = cast(this_, Float);
        };
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, 200.0, TType.TElasticStart, (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.charge * 1000.0);
        _tween.end(() -> (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.set_visible(false));
    }, cast((switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.props.delay, Float) * (cast(var210, Int) + 1));
    }

    public static function __anon_29779(originalX: __ClosureCtx_15050): Void {
        (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var var74: (Void -> Float);
        var var76: ((Float) -> Void);
        var var36: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var130: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var140: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var171: Float;
        var length3: Int;
        var var53: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var55: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var257: Int;
        var dyn2: Dynamic;
        var var261: spine.AnimationState.TrackEntry;
        var var265: Int;
        var var273: Int;
        var var282: Int;
        var var290: Int;
        var var300: Int;
        var var311: Int;
        var var318: Int;
        var dyn3: Dynamic;
        var var63: spine.Event;
        var var324: Int;
        var tw2: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx = cast(originalY, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(__param, _, _): __param; })[0], TType.TEaseOut, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
        var tw3: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        var var73: (Void -> Dynamic) = () -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry;
        if (var73 == null) {
            var74 = null;
        } else {
            var74 = () -> cast(var73(), Float);
        }
        var var75: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry = cast(originalY, Float);
        var76 = var75;
        _tween = tw3.create_(var74, var76, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, __param, _): __param; })[0], TType.TEaseOut, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
        var animState: spine.AnimationState = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("idle");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idle");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var34: Bool = true;
        if (animState.tracks.length > 0) {
            var36 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var36 = null;
        }
        if (var36 != null) {
            if (var36.nextTrackLast == -1.0) {
                animState.tracks[0] = var36.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var36);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var36);
                queue3.AnimationState_this.animationsChanged = true;
                var130 = var36.next;
                while (var130 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var130);
                    var130 = var130.next;
                }
                var36.next = null;
                var36 = var36.mixingFrom;
                var34 = false;
            } else {
                var140 = var36.next;
                while (var140 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var140);
                    var140 = var140.next;
                }
                var36.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = true;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var36 == null) {
            var171 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var36.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var var183: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (var186 in 0...length3) {
                    var53 = get2[var186];
                    if ((var53.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        var183 = cast(var53.value, Float);
                        break;
                    }
                }
            }
            var171 = var183;
        }
        obtain2.mixDuration = var171;
        if (animState.tracks.length > 0) {
            var55 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var55 = null;
        }
        animState.tracks[0] = obtain2;
        if (var55 != null) {
            if (var34) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var55);
            }
            obtain2.mixingFrom = var55;
            obtain2.mixTime = 0.0;
            if (var55.mixingFrom != null && var55.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var55.mixTime / var55.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var55.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var254: Int = 0;
            while (var254 < objects3.length) {
                dyn = objects3[var254];
                var257 = cast(dyn, Int);
                dyn2 = objects3[var254 + 1];
                var261 = dyn2;
                if (true) {
                    switch (var257) {
                        case 0:
                            if (var261.listener != null) {
                                var261.listener.start(var261);
                            }
                            var265 = 0;
                            while (var265 < listeners2.length) {
                                listeners2[var265].start(var261);
                                var265++;
                            }
                        case 1:
                            if (var261.listener != null) {
                                var261.listener.interrupt(var261);
                            }
                            var273 = 0;
                            while (var273 < listeners2.length) {
                                listeners2[var273].interrupt(var261);
                                var273++;
                            }
                        case 2:
                            if (var261.listener != null) {
                                var261.listener.end(var261);
                            }
                            var282 = 0;
                            while (var282 < listeners2.length) {
                                listeners2[var282].end(var261);
                                var282++;
                            }
                            if (var261.listener != null) {
                                var261.listener.dispose(var261);
                            }
                            var290 = 0;
                            while (var290 < listeners2.length) {
                                listeners2[var290].dispose(var261);
                                var290++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var261);
                        case 3:
                            if (var261.listener != null) {
                                var261.listener.dispose(var261);
                            }
                            var300 = 0;
                            while (var300 < listeners2.length) {
                                listeners2[var300].dispose(var261);
                                var300++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var261);
                        case 4:
                            if (var261.listener != null) {
                                var261.listener.complete(var261);
                            }
                            var311 = 0;
                            while (var311 < listeners2.length) {
                                listeners2[var311].complete(var261);
                                var311++;
                            }
                        case 5:
                            var318 = var254;
                            var254++;
                            dyn3 = objects3[var318 + 2];
                            var63 = dyn3;
                            if (var261.listener != null) {
                                var261.listener.event(var261, var63);
                            }
                            var324 = 0;
                            while (var324 < listeners2.length) {
                                listeners2[var324].event(var261, var63);
                                var324++;
                            }
                    }
                }
                var254 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
    }, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5);
    }

    public static function __anon_29785(originalX: __ClosureCtx_15050, originalY: Float): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var27: (Void -> Float);
        var var29: ((Float) -> Void);
        (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).onInterrupt();
        var tw2: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        var var6: (Void -> Dynamic) = () -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx = cast(originalY, Float);
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(__param, _, _): __param; })[0], TType.TEaseOut, 200.0);
        var tw3: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        var var26: (Void -> Dynamic) = () -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry;
        if (var26 == null) {
            var27 = null;
        } else {
            var27 = () -> cast(var26(), Float);
        }
        var var28: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry = cast(originalY, Float);
        var29 = var28;
        _tween = tw3.create_(var27, var29, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, __param, _): __param; })[0], TType.TEaseOut, 200.0);
    }

    public static function __anon_29790(atk: __ClosureCtx_15003): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var30: spine.AnimationState.TrackEntry;
        var queue9: spine.AnimationState.EventQueue;
        var queue10: spine.AnimationState.EventQueue;
        var var126: spine.AnimationState.TrackEntry;
        var queue11: spine.AnimationState.EventQueue;
        var var136: spine.AnimationState.TrackEntry;
        var queue12: spine.AnimationState.EventQueue;
        var var167: Float;
        var length6: Int;
        var var46: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var48: spine.AnimationState.TrackEntry;
        var queue13: spine.AnimationState.EventQueue;
        var dyn4: Dynamic;
        var var253: Int;
        var dyn5: Dynamic;
        var var257: spine.AnimationState.TrackEntry;
        var var261: Int;
        var var269: Int;
        var var278: Int;
        var var286: Int;
        var var296: Int;
        var var307: Int;
        var var314: Int;
        var dyn6: Dynamic;
        var var57: spine.Event;
        var var320: Int;
        var cd2: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        var var76: Float = Math.ffloor(((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).harvestInf.charge + cast((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).harvestInf.props.duration, Float)) * (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1803550720);
        if (get3 == null || var76 >= get3.frames || !false) {
            if (var76 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var76;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1803550720, var76);
                    cd2.fastCheck.set(1803550720, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var animState2: spine.AnimationState = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).leftArm.anim.state;
        var findAnimation3: spine.Animation = animState2.data.skeletonData.findAnimation("idleLoadAtk4");
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "idleLoadAtk4");
        }
        if (findAnimation3 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var var94: Bool = true;
        if (animState2.tracks.length > 0) {
            var30 = animState2.tracks[0];
        } else {
            var tracks4: Array<Dynamic> = animState2.tracks;
            var length5: Int = tracks4.length;
            if (length5 > 1) {
                tracks4.splice(1, 1 - length5);
            } else {
                if (length5 < 1) {
                    tracks4[1 - 1] = null;
                }
            }
            var30 = null;
        }
        if (var30 != null) {
            if (var30.nextTrackLast == -1.0) {
                animState2.tracks[0] = var30.mixingFrom;
                queue9 = animState2.queue;
                queue9.objects.push(1);
                queue9.objects.push(var30);
                queue10 = animState2.queue;
                queue10.objects.push(2);
                queue10.objects.push(var30);
                queue10.AnimationState_this.animationsChanged = true;
                var126 = var30.next;
                while (var126 != null) {
                    queue11 = animState2.queue;
                    queue11.objects.push(3);
                    queue11.objects.push(var126);
                    var126 = var126.next;
                }
                var30.next = null;
                var30 = var30.mixingFrom;
                var94 = false;
            } else {
                var136 = var30.next;
                while (var136 != null) {
                    queue12 = animState2.queue;
                    queue12.objects.push(3);
                    queue12.objects.push(var136);
                    var136 = var136.next;
                }
                var30.next = null;
            }
        }
        var obtain3: spine.AnimationState.TrackEntry = animState2.trackEntryPool.obtain();
        obtain3.trackIndex = 0;
        obtain3.animation = findAnimation3;
        obtain3.loop = false;
        obtain3.eventThreshold = 0.0;
        obtain3.attachmentThreshold = 0.0;
        obtain3.drawOrderThreshold = 0.0;
        obtain3.animationStart = 0.0;
        obtain3.animationEnd = findAnimation3.getDuration();
        obtain3.animationLast = -1.0;
        obtain3.nextAnimationLast = -1.0;
        obtain3.delay = 0.0;
        obtain3.trackTime = 0.0;
        obtain3.trackLast = -1.0;
        obtain3.nextTrackLast = -1.0;
        obtain3.trackEnd = 999999999.0;
        obtain3.timeScale = 1.0;
        obtain3.alpha = 1.0;
        obtain3.interruptAlpha = 1.0;
        obtain3.mixTime = 0.0;
        if (var30 == null) {
            var167 = 0.0;
        } else {
            var data3: spine.AnimationStateData = animState2.data;
            var animation3: spine.Animation = var30.animation;
            if (animation3 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation3 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data3.tempAnimationStateDataKey.a1 = animation3;
            data3.tempAnimationStateDataKey.a2 = findAnimation3;
            var tempAnimationStateDataKey3: spine.AnimationStateData.AnimationStateDataKey = data3.tempAnimationStateDataKey;
            var defaultMix3: Float = data3.defaultMix;
            var get4: Array<Dynamic> = data3.animationToMixTime.get(tempAnimationStateDataKey3.getHashCode());
            var var180: Float = defaultMix3;
            if (get4 != null) {
                length6 = get4.length;
                for (var183 in 0...length6) {
                    var46 = get4[var183];
                    if ((var46.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey3)) {
                        var180 = cast(var46.value, Float);
                        break;
                    }
                }
            }
            var167 = var180;
        }
        obtain3.mixDuration = var167;
        if (animState2.tracks.length > 0) {
            var48 = animState2.tracks[0];
        } else {
            var tracks5: Array<Dynamic> = animState2.tracks;
            var length7: Int = tracks5.length;
            if (length7 > 1) {
                tracks5.splice(1, 1 - length7);
            } else {
                if (length7 < 1) {
                    tracks5[1 - 1] = null;
                }
            }
            var48 = null;
        }
        animState2.tracks[0] = obtain3;
        if (var48 != null) {
            if (var94) {
                queue13 = animState2.queue;
                queue13.objects.push(1);
                queue13.objects.push(var48);
            }
            obtain3.mixingFrom = var48;
            obtain3.mixTime = 0.0;
            if (var48.mixingFrom != null && var48.mixDuration > 0.0) {
                obtain3.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var48.mixTime / var48.mixDuration)));
            }
            var timelinesRotation3: Array<Float> = var48.timelinesRotation;
            (cast timelinesRotation3.splice(0, timelinesRotation3.length) : Array<Float>);
        }
        var queue14: spine.AnimationState.EventQueue = animState2.queue;
        queue14.objects.push(0);
        queue14.objects.push(obtain3);
        queue14.AnimationState_this.animationsChanged = true;
        var queue15: spine.AnimationState.EventQueue = animState2.queue;
        if (!queue15.drainDisabled) {
            queue15.drainDisabled = true;
            var objects5: Array<Dynamic> = queue15.objects;
            var listeners3: Array<Dynamic> = queue15.AnimationState_this.listeners;
            var var250: Int = 0;
            while (var250 < objects5.length) {
                dyn4 = objects5[var250];
                var253 = cast(dyn4, Int);
                dyn5 = objects5[var250 + 1];
                var257 = dyn5;
                if (true) {
                    switch (var253) {
                        case 0:
                            if (var257.listener != null) {
                                var257.listener.start(var257);
                            }
                            var261 = 0;
                            while (var261 < listeners3.length) {
                                listeners3[var261].start(var257);
                                var261++;
                            }
                        case 1:
                            if (var257.listener != null) {
                                var257.listener.interrupt(var257);
                            }
                            var269 = 0;
                            while (var269 < listeners3.length) {
                                listeners3[var269].interrupt(var257);
                                var269++;
                            }
                        case 2:
                            if (var257.listener != null) {
                                var257.listener.end(var257);
                            }
                            var278 = 0;
                            while (var278 < listeners3.length) {
                                listeners3[var278].end(var257);
                                var278++;
                            }
                            if (var257.listener != null) {
                                var257.listener.dispose(var257);
                            }
                            var286 = 0;
                            while (var286 < listeners3.length) {
                                listeners3[var286].dispose(var257);
                                var286++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var257);
                        case 3:
                            if (var257.listener != null) {
                                var257.listener.dispose(var257);
                            }
                            var296 = 0;
                            while (var296 < listeners3.length) {
                                listeners3[var296].dispose(var257);
                                var296++;
                            }
                            queue15.AnimationState_this.trackEntryPool.free(var257);
                        case 4:
                            if (var257.listener != null) {
                                var257.listener.complete(var257);
                            }
                            var307 = 0;
                            while (var307 < listeners3.length) {
                                listeners3[var307].complete(var257);
                                var307++;
                            }
                        case 5:
                            var314 = var250;
                            var250++;
                            dyn6 = objects5[var314 + 2];
                            var57 = dyn6;
                            if (var257.listener != null) {
                                var257.listener.event(var257, var57);
                            }
                            var320 = 0;
                            while (var320 < listeners3.length) {
                                listeners3[var320].event(var257, var57);
                                var320++;
                            }
                    }
                }
                var250 += 2;
            }
            var objects4: Array<Dynamic> = queue15.objects;
            objects4.splice(0, objects4.length);
            queue15.drainDisabled = false;
        }
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        var var19: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var82: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var92: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var123: Float;
        var length3: Int;
        var var39: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var41: spine.AnimationState.TrackEntry;
        var queue6: spine.AnimationState.EventQueue;
        var dyn: Dynamic;
        var var207: Int;
        var dyn2: Dynamic;
        var var211: spine.AnimationState.TrackEntry;
        var var215: Int;
        var var223: Int;
        var var232: Int;
        var var240: Int;
        var var250: Int;
        var var261: Int;
        var var268: Int;
        var dyn3: Dynamic;
        var var50: spine.Event;
        var var274: Int;
        var animState: spine.AnimationState = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).rightArm.anim.state;
        var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("loadAtk4");
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + "loadAtk4");
        }
        if (findAnimation2 == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var cdInst: Bool = true;
        if (animState.tracks.length > 0) {
            var19 = animState.tracks[0];
        } else {
            var tracks2: Array<Dynamic> = animState.tracks;
            var length2: Int = tracks2.length;
            if (length2 > 1) {
                tracks2.splice(1, 1 - length2);
            } else {
                if (length2 < 1) {
                    tracks2[1 - 1] = null;
                }
            }
            var19 = null;
        }
        if (var19 != null) {
            if (var19.nextTrackLast == -1.0) {
                animState.tracks[0] = var19.mixingFrom;
                queue2 = animState.queue;
                queue2.objects.push(1);
                queue2.objects.push(var19);
                queue3 = animState.queue;
                queue3.objects.push(2);
                queue3.objects.push(var19);
                queue3.AnimationState_this.animationsChanged = true;
                var82 = var19.next;
                while (var82 != null) {
                    queue4 = animState.queue;
                    queue4.objects.push(3);
                    queue4.objects.push(var82);
                    var82 = var82.next;
                }
                var19.next = null;
                var19 = var19.mixingFrom;
                cdInst = false;
            } else {
                var92 = var19.next;
                while (var92 != null) {
                    queue5 = animState.queue;
                    queue5.objects.push(3);
                    queue5.objects.push(var92);
                    var92 = var92.next;
                }
                var19.next = null;
            }
        }
        var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
        obtain2.trackIndex = 0;
        obtain2.animation = findAnimation2;
        obtain2.loop = false;
        obtain2.eventThreshold = 0.0;
        obtain2.attachmentThreshold = 0.0;
        obtain2.drawOrderThreshold = 0.0;
        obtain2.animationStart = 0.0;
        obtain2.animationEnd = findAnimation2.getDuration();
        obtain2.animationLast = -1.0;
        obtain2.nextAnimationLast = -1.0;
        obtain2.delay = 0.0;
        obtain2.trackTime = 0.0;
        obtain2.trackLast = -1.0;
        obtain2.nextTrackLast = -1.0;
        obtain2.trackEnd = 999999999.0;
        obtain2.timeScale = 1.0;
        obtain2.alpha = 1.0;
        obtain2.interruptAlpha = 1.0;
        obtain2.mixTime = 0.0;
        if (var19 == null) {
            var123 = 0.0;
        } else {
            var data2: spine.AnimationStateData = animState.data;
            var animation2: spine.Animation = var19.animation;
            if (animation2 == null) {
                throw new spine.support.error.IllegalArgumentException("from cannot be null.");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("to cannot be null.");
            }
            data2.tempAnimationStateDataKey.a1 = animation2;
            data2.tempAnimationStateDataKey.a2 = findAnimation2;
            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey = data2.tempAnimationStateDataKey;
            var defaultMix2: Float = data2.defaultMix;
            var get2: Array<Dynamic> = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
            var queue9: Float = defaultMix2;
            if (get2 != null) {
                length3 = get2.length;
                for (queue12 in 0...length3) {
                    var39 = get2[queue12];
                    if ((var39.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                        queue9 = cast(var39.value, Float);
                        break;
                    }
                }
            }
            var123 = queue9;
        }
        obtain2.mixDuration = var123;
        if (animState.tracks.length > 0) {
            var41 = animState.tracks[0];
        } else {
            var tracks3: Array<Dynamic> = animState.tracks;
            var length4: Int = tracks3.length;
            if (length4 > 1) {
                tracks3.splice(1, 1 - length4);
            } else {
                if (length4 < 1) {
                    tracks3[1 - 1] = null;
                }
            }
            var41 = null;
        }
        animState.tracks[0] = obtain2;
        if (var41 != null) {
            if (cdInst) {
                queue6 = animState.queue;
                queue6.objects.push(1);
                queue6.objects.push(var41);
            }
            obtain2.mixingFrom = var41;
            obtain2.mixTime = 0.0;
            if (var41.mixingFrom != null && var41.mixDuration > 0.0) {
                obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var41.mixTime / var41.mixDuration)));
            }
            var timelinesRotation2: Array<Float> = var41.timelinesRotation;
            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
        }
        var queue7: spine.AnimationState.EventQueue = animState.queue;
        queue7.objects.push(0);
        queue7.objects.push(obtain2);
        queue7.AnimationState_this.animationsChanged = true;
        var queue8: spine.AnimationState.EventQueue = animState.queue;
        if (!queue8.drainDisabled) {
            queue8.drainDisabled = true;
            var objects3: Array<Dynamic> = queue8.objects;
            var listeners2: Array<Dynamic> = queue8.AnimationState_this.listeners;
            var var204: Int = 0;
            while (var204 < objects3.length) {
                dyn = objects3[var204];
                var207 = cast(dyn, Int);
                dyn2 = objects3[var204 + 1];
                var211 = dyn2;
                if (true) {
                    switch (var207) {
                        case 0:
                            if (var211.listener != null) {
                                var211.listener.start(var211);
                            }
                            var215 = 0;
                            while (var215 < listeners2.length) {
                                listeners2[var215].start(var211);
                                var215++;
                            }
                        case 1:
                            if (var211.listener != null) {
                                var211.listener.interrupt(var211);
                            }
                            var223 = 0;
                            while (var223 < listeners2.length) {
                                listeners2[var223].interrupt(var211);
                                var223++;
                            }
                        case 2:
                            if (var211.listener != null) {
                                var211.listener.end(var211);
                            }
                            var232 = 0;
                            while (var232 < listeners2.length) {
                                listeners2[var232].end(var211);
                                var232++;
                            }
                            if (var211.listener != null) {
                                var211.listener.dispose(var211);
                            }
                            var240 = 0;
                            while (var240 < listeners2.length) {
                                listeners2[var240].dispose(var211);
                                var240++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var211);
                        case 3:
                            if (var211.listener != null) {
                                var211.listener.dispose(var211);
                            }
                            var250 = 0;
                            while (var250 < listeners2.length) {
                                listeners2[var250].dispose(var211);
                                var250++;
                            }
                            queue8.AnimationState_this.trackEntryPool.free(var211);
                        case 4:
                            if (var211.listener != null) {
                                var211.listener.complete(var211);
                            }
                            var261 = 0;
                            while (var261 < listeners2.length) {
                                listeners2[var261].complete(var211);
                                var261++;
                            }
                        case 5:
                            var268 = var204;
                            var204++;
                            dyn3 = objects3[var268 + 2];
                            var50 = dyn3;
                            if (var211.listener != null) {
                                var211.listener.event(var211, var50);
                            }
                            var274 = 0;
                            while (var274 < listeners2.length) {
                                listeners2[var274].event(var211, var50);
                                var274++;
                            }
                    }
                }
                var204 += 2;
            }
            var objects2: Array<Dynamic> = queue8.objects;
            objects2.splice(0, objects2.length);
            queue8.drainDisabled = false;
        }
    }, 0.1);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }
}
