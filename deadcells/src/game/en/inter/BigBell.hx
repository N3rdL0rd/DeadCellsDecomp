// This file has been completely decompiled.
package en.inter;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BigBell extends en.Interactive {
    public static var MAX_BALL_ANG: Float = 0.34;
    public static var __eclids: Array<Int> = [55333, 47977, 38538];

    @:s public var bellId: Int;
    @:s public var bellActive: Bool;
    public var ball: HSprite;
    @:s public var dr: Float;
    @:s public var bdr: Float;
    @:s public var bAng: Float;
    public var fxRadius: Float;
    public var fxSpeed: Float;
    public var lastHitSide: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, bid: Int) {
        super(lvl, x, y);
        this.bellId = bid;
        this.bellActive = false;
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 96.0;
        this.radius = 31.200000000000003;
        this.baseWeight = 0.0;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        super.initLife(Const.scaleMobLifeToTier(1000, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)), null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(25, 99999.0);
        super.setAffectS(21, 99999.0);
        super.setAffectS(22, 99999.0);
        this.onScreenPadding = 200;
        this.bumpResistance = 1.0;
        this.hasGravity = false;
        this.dr = 0.0;
        this.bdr = 0.0;
        this.bAng = 0.0;
    }

    public override function init(): Void {
        super.init();
        var bellId: Int = this.bellId;
        switch (bellId) {
            case 0:
                this.fxRadius = 70.0;
                this.fxSpeed = 0.16;
            case 1:
                this.fxRadius = 62.0;
                this.fxSpeed = 0.11;
            case 2:
                this.fxRadius = 55.0;
                this.fxSpeed = 0.07;
            case 3:
                this.fxRadius = 48.0;
                this.fxSpeed = 0.05;
            default:
                this.fxRadius = 80.0;
                this.fxSpeed = 0.25;
        }
    }

    public function ring(fromHit: Bool, volume: Null<Float> = 1.0): Void {
        var bellId: Int = this.bellId;
        var snd: hxd.res.Sound = switch (bellId) {
            case 0: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/clock_bell8.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 1: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/clock_bell6.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 2: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/clock_bell2.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 3: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/clock_bell3.wav", hxd.res.Sound); }) : hxd.res.Sound);
            default: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/clock_bell8.wav", hxd.res.Sound); }) : hxd.res.Sound);
        }
        this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, volume, cast 1, null);
        this._level.fx.bellSoundWave((this.cx + 0.5) * 24.0, (this.cy + 0.5) * 24.0, this.fxRadius, this.fxSpeed);
        if (fromHit) {
            var nextBellId: Int = 99;
            var bells: Array<en.inter.BigBell> = pr.Level.inlineL41(this._level.entitiesByClass, 55333);
            var e: en.inter.BigBell = null;
            for (e_it in bells) {
                e = e_it;
                if (!e.bellActive) {
                    var eBellId: Int;
                    eBellId = e.bellId;
                    var nextBellId2: Int = (nextBellId < eBellId ? nextBellId : eBellId);
                    nextBellId = nextBellId2;
                }
            }
            if (this.bellId != nextBellId && this.bellId != nextBellId - 1) {
                for (e in bells) {
                    e.bellActive = false;
                }
            } else {
                this.bellActive = true;
                if (this.bellId == 3 && !this.cd._hasSetF(1184890880, 99999.0 * this.cd.baseFps, false)) {
                    (new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("TowerSecretKey", null), true, false)).init();
                }
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "trackBall", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.ball = hSprite;
        this._level.scroller.addChildAt(this.ball, Const.DP_ROOM_BACK);
        this.ball.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.ball, "MainBackProps");
        super.initSprite(this._level.slib, "bigBell", 0.5, cast 0, Const.DP_ROOM_BACK, true, 0.76, this._level.norm);
        var spr: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName: String = spr.groupName;
            var chooseFrame2: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib: SpriteLib = spr.lib;
            var firstFrame:Int = 0;
                if (groupName == null || firstFrame < 0 || !lib.groups.exists(groupName) || (lib.groups.get(groupName) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup;
            if (groupName == null) {
                currentGroup = lib.currentGroup;
            } else {
                currentGroup = lib.groups.get(groupName);
            }
            var n2: Int = (chooseFrame2 == null ? Std.random : chooseFrame2)(currentGroup.frames.length);
                        spr.set(overrideLib, groupName, n2);
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps");
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball: HSprite = this.ball;
        if (ball != null && ball.parent != null) {
            ball.parent.removeChild(ball);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + a.dirSourceToTarget() * -0.1;
        spr.rotation = rotation;
        this.dr += a.dirSourceToTarget() * -0.06;
        this.bdr += a.dirSourceToTarget() * -0.08;
        this.lastHitSide = 0;
        this.ring(true, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei;
        if (this.spr.rotation > 0.0) {
            this.dr += -this.spr.rotation * 0.009 * super.get_tmod();
        } else {
            if (this.spr.rotation < 0.0) {
                this.dr += -this.spr.rotation * 0.009 * super.get_tmod();
            }
        }
        this.dr *= Math.pow(0.99, super.get_tmod());
        var spr3: HSprite = this.spr;
        var rotation: Float = spr3.rotation + this.dr * super.get_tmod();
        spr3.rotation = rotation;
        if (this.bAng > 0.0) {
            this.bdr += -this.bAng * 0.005 * super.get_tmod();
        } else {
            if (this.bAng < 0.0) {
                this.bdr += -this.bAng * 0.005 * super.get_tmod();
            }
        }
        this.bdr *= Math.pow(0.995, super.get_tmod());
        var bAng: Float = this.bAng + this.bdr * super.get_tmod();
        this.bAng = bAng;
        var sprRotation: Float = this.spr.rotation;
        var bAng2: Float = bAng;
        while (bAng2 < -3.141592653589793) {
            bAng2 += 6.283185307179586;
        }
        while (bAng2 > 3.141592653589793) {
            bAng2 -= 6.283185307179586;
        }
        var sprRotation3: Float = sprRotation;
        while (sprRotation3 < -3.141592653589793) {
            sprRotation3 += 6.283185307179586;
        }
        while (sprRotation3 > 3.141592653589793) {
            sprRotation3 -= 6.283185307179586;
        }
        var value: Float = bAng2 - sprRotation3;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        if (value >= en.inter.BigBell.MAX_BALL_ANG) {
            this.bAng = this.spr.rotation + en.inter.BigBell.MAX_BALL_ANG;
            if (this.lastHitSide != 1) {
                this.lastHitSide = 1;
                var value2: Float = Math.abs(this.dr - this.bdr) * 20.0;
                var vol: Float = (value2 < 0.1 ? 0.1 : (value2 > 1.0 ? 1.0 : value2));
                this.ring(false, vol);
                var bdr2: Float = this.bdr;
                var value3: Float = (bdr2 < 0.0 ? -bdr2 : bdr2) * 0.7;
                this.bdr = -(value3 < 0.005 ? 0.005 : value3);
            }
        } else {
            var sprRotation2: Float = this.spr.rotation;
            var bAng3: Float = this.bAng;
            while (bAng3 < -3.141592653589793) {
                bAng3 += 6.283185307179586;
            }
            while (bAng3 > 3.141592653589793) {
                bAng3 -= 6.283185307179586;
            }
            var sprRotation4: Float = sprRotation2;
            while (sprRotation4 < -3.141592653589793) {
                sprRotation4 += 6.283185307179586;
            }
            while (sprRotation4 > 3.141592653589793) {
                sprRotation4 -= 6.283185307179586;
            }
            var value4: Float = bAng3 - sprRotation4;
            while (value4 < -3.141592653589793) {
                value4 += 6.283185307179586;
            }
            while (value4 > 3.141592653589793) {
                value4 -= 6.283185307179586;
            }
            if (value4 < -en.inter.BigBell.MAX_BALL_ANG) {
                this.bAng = this.spr.rotation - en.inter.BigBell.MAX_BALL_ANG;
                if (this.lastHitSide != -1) {
                    this.lastHitSide = -1;
                    var value5: Float = Math.abs(this.dr - this.bdr) * 20.0;
                    var vol2: Float = (value5 < 0.1 ? 0.1 : (value5 > 1.0 ? 1.0 : value5));
                    this.ring(false, vol2);
                    var bdr3: Float = this.bdr;
                    var value6: Float = (bdr3 < 0.0 ? -bdr3 : bdr3) * 0.7;
                    this.bdr = (value6 < 0.005 ? 0.005 : value6);
                }
            }
        }
        var ball2: HSprite = this.ball;
        var x: Float = this.spr.x + Math.cos(this.bAng + 1.57) * (this.hei + 21.0);
        var sprY: Float = this.spr.y;
        var value7: Float = Math.sin(this.bAng + 1.57);
        ball2.x = x;
        ball2.y = sprY + value7 * (this.hei + 21.0);
        var ball3: HSprite = this.ball;
        ball3.rotation = this.bAng;
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BigBell.__eclids;
    }
}
