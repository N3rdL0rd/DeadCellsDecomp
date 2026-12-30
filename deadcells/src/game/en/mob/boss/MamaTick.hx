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
    @:generated public static var __eclids: Array<Int> = [14322, 44161, 32068, 38538];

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
    public var eyes: Array<en.mob.boss.mamaTick.TickEye> = ([] : Array<en.mob.boss.mamaTick.TickEye>);
    public var sprOffsetX: Float;
    public var sprOffsetY: Float;
    public var leftArm: en.mob.boss.mamaTick.TickArm;
    public var rightArm: en.mob.boss.mamaTick.TickArm;
    public var furyArms: Array<en.mob.boss.mamaTick.TickArm> = ([] : Array<en.mob.boss.mamaTick.TickArm>);
    public var leftWall: en.mob.boss.mamaTick.TickWall;
    public var rightWall: en.mob.boss.mamaTick.TickWall;
    public var breathRatio: Float;
    public var breathTween: Tween;
    public var isOnSide: Bool = false;
    public var furiesAtk: Array<tool.skill.OldMobSkill>;
    @:s public var bossRushModifiers: { var enabled: Bool; var furiesOnEveryPhase: Bool; };
    public var impaleInf: Rows.MobSkillRow;
    public var slashInf: Array<Rows.MobSkillRow>;
    public var spitInf: Rows.MobSkillRow;
    public var changePosInf: Rows.MobSkillRow;
    public var changeSideInf: Rows.MobSkillRow;
    public var diagoSlashInf: Rows.MobSkillRow;
    public var harvestInf: Rows.MobSkillRow;
    public var harvestArea: tool.Area;
    public var changePosSfx: hxd.res.Sound;
    public var changeSideSfx: hxd.res.Sound;
    public var furies: Array<(Void -> Void)>;
    public var furryDone: Bool = false;
    public var slashHit: Int = 0;
    public var isEmerged: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.MamaTick {
        var e: en.mob.boss.MamaTick = new en.mob.boss.MamaTick(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function setReady(): Void {
        super.setReady();
        this.detectsWater = true;
        super.lockAiS(2.0);
        this.emerge(1.0, 410.0);
        this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
        var skl: OldSkill = super.getOldSkill("change position");
        skl.startCooldown(null);
        skl.playReleaseSfx(null, null, (null : Null<Bool>), (null : Null<Float>), null);
        this._level.viewport.minZoom = 0.9;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic {
            return viewport2.zoom;
        }, function(var1: Dynamic): Void {
            viewport2.set_zoom(cast(var1, Float));
        }, null, 0.9, null, 500.0).update(viewport2.updateSizes);
    }

    public override function init(): Void {
        if (this.battleZone == null) {
            this.battleZone = (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).getMarker("CustomSpot", "battleZone", false);
        }
        this.rseed = new Rand(this._level.map.seed);
        var var14: Array<Int> = ([] : Array<Int>);
        for (x in 1...this.battleZone.width - 1) {
            var14.push((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.battleZone.cx + x);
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
        this.levelUpSteps.push({ curLB: 1, lifeStep: emergeRatio, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: emergeRatio, cond: function(): Bool {
        var var39: Bool;
        var var67: Bool;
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
            var var71: Array<en.mob.boss.mamaTick.TickArm> = ([] : Array<en.mob.boss.mamaTick.TickArm>);
            for (var74 in (cast this.furyArms : Array<en.mob.boss.mamaTick.TickArm>)) {
                if (en.mob.boss.mamaTick.TickArm._atks == null) {
                    en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
                }
                if (var74.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && var74.anim.visible) {
                    var71.push(var74);
                }
            }
            return var71.length == 0;
        }
        return false;
    } });
        this.levelUpSteps.push({ curLB: 3, lifeStep: 0.5, cond: null });
        this.levelUpSteps.push({ curLB: 4, lifeStep: 0.5, cond: function(): Bool {
        var var39: Bool;
        var var67: Bool;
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
            var var71: Array<en.mob.boss.mamaTick.TickArm> = ([] : Array<en.mob.boss.mamaTick.TickArm>);
            for (var74 in (cast this.furyArms : Array<en.mob.boss.mamaTick.TickArm>)) {
                if (en.mob.boss.mamaTick.TickArm._atks == null) {
                    en.mob.boss.mamaTick.TickArm._atks = ["idleAtkLoad1", "atkLoad1", "atk1", "idleAtkLoad2", "atkLoad2", "atk2", "moulinex"];
                }
                if (var74.isPlayingAny(cast en.mob.boss.mamaTick.TickArm._atks) && var74.anim.visible) {
                    var71.push(var74);
                }
            }
            return var71.length == 0;
        }
        return false;
    } });
        this.defeatAchievement = EAchievement.FIGHT_BEAT_MAMATICK;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE;
    }

    public override function initGfx(): Void {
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
        backSpr2.x = 0.0;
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
        eyeSocketSpr2.x = 0.0;
        eyeSocketSpr2.y = socketOffset;
        var eyeSocketSpr3: HSprite = this.eyeSocketSpr;
        var var34: h2d.col.IPoint;
        if (!eyeSocketSpr3.destroyed && eyeSocketSpr3.lib != null && eyeSocketSpr3.groupName != null && eyeSocketSpr3.frameData != null) {
            var frameData2: FrameData = eyeSocketSpr3.frameData;
            eyeSocketSpr3.rawTile.setPosition(frameData2.x, frameData2.y);
            eyeSocketSpr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var34 = new h2d.col.IPoint();
            if (eyeSocketSpr3.pivot.isUsingCoord()) {
                var34.x = -Std.int(eyeSocketSpr3.pivot.coordX + realX2);
                var34.y = -Std.int(eyeSocketSpr3.pivot.coordY + realY2);
            } else {
                if (eyeSocketSpr3.pivot.isUsingFactor()) {
                    var34.x = -Std.int(realWid2 * eyeSocketSpr3.pivot.centerFactorX + realX2);
                    var34.y = -Std.int(realHei2 * eyeSocketSpr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = eyeSocketSpr3.rawTile.width;
            var rawTileHeight: Float = eyeSocketSpr3.rawTile.height;
            var34 = new h2d.col.IPoint();
            if (eyeSocketSpr3.pivot.isUsingCoord()) {
                var34.x = -Std.int(eyeSocketSpr3.pivot.coordX);
                var34.y = -Std.int(eyeSocketSpr3.pivot.coordY);
            } else {
                if (eyeSocketSpr3.pivot.isUsingFactor()) {
                    var34.x = -Std.int(rawTileWidth * eyeSocketSpr3.pivot.centerFactorX);
                    var34.y = -Std.int(rawTileHeight * eyeSocketSpr3.pivot.centerFactorY);
                }
            }
        }
        eyeSocketSpr3.rawTile.dx = var34.x;
        eyeSocketSpr3.rawTile.dy = var34.y;
        eyeSocketSpr3.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
        this.eyeSocketSpr.smooth = true;
        this.blinkSocketSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeSocket_Closed", 0, this.spr);
        var blinkSocketSprPivot: SpritePivot = this.blinkSocketSpr.pivot;
        blinkSocketSprPivot.centerFactorX = 0.5;
        blinkSocketSprPivot.centerFactorY = 1.0;
        blinkSocketSprPivot.usingFactor = true;
        blinkSocketSprPivot.isUndefined = false;
        var blinkSocketSpr2: HSprite = this.blinkSocketSpr;
        blinkSocketSpr2.x = 0.0;
        blinkSocketSpr2.y = socketOffset;
        this.blinkSocketSpr.set_visible(false);
        this.hitSocketSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeSocket_Hit", 0, this.spr);
        var hitSocketSprPivot: SpritePivot = this.hitSocketSpr.pivot;
        hitSocketSprPivot.centerFactorX = 0.5;
        hitSocketSprPivot.centerFactorY = 1.0;
        hitSocketSprPivot.usingFactor = true;
        hitSocketSprPivot.isUndefined = false;
        var hitSocketSpr2: HSprite = this.hitSocketSpr;
        hitSocketSpr2.x = 0.0;
        hitSocketSpr2.y = socketOffset;
        this.hitSocketSpr.set_visible(false);
        var backSpr3: HSprite = this.backSpr;
        var var200: h2d.col.IPoint;
        if (!backSpr3.destroyed && backSpr3.lib != null && backSpr3.groupName != null && backSpr3.frameData != null) {
            var frameData3: FrameData = backSpr3.frameData;
            backSpr3.rawTile.setPosition(frameData3.x, frameData3.y);
            backSpr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var200 = new h2d.col.IPoint();
            if (backSpr3.pivot.isUsingCoord()) {
                var200.x = -Std.int(backSpr3.pivot.coordX + realX3);
                var200.y = -Std.int(backSpr3.pivot.coordY + realY3);
            } else {
                if (backSpr3.pivot.isUsingFactor()) {
                    var200.x = -Std.int(realWid3 * backSpr3.pivot.centerFactorX + realX3);
                    var200.y = -Std.int(realHei3 * backSpr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = backSpr3.rawTile.width;
            var rawTileHeight2: Float = backSpr3.rawTile.height;
            var200 = new h2d.col.IPoint();
            if (backSpr3.pivot.isUsingCoord()) {
                var200.x = -Std.int(backSpr3.pivot.coordX);
                var200.y = -Std.int(backSpr3.pivot.coordY);
            } else {
                if (backSpr3.pivot.isUsingFactor()) {
                    var200.x = -Std.int(rawTileWidth2 * backSpr3.pivot.centerFactorX);
                    var200.y = -Std.int(rawTileHeight2 * backSpr3.pivot.centerFactorY);
                }
            }
        }
        backSpr3.rawTile.dx = var200.x;
        backSpr3.rawTile.dy = var200.y;
        this.eyeSB = new h2d.SpriteBatch(backSpr3.rawTile, this.spr);
        this.eyeSB.tile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
        this.eyeSB.smooth = true;
        this.eyeSB.hasRotationScale = true;
        this.shineSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_EyeShine", 0, this.spr);
        var shineSprPivot: SpritePivot = this.shineSpr.pivot;
        shineSprPivot.centerFactorX = 0.5;
        shineSprPivot.centerFactorY = 1.0;
        shineSprPivot.usingFactor = true;
        shineSprPivot.isUndefined = false;
        var shineSpr2: HSprite = this.shineSpr;
        shineSpr2.x = 0.0;
        shineSpr2.y = 0.0;
        this.frontSpr = new HSprite(Assets.lib.get("atlas/mamaTick.atlas"), "mamaTick_Body", 1, this.spr);
        var frontSprPivot: SpritePivot = this.frontSpr.pivot;
        frontSprPivot.centerFactorX = 0.5;
        frontSprPivot.centerFactorY = 1.0;
        frontSprPivot.usingFactor = true;
        frontSprPivot.isUndefined = false;
        var frontSpr2: HSprite = this.frontSpr;
        frontSpr2.x = 0.0;
        frontSpr2.y = 0.0;
        this.initEyes();
        this.leftArm = new en.mob.boss.mamaTick.TickArm(this, 0.0, 0.0);
        this.leftArm.anim.set_visible(false);
        var frontSpr3: HSprite = this.frontSpr;
        var var317: h2d.col.IPoint;
        if (!frontSpr3.destroyed && frontSpr3.lib != null && frontSpr3.groupName != null && frontSpr3.frameData != null) {
            var frameData4: FrameData = frontSpr3.frameData;
            frontSpr3.rawTile.setPosition(frameData4.x, frameData4.y);
            frontSpr3.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var317 = new h2d.col.IPoint();
            if (frontSpr3.pivot.isUsingCoord()) {
                var317.x = -Std.int(frontSpr3.pivot.coordX + realX4);
                var317.y = -Std.int(frontSpr3.pivot.coordY + realY4);
            } else {
                if (frontSpr3.pivot.isUsingFactor()) {
                    var317.x = -Std.int(realWid4 * frontSpr3.pivot.centerFactorX + realX4);
                    var317.y = -Std.int(realHei4 * frontSpr3.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = frontSpr3.rawTile.width;
            var rawTileHeight3: Float = frontSpr3.rawTile.height;
            var317 = new h2d.col.IPoint();
            if (frontSpr3.pivot.isUsingCoord()) {
                var317.x = -Std.int(frontSpr3.pivot.coordX);
                var317.y = -Std.int(frontSpr3.pivot.coordY);
            } else {
                if (frontSpr3.pivot.isUsingFactor()) {
                    var317.x = -Std.int(rawTileWidth3 * frontSpr3.pivot.centerFactorX);
                    var317.y = -Std.int(rawTileHeight3 * frontSpr3.pivot.centerFactorY);
                }
            }
        }
        frontSpr3.rawTile.dx = var317.x;
        frontSpr3.rawTile.dy = var317.y;
        frontSpr3.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
        this.frontSpr.smooth = true;
        var var372: Int = this.battleground.length + 1;
        for (i in -1...var372) {
            var arm: en.mob.boss.mamaTick.TickArm;
            arm = new en.mob.boss.mamaTick.TickArm(this, (this.leftSide + i + 0.5) * 24.0, 0.0);
            var armAnim: spine.SpineAnimation;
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
        var var421: h2d.col.IPoint;
        if (!mouthSpr2.destroyed && mouthSpr2.lib != null && mouthSpr2.groupName != null && mouthSpr2.frameData != null) {
            var frameData5: FrameData = mouthSpr2.frameData;
            mouthSpr2.rawTile.setPosition(frameData5.x, frameData5.y);
            mouthSpr2.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var421 = new h2d.col.IPoint();
            if (mouthSpr2.pivot.isUsingCoord()) {
                var421.x = -Std.int(mouthSpr2.pivot.coordX + realX5);
                var421.y = -Std.int(mouthSpr2.pivot.coordY + realY5);
            } else {
                if (mouthSpr2.pivot.isUsingFactor()) {
                    var421.x = -Std.int(realWid5 * mouthSpr2.pivot.centerFactorX + realX5);
                    var421.y = -Std.int(realHei5 * mouthSpr2.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = mouthSpr2.rawTile.width;
            var rawTileHeight4: Float = mouthSpr2.rawTile.height;
            var421 = new h2d.col.IPoint();
            if (mouthSpr2.pivot.isUsingCoord()) {
                var421.x = -Std.int(mouthSpr2.pivot.coordX);
                var421.y = -Std.int(mouthSpr2.pivot.coordY);
            } else {
                if (mouthSpr2.pivot.isUsingFactor()) {
                    var421.x = -Std.int(rawTileWidth4 * mouthSpr2.pivot.centerFactorX);
                    var421.y = -Std.int(rawTileHeight4 * mouthSpr2.pivot.centerFactorY);
                }
            }
        }
        mouthSpr2.rawTile.dx = var421.x;
        mouthSpr2.rawTile.dy = var421.y;
        mouthSpr2.rawTile.innerTex.set_filter(h3d.mat.Data.Filter.Linear);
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
        super.enableOutline();
        if (this.eyeSocketSpr != null) {
            var curPage: Int = (this.eyeSocketSpr.frameData != null ? this.eyeSocketSpr.frameData.page : 0);
            var curTex: h3d.mat.Texture = this.eyeSocketSpr.lib.pages[curPage].innerTex;
            var outline: Outline = new Outline(curTex, this.outlineColor);
            (cast this.eyeSocketSpr.addShader(outline) : Outline);
        }
        if (this.blinkSocketSpr != null) {
            var curPage: Int = (this.blinkSocketSpr.frameData != null ? this.blinkSocketSpr.frameData.page : 0);
            var curTex: h3d.mat.Texture = this.blinkSocketSpr.lib.pages[curPage].innerTex;
            var outline1: Outline = new Outline(curTex, this.outlineColor);
            (cast this.blinkSocketSpr.addShader(outline1) : Outline);
        }
        if (this.hitSocketSpr != null) {
            var curPage: Int = (this.hitSocketSpr.frameData != null ? this.hitSocketSpr.frameData.page : 0);
            var curTex: h3d.mat.Texture = this.hitSocketSpr.lib.pages[curPage].innerTex;
            var outline1: Outline = new Outline(curTex, this.outlineColor);
            (cast this.hitSocketSpr.addShader(outline1) : Outline);
        }
        if (this.backSpr != null) {
            var curPage: Int = (this.backSpr.frameData != null ? this.backSpr.frameData.page : 0);
            var curTex: h3d.mat.Texture = this.backSpr.lib.pages[curPage].innerTex;
            var outline1: Outline = new Outline(curTex, this.outlineColor);
            (cast this.backSpr.addShader(outline1) : Outline);
        }
    }

    public override function disableOutline(): Void {
        super.disableOutline();
        var outline: Outline;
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
        super.setOutlineColor(color);
        var outline: Outline;
        if (this.eyeSocketSpr != null) {
            outline = (cast this.eyeSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.blinkSocketSpr != null) {
            outline = (cast this.blinkSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.hitSocketSpr != null) {
            outline = (cast this.hitSocketSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
        if (this.backSpr != null) {
            outline = (cast this.backSpr.getShader(Outline) : Outline);
            if (outline != null) {
                outline.color = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
            }
        }
    }

    public function breathIn(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.breathRatio;
        }, function(_setV: Dynamic): Void {
            this.breathRatio = cast(_setV, Float);
        }, null, -1.0, TType.TEase, cast 2000);
        this.breathTween = _tween.end(this.breathOut);
    }

    public function breathOut(): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.breathRatio;
        }, function(_setV: Dynamic): Void {
            this.breathRatio = cast(_setV, Float);
        }, null, 1.0, TType.TEase, cast 2000);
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
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "craycrayEyes":
                this.breathIn();
            case "harvest":
                this.leftArm.stopAnnounce();
                this.rightArm.stopAnnounce();
                this.leftArm.anim.state.setAnimationByName(0, "idle", true);
                this.rightArm.anim.state.setAnimationByName(0, "idle", true);
            case "blinkSocket", "hitSocket":
                this.hitSocketSpr.set_visible(false);
                this.blinkSocketSpr.set_visible(false);
                var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
                socketEye2.sprBack.visible = socketEye2.sprIris.visible = true;
                this.eyeSocketSpr.set_visible(true);
        }
    }

    public override function onScream(): Void {
        super.onScream();
        if (super.isReady()) {
            return;
        }
        var var5: LevelMap;
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.map;
        }
        this.lastWaterY = var5.getWaterSurfaceY(this.cx, this.cy);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1803550720, 2.0 * this.cd.baseFps, false);
        this._level.lAudio.playEvent(hxd.Res.load(this.changePosInf.sfxRelease).toSound(), null, null, null);
        this.delayer.addS(null, function(): Tween {
            return this.tw.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 410.0, TType.TElasticEnd, 400.0);
        }, 0.1);
        this.delayer.addS(null, function() {
            this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
        }, 0.2);
        var blinkT: Float = 0.7;
        this.delayer.addS(null, function(): Bool {
            var arg0SocketEye: en.mob.boss.mamaTick.TickEye = this.socketEye;
            arg0SocketEye.sprBack.visible = arg0SocketEye.sprIris.visible = false;
            this.eyeSocketSpr.set_visible(false);
            return this.blinkSocketSpr.set_visible(true);
        }, blinkT);
        this.delayer.addS(null, function(): Bool {
            this.hitSocketSpr.set_visible(false);
            this.blinkSocketSpr.set_visible(false);
            var arg0SocketEye: en.mob.boss.mamaTick.TickEye = this.socketEye;
            arg0SocketEye.sprBack.visible = arg0SocketEye.sprIris.visible = true;
            return this.eyeSocketSpr.set_visible(true);
        }, blinkT + 0.1);
        this.delayer.addS(null, function() {
            this.tw.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 610.0, TType.TElasticStart, 500.0);
            this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
        }, 1.3);
        this.delayer.addS(null, function(): Event {
            return this._level.lAudio.playEvent(this.changePosSfx, null, null, null);
        }, 1.5);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, null);
        var gameHero: en.Hero = this._level.game.hero;
        var dist: Float;
        if (gameHero == null) {
            dist = 99999.0;
        } else {
            var dist2: Float;
            if (gameHero == null) {
                dist2 = 99999.0;
            } else {
                var k: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var dy: Float = this.cy + this.yr - k * this.hei - (gameHero.cy + gameHero.yr - k * gameHero.hei);
                dist2 = dx * dx + dy * dy;
            }
            dist = Math.sqrt(dist2);
        }
        if (dist <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            gameHero3.bump((gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            gc.cm.__add(() -> e.open(), 0, null);
        }
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(() -> this._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
        }, 0, null);
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void {
                this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }, 1600, null);
        }, 0, null);
        gc.cm.__add(function(): Void {

        }, 500, null);
        gc.cm.__add(function(): Void {
            this.kill();
        }, 0, null);
        gc.cm.__add(function(): Void {
            gc.destroyed = true;
        }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        for (g in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21430) : Array<en.gr.EnemyPoisonGrenade>)) {
            g.destroy();
        }
        var out: Bool = this.isOnSide;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1805647872);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1807745024);
        this._level.fx.heavyMobDeath(this, 6785688);
        var var33: Array<Int> = [5063016];
        var var84: Null<Float> = (out ? cast 2 : cast 1);
        en.BodyPart.fromEntity(this, var33, 2.0, var84, null, null, null, null, null);
        var var97: Array<Int> = [6898107];
        var var101: Null<Float> = (out ? cast 2 : cast 1);
        en.BodyPart.fromEntity(this, var97, 2.0, var101, null, null, null, null, null);
        if (out) {
            var var118: Array<Int> = [5063016];
            var var122: Null<Float> = (out ? cast 2 : cast 1);
            en.BodyPart.fromEntity(this, var118, 2.0, var122, null, null, null, null, null);
            var var139: Array<Int> = [6898107];
            var var143: Null<Float> = (out ? cast 2 : cast 1);
            en.BodyPart.fromEntity(this, var139, 2.0, var143, null, null, null, null, null);
        }
        Boot.ME.slowMo(1.5, 0.35, true, null);
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        heroCd._setF(1809842176, this._level.game.hero.cd.baseFps, false);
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
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
    }

    public override function behaviourAi(): Void {
        if (this.bossRushModifiers.furiesOnEveryPhase && this.furiesAtk.length > 0) {
            var nextFury: tool.skill.OldMobSkill = this.rseed.arrayPick((cast this.furiesAtk : Array<Dynamic>));
            if (nextFury.canUse()) {
                nextFury.prepare(null);
            }
        }
    }

    @:analyzer(ignore)
    public override function fixedUpdate(): Void {
        var harvestInf2: Rows.MobSkillRow;
        var harvestInfProps: Rows.MobSkillRowProps;
        var harvestInf3: Rows.MobSkillRow;
        var harvestInf4: Rows.MobSkillRow;
        var harvestInfProps2: Rows.MobSkillRowProps;
        if (this.isEmerged) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var dist: Float;
            if (hero2 == null) {
                dist = 99999.0;
            } else {
                var var55: Float;
                if (hero2 == null) {
                    var55 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var var60: Float = this.cx + this.xr - (hero2.cx + hero2.xr);
                    var var73: Float = this.cy + this.yr - rpHalf * this.hei - (hero2.cy + hero2.yr - rpHalf * hero2.hei);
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
            var var10: Float;
            if (!super.moveBlocked()) {
                var var83: Float = (this.cx + this.xr) * 24.0;
                var x = (this.cx + this.xr) * 24.0 + this.dir * cast(this.harvestInf.props.distance, Float) * 24.0 / cast(this.harvestInf.props.duration, Float) / 30.0 * super.getMoveSpeedMul();
                this.cx = Std.int(x / 24.0);
                this.xr = (x - this.cx * 24) / 24.0;
                this.lastSprX = (this.cx + this.xr) * 24.0;
                var leftArm2: en.mob.boss.mamaTick.TickArm = this.leftArm;
                leftArm2.rx += (this.cx + this.xr) * 24.0 - var83;
                var rightArm2: en.mob.boss.mamaTick.TickArm = this.rightArm;
                rightArm2.rx += (this.cx + this.xr) * 24.0 - var83;
                for (arm in this.furyArms) {
                    arm.rx += (this.cx + this.xr) * 24.0 - var83;
                }
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var130: tool.Team = this._team;
                e = var130.opponentsIterator.reset(var130);
            }
            while (e.hasNext()) {
                var e1: Entity = e.next();
                var harvestArea2: tool.Area = this.harvestArea;
                var var137: Bool;
                if (e1.life <= 0 || e1.destroyed) {
                    var137 = false;
                } else {
                    if (e1.useRectHitbox) {
                        if (harvestArea2.isCircle) {
                            var rpHit0Var17: Float;
                            if (harvestArea2.relativeTo == null) {
                                rpHit0Var17 = harvestArea2.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = harvestArea2.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var64 = harvestArea2.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = harvestArea2.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var95 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = harvestArea2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = harvestArea2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var153 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = harvestArea2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = harvestArea2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                var137 = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + harvestArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var137 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (harvestArea2.relativeTo == null) {
                                rpHit0Var215 = harvestArea2.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = harvestArea2.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - harvestArea2.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var241 = harvestArea2.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = harvestArea2.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + harvestArea2.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var268 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = harvestArea2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = harvestArea2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - harvestArea2.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var323 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = harvestArea2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = harvestArea2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                var137 = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + harvestArea2.heiPx * 0.5;
                            } else {
                                var137 = false;
                            }
                        }
                    } else {
                        if (harvestArea2.isCircle) {
                            var rpHit0Var16: Float;
                            if (harvestArea2.relativeTo == null) {
                                rpHit0Var16 = harvestArea2.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = harvestArea2.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (harvestArea2.relativeTo == null) {
                                rpHit0Var396 = harvestArea2.y;
                            } else {
                                if (harvestArea2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = harvestArea2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = harvestArea2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + harvestArea2.y;
                                }
                            }
                            var rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                            var rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var137 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (harvestArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (harvestArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (harvestArea2.relativeTo == null) {
                                rpHit0Var476 = harvestArea2.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = harvestArea2.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - harvestArea2.widPx * 0.5 - e1.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var506 = harvestArea2.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = harvestArea2.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + harvestArea2.x * harvestArea2.relativeTo.dir;
                                }
                                rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + harvestArea2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var537 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = harvestArea2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = harvestArea2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - harvestArea2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (harvestArea2.relativeTo == null) {
                                    rpHit0Var595 = harvestArea2.y;
                                } else {
                                    if (harvestArea2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = harvestArea2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - harvestArea2.relativeTo.hei * 0.5 + harvestArea2.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = harvestArea2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + harvestArea2.y;
                                    }
                                }
                                var137 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + harvestArea2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var137 = false;
                            }
                        }
                    }
                }
                var var669: Bool;
                if (var137) {
                    var e1Cd2: tool.Cooldown = e1.cd;
                    harvestInf2 = this.harvestInf;
                    harvestInfProps = harvestInf2.props;
                    var tick2: Null<Float> = harvestInfProps.tick;
                    var var645: Float = cast(tick2, Float) * e1.cd.baseFps;
                        var var10: Float;
                    var var649: Bool;
                    if (e1Cd2.fastCheck.exists(1816133632)) {
                        var649 = true;
                    } else {
                        var10 = Math.ffloor(var645 * 1000.0) / 1000.0;
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = e1Cd2.fastCheck;
                        var get2: tool.Cooldown.ToolCdInst = fastCheck3.get(1816133632);
                        if (!(get2 != null && var10 < get2.frames && false)) {
                            if (var10 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var10;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1816133632, var10);
                                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = e1Cd2.fastCheck;
                                    fastCheck4.set(1816133632, cdInst);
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
                    var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, harvestInf3.power, null);
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess()) {
                        e1.cancelVelocities();
                        harvestInf4 = this.harvestInf;
                        harvestInfProps2 = harvestInf4.props;
                        var bump2: Null<Float> = harvestInfProps2.bump;
                        var var680: Float = cast(bump2, Float) * this.dir;
                        var var734 = if (e1._level != null && (e1._level == null ? null : e1._level.map) != null){
                                if (!(({ var var684: LevelMap;
                                if (e1._level == null) {
                                    var684 = null;
                                } else {
                                    var684 = e1._level.map;
                                }
                                var e1Cx10: Int = e1.cx;
                                var e1Cy13: Int = e1.cy;
                                var var689: Int = e1Cy13 + 1;
                                var var702: Bool;
                                if (e1Cx10 >= 0 && e1Cx10 < var684.wid && var689 >= 0 && var689 < var684.hei) {
                                    var702 = var684.collisions[e1Cx10 + var689 * var684.wid] & 1 != 0;
                                } else {
                                    var702 = true;
                                }
                                var702; }) && e1.yr >= (e1._level == null ? null : e1._level.map).getGroundYr(e1.cx, e1.cy, e1.xr, e1.yr) && e1.dy == 0.0)) { if (!e1.ignoreSlopes && Math.abs(e1.dy) < 0.1) { var var716 = (e1._level == null ? null : e1._level.map); var var718 = e1.cx; var var719 = e1.cy; var718 >= 0 && var718 < var716.wid && var719 >= 0 && var719 < var716.hei && var716.collisions[var718 + var719 * var716.wid] & 512 != 0; } else { false; } } else { true; }
                        } else {
                            false;
                        };
                        e1.bump(var680, (var734 ? -0.2 : 0.0), null);
                    }
                }
            }
        }
        super.fixedUpdate();
        if (!super.isReady()) {
            var hero3: en.Hero = pr.Game.ME.hero;
            var var740: Int;
            if (hero3 == null) {
                var740 = this.dir;
            } else {
                var740 = ((this.cx + this.xr) * 24.0 > (hero3.cx + hero3.xr) * 24.0 ? -1 : 1);
            }
            var var754: Int = (var740 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var754) {
                this.onDirChange(var754);
            }
            @:bypassAccessor this.dir = var754;
        }
        if (this.isOnSide) {
            var var759: Int = (curDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var759) {
                this.onDirChange(var759);
            }
            @:bypassAccessor this.dir = var759;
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
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.x = (this.cx + this.xr) * 24.0 + this.sprOffsetX;
        spr2.y = (this.cy + this.yr) * 24.0 + this.sprOffsetY;
        var spr3: HSprite = this.spr;
        spr3.scaleX = this.dir * (1.0 + this.breathRatio * 0.02);
        if (this.isOnSide) {
            var spr4: HSprite = this.spr;
            spr4.scaleY = 1.0 + this.breathRatio * 0.02;
        } else {
            if (this.eyeSocketSpr.visible) {
                var eyeSocketSpr2: HSprite;
                eyeSocketSpr2 = this.eyeSocketSpr;
                eyeSocketSpr2.y = -345.0 + this.breathRatio * 24.0 * 0.1;
                this.socketEye.y = -79.0 + this.breathRatio * 24.0 * 0.1;
            }
        }
        var frontSpr2: HSprite = this.frontSpr;
        var var16: h2d.col.IPoint;
        if (!frontSpr2.destroyed && frontSpr2.lib != null && frontSpr2.groupName != null && frontSpr2.frameData != null) {
            var frameData2: FrameData = frontSpr2.frameData;
            frontSpr2.rawTile.setPosition(frameData2.x, frameData2.y);
            frontSpr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var16 = new h2d.col.IPoint();
            var owner1584 = frontSpr2.pivot;
            if (!owner1584.isUndefined && !owner1584.usingFactor) {
                var16.x = -Std.int(frontSpr2.pivot.coordX + realX2);
                var16.y = -Std.int(frontSpr2.pivot.coordY + realY2);
            } else {
                var piv1: SpritePivot = frontSpr2.pivot;
                if (!piv1.isUndefined && piv1.usingFactor) {
                    var16.x = -Std.int(realWid2 * frontSpr2.pivot.centerFactorX + realX2);
                    var16.y = -Std.int(realHei2 * frontSpr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var tileW2: Float = frontSpr2.rawTile.width;
            var tileH2: Float = frontSpr2.rawTile.height;
            var16 = new h2d.col.IPoint();
            var piv2: SpritePivot = frontSpr2.pivot;
            if (!piv2.isUndefined && !piv2.usingFactor) {
                var16.x = -Std.int(frontSpr2.pivot.coordX);
                var16.y = -Std.int(frontSpr2.pivot.coordY);
            } else {
                var piv3: SpritePivot = frontSpr2.pivot;
                if (!piv3.isUndefined && piv3.usingFactor) {
                    var16.x = -Std.int(tileW2 * frontSpr2.pivot.centerFactorX);
                    var16.y = -Std.int(tileH2 * frontSpr2.pivot.centerFactorY);
                }
            }
        }
        frontSpr2.rawTile.dx = var16.x;
        frontSpr2.rawTile.dy = var16.y;
        var baseX: Float = -frontSpr2.rawTile.width * this.spr.pivot.centerFactorX;
        var frontSpr3: HSprite = this.frontSpr;
        var var195: h2d.col.IPoint;
        if (!frontSpr3.destroyed && frontSpr3.lib != null && frontSpr3.groupName != null && frontSpr3.frameData != null) {
            var frameData3: FrameData = frontSpr3.frameData;
            frontSpr3.rawTile.setPosition(frameData3.x, frameData3.y);
            frontSpr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var195 = new h2d.col.IPoint();
            var owner3458 = frontSpr3.pivot;
            if (!owner3458.isUndefined && !owner3458.usingFactor) {
                var195.x = -Std.int(frontSpr3.pivot.coordX + realX3);
                var195.y = -Std.int(frontSpr3.pivot.coordY + realY3);
            } else {
                var piv4: SpritePivot = frontSpr3.pivot;
                if (!piv4.isUndefined && piv4.usingFactor) {
                    var195.x = -Std.int(realWid3 * frontSpr3.pivot.centerFactorX + realX3);
                    var195.y = -Std.int(realHei3 * frontSpr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var tileW3: Float = frontSpr3.rawTile.width;
            var tileH3: Float = frontSpr3.rawTile.height;
            var195 = new h2d.col.IPoint();
            var piv5: SpritePivot = frontSpr3.pivot;
            if (!piv5.isUndefined && !piv5.usingFactor) {
                var195.x = -Std.int(frontSpr3.pivot.coordX);
                var195.y = -Std.int(frontSpr3.pivot.coordY);
            } else {
                var piv6: SpritePivot = frontSpr3.pivot;
                if (!piv6.isUndefined && piv6.usingFactor) {
                    var195.x = -Std.int(tileW3 * frontSpr3.pivot.centerFactorX);
                    var195.y = -Std.int(tileH3 * frontSpr3.pivot.centerFactorY);
                }
            }
        }
        frontSpr3.rawTile.dx = var195.x;
        frontSpr3.rawTile.dy = var195.y;
        var baseY: Float = -frontSpr3.rawTile.height * this.spr.pivot.centerFactorY;
        var eyeSB2: h2d.SpriteBatch = this.eyeSB;
        eyeSB2.x = baseX;
        eyeSB2.y = baseY;
        for (eye in this.eyes) {
            eye.target = ((this.cd.fastCheck.exists(1803550720) ? null : this.aTarget));
            eye.postUpdate((this.cx + this.xr) * 24.0 + this.sprOffsetX + baseX * this.dir, (this.cy + this.yr) * 24.0 + this.sprOffsetY + baseY);
        }
        this.leftArm.update();
        this.rightArm.update();
        for (arm in this.furyArms) {
            arm.update();
        }
        this.socketEye.target = (((!super.isReady() && !this.cd.fastCheck.exists(1803550720)) ? pr.Game.ME.hero : this.aTarget));
        this.socketEye.postUpdate((this.cx + this.xr) * 24.0 + this.sprOffsetX + baseX * this.dir, (this.cy + this.yr) * 24.0 + this.sprOffsetY + baseY);
        if (super.hasOldSkill("change position") && super.getOldSkill("change position").coolDownF > 0.0 && !this.cd.fastCheck.exists(1805647872) && !this.cd.fastCheck.exists(1818230784) && !this.cd._hasSetF(1807745024, 0.1 * this.cd.baseFps, false)) {
            var socketEye3: en.mob.boss.mamaTick.TickEye = this.socketEye;
            socketEye3.sprBack.visible = socketEye3.sprIris.visible = false;
            this.eyeSocketSpr.set_visible(false);
            this.blinkSocketSpr.set_visible(true);
            var cdA: tool.Cooldown = this.cd;
            var cdB: tool.Cooldown = this.cd;
            cdA._setF(1818230784, (3.0 + Math.random() * 3.0) * cdB.baseFps, false);
        }
    }

    public override function onBossLevelUp(): Void {
        super.onBossLevelUp();
        this.furryDone = false;
        var bossLevel2: Int = this.bossLevel;
        switch (bossLevel2) {
            case 2:
                this._level.lAudio.playEvent(this.changePosSfx, null, null, null);
                this.submerge(this.changePosInf.charge);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(169869312, 99999.0 * this.cd.baseFps, false);
            case 3:
                var var47: Int = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var47) {
                    this.onDirChange(var47);
                }
                @:bypassAccessor this.dir = var47;
                this.goToSide();
                super.getOldSkill("change side").startCooldown(null);
            case 4:
                this._level.lAudio.playEvent(this.changeSideSfx, null, null, null);
                this.submerge(this.changeSideInf.charge);
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(169869312, 99999.0 * this.cd.baseFps, false);
            case 5:
                var var93: Int = (-this.dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var93) {
                    this.onDirChange(var93);
                }
                @:bypassAccessor this.dir = var93;
                this.goToSide();
                super.getOldSkill("change side").startCooldown(null);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (!super.isReady()) {
            if (!Std.is(a.source, en.Hero)) {
                return;
            }
            new EnterRoomBoss((cast a.source : en.Hero));
            this.isEmerged = false;
        }
        super.onDamage(a);
        if (a.dmgType == DamageType.Physical && super.hasOldSkill("change position") && super.getOldSkill("change position").coolDownF > 0.0 && !this.cd._hasSetF(1805647872, 0.5 * this.cd.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(1807745024);
            var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
            socketEye2.sprBack.visible = socketEye2.sprIris.visible = false;
            this.eyeSocketSpr.set_visible(false);
            this.blinkSocketSpr.set_visible(false);
            this.hitSocketSpr.set_visible(true);
        } else {
            if (a.dmgType == DamageType.Physical && this.isOnSide) {
                if (!this.cd._hasSetF(1803550720, 0.2 * this.cd.baseFps, false)) {
                    for (eye in this.eyes) {
                        eye.target = null;
                    }
                }
                this.breathRatio = -1.0;
                this.breathTween.endWithoutCallbacks();
                var tw2: Tweenie;
                tw2 = this.tw;
                

                
                

                

                var _tween: Tween;
                _tween = tw2.create_(function(): Dynamic { return this.breathRatio; }, function(_setV: Dynamic): Void { this.breathRatio = cast(_setV, Float); }, null, 1.0, TType.TEaseIn, 200.0);
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8 && isActive) {
            this.leftArm.stopAnnounce();
            this.rightArm.stopAnnounce();
            this.onInterrupt();
            this.mouthSpr.set_visible(false);
            if (this.cd.fastCheck.exists(1814036480)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1814036480);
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
            var powers: hl.NativeArray<Null<Float>> = new hl.NativeArray<Null<Float>>(1);
            powers[0] = pow_;
            var blinkPow: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(powers);
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return blinkPow[0]; }, function(_setV: Dynamic): Void { blinkPow[0] = _setV; }, null, 0.0, cast(t, Float) * 1000.0);
            var tween: Tween = _tween;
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

    @:analyzer(ignore) public function submerge(t: Float): Void {
        this.isOnSide = false;
        super.set_targetable(false);
        this.cameraTrackingDisabled = true;
        super.lockAiS(t);
        super.setAffectS(5, 99999.0);
        this.hasEntityTouchChecks = false;
        en.loot.Ammo.dropFromEntity(this, null, false);
        if (this.leftArm.anim.visible) {
            this.leftArm.anim.state.setAnimationByName(0, "disappear", false);
        }
        if (this.rightArm.anim.visible) {
            this.rightArm.anim.state.setAnimationByName(0, "disappear", false);
        }
        this.leftArm.stopAnnounce();
        this.rightArm.stopAnnounce();
        for (arm in this.furyArms) {
            if (arm.anim.visible) {
                arm.anim.state.setAnimationByName(0, "disappear", false);
            }
            arm.stopAnnounce();
        }
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 610.0, (t == this.changePosInf.charge ? TType.TElasticStart : TType.TEaseOut), t * 1000.0);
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
        super.lockAiS(t);
        this.hasEntityTouchChecks = true;
        super.set_targetable(true);
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.sprOffsetY;
        }, function(_setV: Dynamic): Void {
            this.sprOffsetY = cast(_setV, Float);
        }, null, target, (target == 410.0 ? TType.TElasticEnd : TType.TEaseOut), t * 1000.0);
        var var18: (Void -> Bool) = function(): Bool {
        this.removeAllAffects(5);
        this.cameraTrackingDisabled = false;
        return false;
    };
        var var19: (Void -> Void);
        var19 = var18;
        _tween.end(var19);
    }

    public function initSkillsInf(): Void {
        this.impaleInf = super.getOldSkillInfos("impale");
        var var3: Array<Rows.MobSkillRow> = ([] : Array<Rows.MobSkillRow>);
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
        super.initSkills();
        if (this.furies == null || this.furies.length == 0) {
            this.furies = [this.initPyramidFury, this.initReversePyramidFury, this.initLeftWaveFury, this.initRightWaveFury];
        }
        this.furiesAtk = ([] : Array<tool.skill.OldMobSkill>);
        var bossLevel2: Int = this.bossLevel;
        var initFury: (Void -> Void);
        switch (bossLevel2) {
            case 1:
                this.initChangePosition();
                this.initImpale();
                if (this.bossRushModifiers.furiesOnEveryPhase) {
                    var var42: Int;
                    var42 = 0;
                    var furies3: Array<(Void -> Void)>;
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
                    var var54: Int;
                    var54 = 0;
                    var furies4: Array<(Void -> Void)>;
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
                    var var36: Int;
                    var36 = 0;
                    var furies2: Array<(Void -> Void)>;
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
        atk.dynOnChargeStart = function(): Void {
            var var2: en.mob.boss.MamaTick = this;
            var2.submerge(((this.isOnSide ? this.changeSideInf.charge : this.changePosInf.charge)));
            this.delayer.addS(null, () -> this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY), 0.4);
            atk.playChargeSfx(null, null);
        };
        atk.dynOnChargeComplete = function(): Void {
            this.hei = 48.0;
            this.radius = 24.0;
            this.eyeSocketSpr.set_visible(true);
            this.blinkSocketSpr.set_visible(false);
            this.hitSocketSpr.set_visible(false);
            var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
            socketEye2.sprBack.visible = socketEye2.sprIris.visible = true;
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(1818230784, (1.0 + Math.random() * 4.0) * cd3.baseFps, false);
            var eyeSocketSpr2: HSprite = this.eyeSocketSpr;
            eyeSocketSpr2.y = -345.0;
            this.socketEye.y = -92.0;
            this.sprOffsetX = 0.0;
            this.sprOffsetY = 610.0;
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast (this.battleground) : Array<Dynamic>));
            for (var23 in 0...dh.elementsCount) {
                if (!dh.all[var23].out) {
                    var item2: Int;
                    item2 = cast(dh.all[var23].item, Int);
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    if (item2 == gameHero.cx) {
                        dh.all[var23].out = true;
                    }
                }
            }
            for (var124 in 0...dh.elementsCount) {
                var var33: Bool;
                if (!dh.all[var124].out) {
                    var var136: Float;
                    var136 = this.cx + this.xr;
                    var var146: Float;
                    var146 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var var156: Float;
                    var156 = cast(dh.all[var124].item, Int) + 0.5;
                    var var160: Float;
                    var160 = this.cy + 0.5;
                    var33 = Math.sqrt((var136 - var156) * (var136 - var156) + (var146 - var160) * (var146 - var160)) <= 3.0;
                } else {
                    var33 = false;
                }
                if (var33) {
                    dh.all[var124].out = true;
                }
            }
            for (var176 in 0...dh.elementsCount) {
                var var225: Bool;
                if (!dh.all[var176].out) {
                    var gameHero2: en.Hero;
                    gameHero2 = this._level.game.hero;
                    var var190: Float;
                    var190 = gameHero2.cx + gameHero2.xr;
                    var var198: Float;
                    var198 = gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei;
                    var var208: Float;
                    var208 = cast(dh.all[var176].item, Int) + 0.5;
                    var var215: Float;
                    var215 = this._level.game.hero.cy + 0.5;
                    var225 = Math.sqrt((var190 - var208) * (var190 - var208) + (var198 - var215) * (var198 - var215)) <= 3.0;
                } else {
                    var225 = false;
                }
                if (var225) {
                    dh.all[var176].out = true;
                }
            }
            var best: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getRemainingRandom(this.rseed.random);
            if (best != null) {
                this.setPosCase(cast(best, Int), this.cy, null, null);
                this.delayer.addS(null, () -> this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY), 0.4);
                this.leftArm.anim.set_visible(false);
                this.rightArm.anim.set_visible(false);
                for (arm in this.furyArms) {
                    arm.anim.set_visible(false);
                }
                this.emerge(this.changePosInf.charge, 410.0);
                atk.playReleaseSfx(null, null);
            }
        };
    }

    @:analyzer(ignore) public function goToSide(): Void {
        var side: Int = this.dir;
        this.hei = 144.0;
        this.radius = 48.0;
        this.eyeSocketSpr.set_visible(false);
        this.blinkSocketSpr.set_visible(false);
        this.hitSocketSpr.set_visible(false);
        var socketEye2: en.mob.boss.mamaTick.TickEye = this.socketEye;
        socketEye2.sprBack.visible = socketEye2.sprIris.visible = false;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1807745024);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(1805647872);
        var var110: Int = (-side >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var110) {
            this.onDirChange(var110);
        }
        @:bypassAccessor this.dir = var110;
        var var114: Int = (side == 1 ? this.rightSide : this.leftSide);
        super.setPosCase(var114, this.cy, null, null);
        this.sprOffsetX = -this.dir * 96.0;
        this.sprOffsetY = 610.0;
        this.leftArm.anim.set_visible(true);
        this.leftArm.anim.state.setAnimationByName(0, "appear", false);
        this.leftArm.rx = this.spr.x + this.dir * 2 * 24;
        this.leftArm.ry = 0.0;
        this.rightArm.rx = this.spr.x + this.dir * 4 * 24;
        this.rightArm.ry = 24.0;
        this.delayer.addS(null, function() {
        this.rightArm.anim.set_visible(true);
        this.rightArm.anim.state.setAnimationByName(0, "appear", false);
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
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null);
        var offset: Float = 0.2;
        var width: Int = 10;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return offset; }, function(_setV: Dynamic): Void { offset = cast(_setV, Float); }, null, 1.0, TType.TEaseOut, this.changeSideInf.charge * 0.3 * 1000.0);
        _tween.update(() -> {
        var cd3: Bool;
        if (this.cd._hasSetF(1820327936, 0.2 * this.cd.baseFps, false)) {
            return;
        }
        var curOff: Float = offset * width;
        var x = (side == 1 ? this.rightSide + 4.5 : this.leftSide - 3.5);
        this._level.fx.waterHeavyHit(x * 24.0, this.lastWaterY, false);
        this._level.fx.landDirt(x * 24.0, this.lastWaterY);
        for (i in 1...Math.floor(curOff)) {
            this.delayer.addS(null, function(): Void {
            this._level.fx.waterHeavyHit((x + i) * 24.0, this.lastWaterY, false);
            this._level.fx.waterHeavyHit((x - i) * 24.0, this.lastWaterY, false);
            this._level.fx.landDirt((x + i) * 24.0, this.lastWaterY);
            this._level.fx.landDirt((x - i) * 24.0, this.lastWaterY);
        }, i * 0.1);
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
            this.submerge(this.hasOldSkill("change position") && this.getOldSkill("change position").coolDownF > 0.0 ? this.changePosInf.charge : this.changeSideInf.charge);
            this._level.viewport.shakeS(0.0, 1.5, this.changeSideInf.charge);
            if (this.hasOldSkill("change position") && this.getOldSkill("change position").coolDownF > 0.0) {
                return;
            }
            var x: Float = (this.dir == 1 ? this.cx - 3.5 : this.cx + 4.5) * 24.0;
            this._level.fx.waterHeavyHit(x, this.lastWaterY, false);
            this._level.fx.landDirt(x, this.lastWaterY);
            for (i in 1...9) {
                this._level.fx.waterHeavyHit(x + i * 24, this.lastWaterY, false);
                this._level.fx.waterHeavyHit(x - i * 24, this.lastWaterY, false);
                this._level.fx.landDirt(x + i * 24, this.lastWaterY);
                this._level.fx.landDirt(x - i * 24, this.lastWaterY);
            }
            atk.playChargeSfx(null, null);
        };
        atk.dynOnChargeComplete = function(): Void { this.goToSide(); };
    }

    public function onInterrupt(): Void {
        this.leftArm.anim.state.setAnimationByName(0, "idle", true);
        this.rightArm.anim.state.setAnimationByName(0, "idle", true);
    }

    public function impale(arm: en.mob.boss.mamaTick.TickArm, x: Float): Void {
        var area: tool.Area = new tool.Area(36.0, cast(this.impaleInf.props.height, Float) * 24.0);
        var y: Float = (this.cy + this.yr) * 24.0 - cast(this.impaleInf.props.height, Float) * 0.5 * 24.0;
        area.setAbsolutePos(x, y);
        arm.rx = x;
        arm.anim.set_visible(true);
        arm.anim.state.setAnimationByName(0, "atk1", false);
        this._level.fx.waterHeavyHit(x, this.lastWaterY);
        this._level.fx.landDirt(x, this.lastWaterY);
        var fx2: Fx = this._level.fx;
        var lDisp2: LevelDisp = this._level.lDisp;
        fx2.playMamaAnim(Std.downcast(lDisp2, SwampHeart).mTickVfxTop, "fxMamaTickAtk1", x, this.lastWaterY + (cast(this.impaleInf.props.height, Float) - 2.5) * 24.0, this.dir, 0.7, null);
        this._level.viewport.shakeS(0.0, 0.6, 0.3);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var366: tool.Team = this._team;
            e = var366.opponentsIterator.reset(var366);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var374: Bool = area.hits(e1);
            if (var374) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.impaleInf.power, null);
                atk.addTag(14);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        var oldSkill: OldSkill = super.getOldSkill("impale");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "impale";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null);
    }

    public function initImpale(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.impaleInf);
        var x: Array<Float> = (untyped [0.0]);
        var area: tool.Area = new tool.Area(this.battleZone.width * 24, cast 144);
        area.setAbsolutePos((this.bossRoom.x + this.battleZone.cx) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - 72.0);
        atk.areas.push(area);
        atk.dynOnChargeStart = function(): Void {
        x[0] = this._level.game.hero.cx;
        var heroDx: Float = this._level.game.hero.dx;
        var propsX: Float = cast(this.impaleInf.props.x, Float);
        x[0] += (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX);
        if ((x[0] : Float) >= this.battleZone.cx + this.battleZone.width + this.bossRoom.x) {
            x[0] = (this.battleZone.cx + this.battleZone.width + this.bossRoom.x) - 1;
        } else {
            if ((x[0] : Float) <= this.bossRoom.x + this.battleZone.cx) {
                x[0] = (this.bossRoom.x + this.battleZone.cx) + 1;
            }
        }
        x[0] = (x[0] + 0.5) * 24.0;
        atk.playChargeSfx(null, null);
    };
        atk.dynOnCharging = function(__lam0: Float): Void {
                if (!this.cd._hasSetF(1822425088, 0.2 * this.cd.baseFps, false)) {
                    this._level.fx.waterHeavyHit(x[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), this.lastWaterY);
                    this._level.fx.landDirt(x[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), this.lastWaterY);
                }
                if (this.bossLevel >= 5) {
                    this.delayer.addS(null, function() {
                if (!this.cd._hasSetF(1824522240, 0.1 * this.cd.baseFps, false)) {
                    var heroDx: Float = this._level.game.hero.dx;
                    this._level.fx.waterSmallHit(x[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(cast(this.impaleInf.props.x, Float)) * 24 + Math.random() * 24.0 * (Std.random(2) * 2 - 1), this.lastWaterY);
                }
            }, 0.5);
                }
        };
        atk.dynOnAnnounce = function(): Void {
                this._level.fx.attackAnnounceFree(x[0], (this.cy + this.yr) * 24.0, null);
                if (this.bossLevel >= 5) {
                    this.delayer.addS(null, function() {
                var heroDx: Float = this._level.game.hero.dx;
                this._level.fx.attackAnnounceFree(x[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(cast(this.impaleInf.props.x, Float)) * 24, (this.cy + this.yr) * 24.0, null);
            }, 0.5);
                }
        };
        atk.dynOnChargeComplete = function(): Void {
                this.impale(this.leftArm, x[0]);
                if (this.bossLevel >= 5) {
                    this.delayer.addS(null, function() {
                var leftArm2: en.mob.boss.mamaTick.TickArm = this.leftArm;
                var heroDx: Float = this._level.game.hero.dx;
                this.impale(leftArm2, (x[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(cast(this.impaleInf.props.x, Float)) * 24));
            }, 0.5);
                }
        };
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
        atk.dynOnChargeStart = function(): Void {
        var furyArmsLength: Int = this.furyArms.length;
        for (i in 0...furyArmsLength) {
            this.delayer.addS("furyFx", () -> atk.playChargeSfx(null, null), delays[i]);
        }
    };
        atk.dynOnCharging = (this_) -> {
        if (!this.cd._hasSetF(1822425088, 0.2 * this.cd.baseFps, false)) {
            for (i in 0...this.furyArms.length) {
                this.delayer.addS("furyFx", () -> this._level.fx.waterHeavyHit(this.furyArms[i].rx, this.lastWaterY), delays[i]);
            }
        }
        return;
    };
        atk.dynOnAnnounce = () -> {
        for (i in 0...this.furyArms.length) {
            this.delayer.addS("furyFx", () -> this._level.fx.attackAnnounceFree(this.furyArms[i].rx, this.lastWaterY, null), delays[i]);
        }
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
        this.furryDone = true;
        this.delayer.addS(null, function() {
        this.cd._unsetK(169869312);
        this.cd._setF(1065353216, cast(this.impaleInf.props.effectCD, Float) * this.cd.baseFps, false);
        if (this.bossRushModifiers.furiesOnEveryPhase && this.bossLevel % 2 == 1) {
            this.furryDone = false;
        }
    }, duration);
        for (i in 0...this.furyArms.length) {
            this.delayer.addS(null, () -> this.impale(this.furyArms[i], this.furyArms[i].rx), delays[i]);
        }
    };
        atk.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("furyFx"); };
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
        @:bypassAccessor this.dir = 1;
        return 1;
    };
        var var17: (Void -> Void);
        var17 = var16;
        atk.dynOnChargeStart = var17;
        this.furiesAtk.push(atk);
    }

    public function initRightWaveFury(): Void {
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
        @:bypassAccessor this.dir = -1;
        return -1;
    };
        var var18: (Void -> Void);
        var18 = var17;
        atk.dynOnChargeStart = var18;
        this.furiesAtk.push(atk);
    }

    public function initRandomFury(): Void {
        var duration: Float = 5.0;
        var var3: Array<Float> = ([] : Array<Float>);
        for (i in 0...(this.furyArms.length)) {
            var3.push(i * duration / (this.battleground.length / 2.0 + 1.0));
        }
        var temp: Array<Float> = var3;
        var delays: Array<Float> = ([] : Array<Float>);
        while (temp.length > 0) {
            delays.push(cast (this.rseed.arraySplice((cast temp : Array<Dynamic>)) : Null<Float>));
        }
        this.initFury(duration, delays);
    }

    @:analyzer(ignore) public function initSlash(id: Int, followUp: Int = -1): Void {
        var inf: Rows.MobSkillRow = this.slashInf[id];
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var w: Float = inf.radius * 24.0;
        var h: Float = cast(inf.props.height, Float) * 24.0;
        var area: tool.Area = new tool.Area(this.battleZone.width * 24, cast(inf.props.height, Float) * 24.0);
        area.setAbsolutePos((this.bossRoom.x + this.battleZone.cx) * 24 + area.widPx * 0.5, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float) * 0.5 * 24.0);
        atk.areas.push(area);
        var left: Bool = true;
        atk.dynOnChargeStart = () -> {
        this.lookAt(this.aTarget);
        var var7: en.mob.boss.mamaTick.TickArm;
        if ((this.slashHit : Int) % 2 == 0) {
            var7 = this.leftArm;
        } else {
            var7 = this.rightArm;
        }
        var7.anim.state.setAnimationByName(0, "idleLoadAtk2", false);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnCharging = function(t): Void { this._level.fx.timeKeeperDash((this.cx + this.xr) * 24.0, this.lastWaterY - 12.0, this.battleground.length * 24, this.dir, t, 10178815); };
        atk.dynOnAttackAnim = () -> {
        atk.playReleaseSfx(null, null);
        var arm: en.mob.boss.mamaTick.TickArm;
        if ((this.slashHit : Int) % 2 == 0) {
            arm = this.leftArm;
        } else {
            arm = this.rightArm;
        }
        arm.anim.state.setAnimationByName(0, "atk2", false);
        arm.stopAnnounce();
        var dir3: Int = this.dir;
        var var316: Int;
        if (dir3 > 0) {
            var316 = this.cx - 3;
        } else {
            var316 = this.cx + 3;
        }
        var px: Int = var316 * 24;
        var py: Float = this.lastWaterY - 20.0;
        var fx2: Fx = this._level.fx;
        var p: HParticle = fx2.playMamaAnim(Std.downcast(this._level.lDisp, SwampHeart).mTickVfxTop, "fxMamaTickAtk2", px, py, this.dir, null, null);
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
        var dir2: Int = this.dir;
        var var32: Float;
        if (dir2 > 0) {
            var var8: Float;
            if (area.relativeTo == null) {
                var8 = area.x;
            } else {
                var relativeTo2: Entity = area.relativeTo;
                var8 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
            }
            var32 = var8 - area.widPx * 0.5;
        } else {
            var var36: Float;
            if (area.relativeTo == null) {
                var36 = area.x;
            } else {
                var relativeTo3: Entity = area.relativeTo;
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
        var var2: en.mob.boss.mamaTick.TickArm = ((this.slashHit : Int) % 2 == 0 ? this.leftArm : this.rightArm);
        var2.announce();
    };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        atk.dynOnInterrupt = function(_arg): Void { this.onInterrupt(); };
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 50.0;
    }

    public function spit(cx: Int, cy: Int): Void {
        var g: en.gr.EnemyPoisonGrenade = new en.gr.EnemyPoisonGrenade(this, null);
        g.init();
        g.triggerOnGround = true;
        g.triggerOnTouchOpponent = true;
        g.onTrigger = function(): Void {
        var e: tool.Team.TeamIterator;
        var var84: Float;
        var var28: Bool;
        var var132: Int;
        var var159: Float;
        var var185: Float;
        var var293: Float;
        var var295: Float;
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
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var84 = 99999.0;
                } else {
                    var var92: Float = (g.cx + g.xr) * 24.0;
                    var var104: Float = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var var110: Float = (e1.cx + e1.xr) * 24.0;
                    var var118: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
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
                        var var138: Float = g.cx + g.xr;
                        if ((e1.cx + e1.xr) * 24.0 < var138 * 24.0) {
                            var132 = -1;
                        } else {
                            var132 = 1;
                        }
                    }
                    e1.bump(var132 * 0.3, -0.2, null);
                }
            }
        }
        var spitInfRadius: Float = this.spitInf.radius;
        var spitInfPower: Dynamic = this.spitInf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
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
                            var159 = cast(Std.parseInt("0x" + ((spitInfPower == null ? null : Std.string(spitInfPower))).substr(1, 999)), Int);
                        }
                    } else {
                        var var42: Array<Float> = spitInfPower;
                        if (var42.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var var176: Float = var42[0];
                                if (rangeRng == null) {
                                    var185 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var190: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var190;
                                    var185 = 0.9 + ((Std.int(var190) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var203: Float = var176 * var185;
                                var var216: Float = (Type.typeof(var42[0]) == Type.ValueType.TInt ? Std.int((var203 > 0.0 ? var203 + 0.5 : (var203 < 0.0 ? var203 - 0.5 : 0.0))) : var203);
                                var159 = var216;
                            } else {
                                var159 = var42[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                var159 = (var42[0] + var42[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var234: Float = var42[0];
                                    var rangeUpper: Float = var42[1];
                                    var159 = var234 + Math.random() * (rangeUpper - var234);
                                } else {
                                    var var250: Float = var42[0];
                                    var var258: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var258;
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
                        var var307: Float = g.cx + g.xr - (var21.cx + var21.xr);
                        var var323: Float = g.cy + g.yr - 0.020833333333333332 * g.hei - (var21.cy + var21.yr - 0.020833333333333332 * var21.hei);
                        var295 = var307 * var307 + var323 * var323;
                    }
                    var293 = Math.sqrt(var295);
                }
                if (var293 < spitInfRadius) {
                    var var330: Float = var159 * g.getIntensityFromDist(var21, spitInfRadius);
                    if (var330 <= 0.0) {
                        continue;
                    }
                    var var332: Bool = true;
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
    };
        g.throwUsingFakePhysics(cx, cy);
        var mouthSpr2: HSprite = this.mouthSpr;
        mouthSpr2.posChanged = true;
        @:bypassAccessor mouthSpr2.x -= 10.0;
        var mouthSpr3: HSprite = this.mouthSpr;
        mouthSpr3.posChanged = true;
        @:bypassAccessor mouthSpr3.y += 10.0;
        var delayer2: Delayer = this.delayer;
        var var14: (Void -> Float) = function(): Float {
        var arg0MouthSpr: HSprite = this.mouthSpr;
        arg0MouthSpr.posChanged = true;
        @:bypassAccessor arg0MouthSpr.x += 10.0;
        var arg0MouthSpr2: HSprite = this.mouthSpr;
        arg0MouthSpr2.posChanged = true;
        var var10: Float = arg0MouthSpr2.y - 10.0;
        @:bypassAccessor arg0MouthSpr2.y = var10;
        return var10;
    };
        delayer2.addS(null, var14, cast(this.spitInf.props.delay, Float) - 0.1);
        var oldSkill: OldSkill = super.getOldSkill("spit");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "spit";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null);
    }

    public function initSpit(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.spitInf);
        var wid: Float = (this.battleground.length + 1) * 0.5;
        atk.addFrontRect(wid, 20.0, wid, null, null);
        atk.dynOnChargeStart = function(): Void {
                this.mouthSpr.set_visible(true);
                var mouthSpr3: HSprite = this.mouthSpr;
                mouthSpr3.x = 100.80000000000001;
                var mouthSpr4: HSprite = this.mouthSpr;
                mouthSpr4.y = 200.0;
        
        
        
        
        
                this.tw.create_(function(): Dynamic { return this.mouthSpr.y; }, function(this_: Dynamic) {
                var mouthSpr2: HSprite = this.mouthSpr;
                mouthSpr2.y = cast(this_, Float);
            }, null, 24.0, TType.TElasticEnd, this.spitInf.charge * 1000.0);
                atk.playChargeSfx(null, null);
        };
        atk.dynOnExecute = function(__lam0: Float): Void {
                var count: Null<Int> = this.spitInf.props.count;
                if (this.bossLevel >= 5) count++;
                var dx: Int = Std.int(wid / cast(count, Int));
                for (i in 0...count) {
                    this.delayer.addS(null, function(): Void {
                this.spit(this.cx + this.dir * (dx * i + Std.int(wid)), this.cy);
            }, cast(this.spitInf.props.delay, Float) * i);
                }
                this.mouthSpr.setFrame(1);
                this.delayer.addS(null, function() {
        
        
                this.mouthSpr.setFrame(0);
                var tw2: Tweenie = this.tw;
        
        
        
        
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.mouthSpr.y; }, function(__lam0: Dynamic) {
                var mouthSpr2: HSprite = this.mouthSpr;
                mouthSpr2.y = cast(__lam0, Float);
                }, null, 200.0, TType.TElasticStart, this.spitInf.charge * 1000.0);
                _tween.end(function(): Void { this.mouthSpr.set_visible(false); });
            }, cast(this.spitInf.props.delay, Float) * (cast(count, Int) + 1));
        };
    }

    @:analyzer(ignore)
    public function initDiagonalSlash(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.diagoSlashInf);
        atk.addFrontRect(this.diagoSlashInf.radius,20.0,{var range=this.diagoSlashInf.props.range; range!=null?(cast(range,Int):Float):null;},null,null);
        var originalX: Array<Float> = ([] : Array<Float>);
        var originalY: Array<Float> = ([] : Array<Float>);
        var move:Array<Bool>=[];
        atk.dynOnChargeStart = () -> {
            this.lookAt(this.aTarget);
            var var5: Array<Float> = originalX;
            var5[0] = this.leftArm.rx;
            var var66: Array<Float> = originalY;
            var66[0] = this.leftArm.ry;
            move[0]=true;
            var leftArm2: en.mob.boss.mamaTick.TickArm = this.leftArm;
            leftArm2.ry += cast(this.diagoSlashInf.props.height, Float) * 24.0;
            this.leftArm.anim.state.setAnimationByName(0, "idleLoadAtk3", false);
            atk.playChargeSfx(null, null);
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
            atk.playReleaseSfx(null, null);
            this.leftArm.anim.state.setAnimationByName(0, "atk3", false);
            var px: Float = this.leftArm.rx + this.dir * (cast(this.diagoSlashInf.props.x, Float) + 5.5) * 24.0;
            var py: Float = this.lastWaterY - (cast(this.diagoSlashInf.props.y, Float) - 2.0) * 24.0;
            this._level.fx.playMamaAnim(Std.downcast(this._level.lDisp, SwampHeart).mTickVfxNormal, "fxMamaTickAtk3", px, py, this.dir, 0.7, 1.0);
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
            move[0]=false;
            this.leftArm.announce();
            return;
        };
        atk.dynOnExecute = function(_arg: Float) {
            var fx: Float = this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.x, Float) * 24.0;
            var fy: Float = this.lastWaterY - cast(this.diagoSlashInf.props.y, Float) * 24.0;
            var tx: Float = this.leftArm.rx + this.dir * cast(this.diagoSlashInf.props.distance, Float) * 24.0;
            var ty: Float = this.lastWaterY;
            var e: tool.Team.TeamIterator;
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
                var var76: Float = (var71 - tx) * (var71 - tx) + (fy - ty) * (fy - ty);
                var var83: Float;
                if (var76 == 0.0) {
                    var83 = (var61 - var71) * (var61 - var71) + (var69 - fy) * (var69 - fy);
                } else {
                    var var91: Float = ((var61 - var71) * (tx - var71) + (var69 - fy) * (ty - fy)) / var76;
                    var var93: Float = (var91 < 0.0 ? 0.0 : (var91 > 1.0 ? 1.0 : var91));
                    var var95: Float = var71 + var93 * (tx - var71);
                    var nearY=fy+var93*(ty-fy);            var83 = (var61 - var95) * (var61 - var95) + (var69 - nearY) * (var69 - nearY);
                }
                var d: Float = Math.sqrt(var83);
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
        atk.dynOnChargeComplete = function():Void {
            this.delayer.addS(null, function() {
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_(function(): Dynamic { return this.leftArm.rx; }, function(v: Dynamic): Void { this.leftArm.rx=cast(v,Float); }, null, originalX[0], TType.TEaseOut, this.diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
                var tw3: Tweenie = this.tw;
                _tween = tw3.create_(function(): Dynamic { return this.leftArm.ry; }, function(v: Dynamic): Void { this.leftArm.ry=cast(v,Float); }, null, originalY[0], TType.TEaseOut, this.diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
                this.leftArm.anim.state.setAnimationByName(0, "idle", true);
            }, this.diagoSlashInf.lockAiAfter * 0.5);
        };
        atk.dynOnInterrupt = function(ratio:Float):Void {
            this.onInterrupt();
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.leftArm.rx; }, function(v: Dynamic): Void { this.leftArm.rx=cast(v,Float); }, null, originalX[0], TType.TEaseOut, 200.0);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.leftArm.ry; }, function(v: Dynamic): Void { this.leftArm.ry=cast(v,Float); }, null, originalY[0], TType.TEaseOut, 200.0);
        };
    }

    public function initHarvest(): Void {
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.harvestInf);
        atk.addFrontRect(this.harvestInf.radius, 20.0, cast -2, null, null);
        atk.dynOnChargeStart = function(): Void {
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(1803550720, (this.harvestInf.charge + cast(this.harvestInf.props.duration, Float)) * this.cd.baseFps, false);
                this.leftArm.anim.state.setAnimationByName(0, "idleLoadAtk4", false);
                this.delayer.addS(null, function() {
                this.rightArm.anim.state.setAnimationByName(0, "loadAtk4", false);
            }, 0.1);
                atk.playChargeSfx(null, null);
        };
        atk.dynOnAnnounce = function() {
        this.leftArm.announce();
        this.rightArm.announce();
    };
        atk.dynOnChargeComplete = function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(1814036480, cast(this.harvestInf.props.duration, Float) * this.cd.baseFps, false);
        this.lockAiS(cast(this.harvestInf.props.duration, Float));
        this.leftArm.anim.state.setAnimationByName(0, "atk4", true);
        this.delayer.addS(null, function() {
        this.rightArm.anim.state.setAnimationByName(0, "atk4", true);
        }, 0.1);
        var oldSkill: OldSkill = this.getOldSkill("change side");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "change side";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).resetCoolDown();
    };
        atk.dynOnInterrupt = function(_arg): Void { this.onInterrupt(); };
    }

    public function publicEmerge(): Void {
        if (this.isEmerged) {
            return;
        }
        this.isEmerged = true;
        this.cancelDelayers();
        this._level.lAudio.playEvent(hxd.Res.load(this.changePosInf.sfxRelease).toSound(), null, null, null);
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.sprOffsetY;
        }, function(_setV: Dynamic): Void {
            this.sprOffsetY = cast(_setV, Float);
        }, null, 410.0, TType.TElasticEnd, 400.0);
        this.delayer.addS(null, () -> this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY), 0.1);
        super.removeAllAffects(5);
    }

    public function publicSubmerge(): Void {
        if (!this.isEmerged) {
            return;
        }
        super.setAffectS(5, 10.0);
        this.isEmerged = false;
        this.cancelDelayers();
        this._level.game.data.maxKillCount = -99999;
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.sprOffsetY;
        }, function(_setV: Dynamic): Void {
            this.sprOffsetY = cast(_setV, Float);
        }, null, 610.0, TType.TElasticStart, 500.0);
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
        var var39: (Void -> Void);
        var39 = var26;
        delayer2.addS(null, var39, 0.2);
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        if (bossRushProps.extraAtk != null) {
            this.bossRushModifiers.furiesOnEveryPhase = cast(bossRushProps.extraAtk, Bool);
        }
        super.initLife(this.maxLife * tool.bossRush.BossRushMode.getBossLifePrctModifier(), null);
        this.furryDone = false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.MamaTick.__eclids;
    }

    @:generated public static function __anon_29703(gc: __ClosureCtx_14991): Void {
        (switch (gc) { case __ClosureCtx_14991.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    @:generated public static function __anon_29705(gc: __ClosureCtx_14991): Void {
        (switch (gc) { case __ClosureCtx_14991.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_14991.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    @:generated public static function __anon_29707(): Void {
    }

    @:generated public static function __anon_29722(atk: __ClosureCtx_15003): Void {
        var var2: en.mob.boss.MamaTick = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; });
        var var3: Float = ((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).isOnSide ? (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).changeSideInf.charge : (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).changePosInf.charge);
        var2.submerge(var3);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).delayer.addS(null, () -> (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.fx.waterHeavyHit(((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).xr) * 24.0, (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).lastWaterY), 0.4);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null);
    }

    @:generated public static function __anon_29724(atk: __ClosureCtx_15003): Void {
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hei = 48.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).radius = 24.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).eyeSocketSpr.set_visible(true);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).blinkSocketSpr.set_visible(false);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hitSocketSpr.set_visible(false);
        var socketEye2: en.mob.boss.mamaTick.TickEye = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).socketEye;
        socketEye2.sprBack.visible = socketEye2.sprIris.visible = true;
        var cd2: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        var cd3: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        cd2._setF(1818230784, (1.0 + Math.random() * 4.0) * cd3.baseFps, false);
        var eyeSocketSpr2: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).eyeSocketSpr;
        eyeSocketSpr2.y = -345.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).socketEye.y = -92.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).sprOffsetX = 0.0;
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).sprOffsetY = 610.0;
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast ((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).battleground) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var23 in 0...dhElementsCount) {
            if (!dh.all[var23].out) {
                var item2: Int;
                item2 = cast(dh.all[var23].item, Int);
                var gameHero: en.Hero;
                gameHero = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.game.hero;
                if (item2 == gameHero.cx) {
                    dh.all[var23].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var124 in 0...dhElementsCount2) {
            var var33: Bool;
            if (!dh.all[var124].out) {
                var var136: Float;
                var136 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).xr;
                var var146: Float;
                var146 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).yr - 0.020833333333333332 * (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).hei;
                var var156: Float;
                var156 = cast(dh.all[var124].item, Int) + 0.5;
                var var160: Float;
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
            var var225: Bool;
            if (!dh.all[var176].out) {
                var gameHero2: en.Hero;
                gameHero2 = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; })._level.game.hero;
                var var190: Float;
                var190 = gameHero2.cx + gameHero2.xr;
                var var198: Float;
                var198 = gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei;
                var var208: Float;
                var208 = cast(dh.all[var176].item, Int) + 0.5;
                var var215: Float;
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
            (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
        }
    }

    @:generated public static function __anon_29730(arg0: __ClosureCtx_15005): Void {
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.waterHeavyHit(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) + (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY, false);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.waterHeavyHit(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) - (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY, false);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.landDirt(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) + (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY);
        (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; })._level.fx.landDirt(((switch (arg0) { case __ClosureCtx_15005.Ctx(_, __param, _): __param; }) - (switch (arg0) { case __ClosureCtx_15005.Ctx(_, _, __param): __param; })) * 24.0, (switch (arg0) { case __ClosureCtx_15005.Ctx(__param, _, _): __param; }).lastWaterY);
    }

    @:generated public static function __anon_29735(x: __ClosureCtx_15012, this_: Float): Void {
        if (!(switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd._hasSetF(1822425088, 0.2 * (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd.baseFps, false)) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.waterHeavyHit((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.landDirt((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + Math.random() * 12.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
        }
        var bossLevel2: Int = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).bossLevel;
        if (bossLevel2 >= 5) {
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        if (!(switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd._hasSetF(1824522240, 0.1 * (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).cd.baseFps, false)) {
            var heroDx: Float = (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.game.hero.dx;
            var propsX: Float = cast((switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).impaleInf.props.x, Float);
            (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; })._level.fx.waterSmallHit((switch (x) { case __ClosureCtx_15012.Ctx(__param, _): __param; })[0] + (heroDx > 0.0 ? 1 : (heroDx < 0.0 ? -1 : 0)) * Std.int(propsX) * 24 + Math.random() * 24.0 * (Std.random(2) * 2 - 1), (switch (x) { case __ClosureCtx_15012.Ctx(_, __param): __param; }).lastWaterY);
        }
    }, 0.5);
        }
    }

    @:generated public static function __anon_29737(x: __ClosureCtx_15012): Void {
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

    @:generated public static function __anon_29739(x: __ClosureCtx_15012): Void {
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

    @:generated public static function __anon_29743(delays: __ClosureCtx_15015): Void {
        var furyArmsLength: Int = (switch (delays) { case __ClosureCtx_15015.Ctx(_, _, __param): __param; }).furyArms.length;
        for (i in 0...furyArmsLength) {
            (switch (delays) { case __ClosureCtx_15015.Ctx(_, _, __param): __param; }).delayer.addS("furyFx", () -> (switch (delays) { case __ClosureCtx_15015.Ctx(_, __param, _): __param; }).playChargeSfx(null, null), (switch (delays) { case __ClosureCtx_15015.Ctx(__param, _, _): __param; })[i]);
        }
    }

    @:generated public static function __anon_29749(duration: __ClosureCtx_15019): Void {
        (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).furryDone = true;
        (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var cd2: tool.Cooldown = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd;
        cd2._unsetK(169869312);
        var cd3: tool.Cooldown = (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd;
        cd3._setF(1065353216, cast((switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).impaleInf.props.effectCD, Float) * (switch (duration) { case __ClosureCtx_15019.Ctx(_, _, __param): __param; }).cd.baseFps, false);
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

    @:generated public static function __anon_29765(atk: __ClosureCtx_15003): Void {
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr.set_visible(true);
        var mouthSpr3: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr3.x = 100.80000000000001;
        var mouthSpr4: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr4.y = 200.0;
        var tw2: Tweenie = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).tw;
        
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr.y; }, function(this_: Dynamic) {
        var mouthSpr2: HSprite = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr2.y = cast(this_, Float);
    }, null, 24.0, TType.TElasticEnd, (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).spitInf.charge * 1000.0);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null);
    }

    @:generated public static function __anon_29768(wid: __ClosureCtx_15040, this_: Float): Void {
        var count: Null<Int> = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.props.count;
        var bossLevel2: Int = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).bossLevel;
        var var210: Null<Int>;
        if (bossLevel2 >= 5) {
            var var21: Int = cast(count, Int);
            var210 = var21 + 1;
        } else {
            var210 = count;
        }
        var dx: Int = Std.int((switch (wid) { case __ClosureCtx_15040.Ctx(__param, _): __param; }) / cast(var210, Int));
        for (i in 0...cast(var210, Int)) {
            var delayer2: Delayer;
            delayer2 = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).delayer;
            var var16: (Void -> Void);
            var16 = () -> {
        var delayer2: Int = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).cx + (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).dir * (dx * i + Std.int((switch (wid) { case __ClosureCtx_15040.Ctx(__param, _): __param; })));
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spit(delayer2, (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).cy);
        return;
    };
            var var29: en.mob.boss.MamaTick;
            var29 = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; });
            var spitInf2: Rows.MobSkillRow;
            spitInf2 = var29.spitInf;
            var spitInfProps: Rows.MobSkillRowProps;
            spitInfProps = var29.spitInf.props;
            var delay2: Null<Float>;
            delay2 = spitInfProps.delay;
            delayer2.addS(null, var16, cast(spitInfProps.delay, Float) * i);
        }
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.setFrame(1);
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        
        
        (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.setFrame(0);
        var tw2: Tweenie = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).tw;
        
        
        

        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.y; }, function(this_: Dynamic) {
        var mouthSpr2: HSprite = (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr;
        mouthSpr2.y = cast(this_, Float);
        }, null, 200.0, TType.TElasticStart, (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.charge * 1000.0);
        _tween.end(() -> (switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).mouthSpr.set_visible(false));
    }, cast((switch (wid) { case __ClosureCtx_15040.Ctx(_, __param): __param; }).spitInf.props.delay, Float) * (cast(var210, Int) + 1));
    }

    @:generated public static function __anon_29779(originalX: __ClosureCtx_15050): Void {
        (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var var7: ((Float) -> Void);
        var var74: (Void -> Float);
        var var76: ((Float) -> Void);
        var tw2: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        
        
        var var6: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx = cast(originalY, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx; }, var7, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(__param, _, _): __param; })[0], TType.TEaseOut, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
        var tw3: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        
        
        var var75: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry = cast(originalY, Float);
        var76 = var75;
        _tween = tw3.create_(function(): Dynamic { return (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry; }, var76, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, __param, _): __param; })[0], TType.TEaseOut, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5 * 1000.0);
        (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.anim.state.setAnimationByName(0, "idle", true);
    }, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).diagoSlashInf.lockAiAfter * 0.5);
    }

    @:generated public static function __anon_29785(originalX: __ClosureCtx_15050, originalY: Float): Void {
        (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).onInterrupt();
        var tw2: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        var var6: (Void -> Dynamic) = () -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx;
        var var7: (Void -> Float) = (var6 == null ? null : () -> cast(var6(), Float));
        var var8: ((Dynamic) -> Void) = (originalY) -> (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.rx = cast(originalY, Float);
        var var9: ((Float) -> Void);
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(__param, _, _): __param; })[0], TType.TEaseOut, 200.0);
        var tw3: Tweenie = (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).tw;
        _tween = tw3.create_(function(): Dynamic { return (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry; }, function(originalY: Dynamic): Void { (switch (originalX) { case __ClosureCtx_15050.Ctx(_, _, __param): __param; }).leftArm.ry = cast(originalY, Float); }, null, (switch (originalX) { case __ClosureCtx_15050.Ctx(_, __param, _): __param; })[0], TType.TEaseOut, 200.0);
    }

    @:generated public static function __anon_29790(atk: __ClosureCtx_15003): Void {
        var cd2: tool.Cooldown = (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd;
        cd2._setF(1803550720, ((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).harvestInf.charge + cast((switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).harvestInf.props.duration, Float)) * (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).cd.baseFps, false);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).leftArm.anim.state.setAnimationByName(0, "idleLoadAtk4", false);
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).delayer.addS(null, function() {
        (switch (atk) { case __ClosureCtx_15003.Ctx(_, __param): __param; }).rightArm.anim.state.setAnimationByName(0, "loadAtk4", false);
    }, 0.1);
        (switch (atk) { case __ClosureCtx_15003.Ctx(__param, _): __param; }).playChargeSfx(null, null);
    }
}
