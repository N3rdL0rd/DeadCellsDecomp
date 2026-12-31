// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import shader.GlowKey;

class LightningWall extends en.LevelTrap {
    public static var __eclids: Array<Int> = [27514, 41441, 38538];

    @:s public var isVertical: Bool;
    @:s public var rot: Int;
    @:s public var len: Int;
    public var endBallX: Float;
    public var endBallY: Float;
    public var endBall: HSprite;
    public var lightningMainColor: Int = 54015;
    public var lightningSecColor: Int = 10114219;
    public var soundEvent: Event = null;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String) {
        super(lvl, x, y);
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.rot = -1;
        if (custId != null) {
            var rot: Int;
            if (custId == null) {
                rot = -1;
            } else {
                rot = switch (custId) {
                    case "bottom", "down": 2;
                    case "left": 3;
                    case "right": 1;
                    case "top", "up": 0;
                    default: -1;
                }
            }
            this.rot = rot;
        }
        if (this.rot < 0) {
            this.rot = 0;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int = this.cx - 1;
            var cy2: Int = this.cy;
            if (levelMap.hasColl(n, cy2)) {
                this.rot = 1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n2: Int;
                n2 = this.cy - 1;
                if (levelMap2.hasColl(cx2, n2)) {
                    this.rot = 2;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var n3: Int;
                    n3 = this.cx + 1;
                    var cy3: Int;
                    cy3 = this.cy;
                    if (levelMap3.hasColl(n3, cy3)) {
                        this.rot = 3;
                    }
                }
            }
        }
        if (this.rot != 0 && this.rot != 2) {
            this.isVertical = false;
        } else {
            this.isVertical = true;
        }
        this.onRotSet(this.rot);
        this.setLenght();
        this.xr = 0.5;
        this.yr = 1.0;
        this.iterateCells(function(x: Int, y: Int) {
        this.setSpot(x + -1, y + -1, true);
        this.setSpot(x + -1, y, true);
        this.setSpot(x + -1, y + 1, true);
        this.setSpot(x, y + -1, true);
        this.setSpot(x, y, true);
        this.setSpot(x, y + 1, true);
        this.setSpot(x + 1, y + -1, true);
        this.setSpot(x + 1, y, true);
        this.setSpot(x + 1, y + 1, true);
    });
        this.onScreenPadding = (this.len + 1) * 24;
    }

    public function setLenght(): Void {
        this.len = 0;
        var x: Int = this.cx;
        var y: Int = this.cy;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap.hasColl(x, y)) {
                break;
            }
            var rot: Int = this.rot;
            switch (rot) {
                case 0:
                    y--;
                case 1:
                    x++;
                case 2:
                    y++;
                case 3:
                    x--;
            }
            this.len++;
        }
        var len: Int = this.len;
        var n: Int = Std.int(cast 15);
        var len3: Int = (len < n ? len : n);
        this.len = len3;
    }

    public function setSpot(x: Int, y: Int, active: Bool): Void {
        if (active) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            levelMap.addSpot(28, x, y);
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.addSpot(23, x, y);
        } else {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            levelMap3.removeSpot(28, x, y);
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            levelMap4.removeSpot(23, x, y);
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var invert: Bool = this.rot == 0 || this.rot == 3;
        var rot: Int = this.rot;
        var ang: Float = switch (rot) {
            case 0, 2: Math.PI * 0.5;
            default: 0.0;
        }
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var str: String = (invert ? "trapWall_Right" : "trapWall_Left");
        var value: Null<Float> = (invert ? cast 0 : cast 1);
        super.initSprite(assetsGameElements, str, value, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = ang;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = (invert ? 1.0 : 0.0);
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, (invert ? "trapWall_Left" : "trapWall_Right"), n);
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
        this.endBall = hSprite;
        var endBall: HSprite = this.endBall;
        endBall.rotation = ang;
        this._level.scroller.addChildAt(this.endBall, this.curLayer);
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: -7540481 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        (cast this.endBall.addShader(glowShader) : GlowKey);
    }

    public function iterateCells(cb: ((Int, Int) -> Void)): Void {
        var left: Int = (this.rot != 3 ? this.cx : this.cx - this.len + 1);
        var right: Int = (this.rot != 1 ? this.cx : this.cx + this.len - 1);
        var top: Int = (this.rot != 0 ? this.cy : this.cy - this.len + 1);
        var bottom: Int = (this.rot != 2 ? this.cy : this.cy + this.len - 1);
        var n: Int = right + 1;
        for (x in left...n) {
            var n2: Int;
            n2 = bottom + 1;
            for (y in top...n2) {
                cb(x, y);
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.endBallX = this.getEndX();
        this.endBallY = this.getEndY();
        var endBall: HSprite = this.endBall;
        endBall.x = this.endBallX;
        endBall.y = this.endBallY;
        this.initSfx();
    }

    public function initSfx(): Void {
        var soundX: Float = (this.cx + this.xr) * 24.0 + (this.endBallX - (this.cx + this.xr) * 24.0) * 0.5;
        var soundY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (this.endBallY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * 0.5;
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.soundEvent = la.playEventAt((cast loader.loadCache("sfx/env/trap_electric_loop.wav", hxd.res.Sound) : hxd.res.Sound), soundX, soundY, 0.25, null, null);
        this.soundEvent.holdWhile(() -> this.canBeActive(), true, 0.25, function(channel: hxd.snd.Channel): Void {
            var hero1: en.Hero = this._level.game.hero;
            var heroX: Float = (hero1.cx + hero1.xr) * 24.0;
            var hero2: en.Hero = this._level.game.hero;
            var heroY: Float = (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5;
            var dist: Float = Math.sqrt((soundX - heroX) * (soundX - heroX) + (soundY - heroY) * (soundY - heroY));
            var k: Float = dist / (24 * (10 + this.len));
            channel.set_volume(1.0 - (k < 0.0 ? 0.0 : (k > 1.0 ? 1.0 : k)));
        });
    }

    public function canBeActive(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        var endBall: HSprite = this.endBall;
        if (endBall != null && endBall.parent != null) {
            endBall.parent.removeChild(endBall);
        }
        this.endBall = null;
    }

    public function getEndX(): Float {
        var value: Float = this.cx + this.xr;
        var rot: Int = this.rot;
        var n: Int = switch (rot) {
            case 1: (this.len - 1) * 24;
            case 3: -(this.len - 1) * 24;
            default: 0;
        }
        return value * 24.0 + n;
    }

    public function getEndY(): Float {
        var value: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var rot: Int = this.rot;
        var n: Int = switch (rot) {
            case 0: -(this.len - 1) * 24;
            case 2: (this.len - 1) * 24;
            default: 0;
        }
        return value + n;
    }

    public function getWallAng(): Float {
        var rot: Int = this.rot;
        switch (rot) {
            case 0:
                return -1.57;
            case 1:
                return 0.0;
            case 2:
                return 1.57;
            default:
                return 3.14;
        }
    }

    public function hitHero(e: en.Hero, from: tool.FPoint): Void {
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(e.lastStablePt.cx, e.lastStablePt.cy, 10) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var flag: Bool;
            if (((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1))) {
                flag = !(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y));
            } else {
                flag = false;
            }
            var result: Bool;
            if (flag) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var n: Int = element1.x + element1.y * levelMap.wid;
                var flag2: Bool;
                if (n >= levelMap.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap.fastSpots[n];
                    var spotK: Int = 28;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                }
                result = !flag2;
            } else {
                result = false;
            }
            return result;
        });
        dh.score(function(element2) {
            var eLastStablePt: tool.CPoint = e.lastStablePt;
            var value: Float;
            if (null != null) {
                var cx3: Float = eLastStablePt.cx;
                var cy2: Float = eLastStablePt.cy;
                var cx2: Float = null.cx;
                var cy3: Float = null.cy;
                value = Math.sqrt((cx3 - cx2) * (cx3 - cx2) + (cy2 - cy3) * (cy2 - cy3));
            } else {
                var cx4: Float = eLastStablePt.cx;
                var cy4: Float = eLastStablePt.cy;
                var value2: Float = cast(((element2.x : Float)), Float);
                var value3: Float = cast(((element2.y : Float)), Float);
                value = Math.sqrt((cx4 - value2) * (cx4 - value2) + (cy4 - value3) * (cy4 - value3));
            }
            return -value;
        });
        dh.score(function(element3) {
            var value4: Float = e.cx + e.xr;
            var value5: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
            var value6: Float = element3.x + 0.5;
            var value7: Float = element3.y + 0.5;
            return -Math.sqrt((value4 - value6) * (value4 - value6) + (value5 - value7) * (value5 - value7)) * 0.2;
        });
        if (this.rot != 1 && this.rot != 3) {
            dh.score(function(element4) return this.lastStablePt.cx < this.cx && element4.x < this.cx || this.cx < this.lastStablePt.cx && this.cx < element4.x ? 50.0 : 0.0);
        } else {
            dh.score(function(element5) return this.cy >= e.lastStablePt.cy && this.cy >= element5.y || this.cy < e.lastStablePt.cy && this.cy < element5.y ? 50.0 : 0.0);
        }
        var to: h2d.col.IPoint = dh.getBest();
        if (to != null) {
            var eLastStablePt2: tool.CPoint = e.lastStablePt;
            eLastStablePt2.cx = to.x;
            eLastStablePt2.cy = to.y;
        }
        e.respawnOnLastStable(false, 0.75);
        this.tpFeedback(e, from);
    }

    public function tpFeedback(e: en.Hero, from: tool.FPoint): Void {
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/env/trap_electric_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.entityTeleport(from.x, from.y, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 16711680);
        this._level.fx.heroRespawnArrival((e.cx + e.xr) * 24.0 + e.dir * 5, (e.cy + e.yr) * 24.0, 13796397);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "charging") {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(721420288, (cast 99999) * this.cd.baseFps, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.5;
        this.updateLightning();
    }

    public function updateLightning(): Void {
        if (this.cd.fastCheck.exists(721420288) && !this.cd._hasSetS(954204160, 0.03, false) && this.canBeActive()) {
            var fx2: Fx = this._level.fx;
            fx2.lightningWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.endBallX, this.endBallY, 0.0, 0.0, this.cd.fastCheck.exists(952107008) ? 16776960 : this.lightningMainColor, this.cd.fastCheck.exists(952107008) ? 16721408 : this.lightningSecColor, true, null);
            var levelMap: LevelMap = this._level == null ? null : this._level.map;
            if (levelMap.hasColl(Std.int(this.endBallX / 24.0), Std.int(this.endBallY / 24.0))) {
                this._level.fx.lightningWallEnd(this.endBallX, this.endBallY, this.getWallAng(), 7169732);
            }
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(134217728)) {
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(134217728);
            var frames: Float = get3 == null ? 0.0 : get3.frames;
            flag = frames / this.cd.baseFps <= (cast 0) * 0.5;
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetS(987758592, 0.03, false)) {
            this._level.fx.lightningWallPreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getWallAng(), (this.len - 0.5) * 24.0, 16711680);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(721420288) && !this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(134217728, (cast 0) * this.cd.baseFps, false);
        }
        if (this.cd.fastCheck.exists(721420288) && !this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed && e.canBeHitBy(this) && !e.cd.fastCheck.exists(981467136)) {
                    if (e.affects[73].length > 0) {
                        continue;
                    }
                    var flag: Bool;
                    if (this.rot == 0 || this.rot == 2) {
                        var value: Float = this.cx - e.cx;
                        flag = (value < 0.0 ? -value : value) > 2.0;
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (!flag) {
                        if (this.rot == 1 || this.rot == 3) {
                            var value2: Float = this.cy - e.cy;
                            flag2 = (value2 < 0.0 ? -value2 : value2) > 2.0;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    if (flag2) {
                        continue;
                    }
                    var pLen: Int = this.len * 24;
                    var flag3: Bool;
                    if (this.canBeActive()) {
                        var rot2: Int = this.rot;
                        switch (rot2) {
                            case 0:
                                var value3: Float = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                                flag3 = (value3 < 0.0 ? -value3 : value3) <= this.radius + e.radius && (e.cy + e.yr) * 24.0 - e.hei * 0.5 > this.endBallY && (e.cy + e.yr) * 24.0 - e.hei * 0.5 <= (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                            case 1:
                                var value4: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
                                flag3 = (value4 < 0.0 ? -value4 : value4) <= this.radius + e.radius && (e.cx + e.xr) * 24.0 >= (this.cx + this.xr) * 24.0 - 15.0 && (e.cx + e.xr) * 24.0 < this.endBallX + 15.0;
                            case 2:
                                var value5: Float = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                                flag3 = (value5 < 0.0 ? -value5 : value5) <= this.radius + e.radius && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= (this.cy + this.yr) * 24.0 - this.hei * 0.5 && (e.cy + e.yr) * 24.0 - e.hei * 0.5 < this.endBallY;
                            default:
                                var value6: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
                                flag3 = (value6 < 0.0 ? -value6 : value6) <= this.radius + e.radius && (e.cx + e.xr) * 24.0 > this.endBallX - 15.0 && (e.cx + e.xr) * 24.0 <= (this.cx + this.xr) * 24.0 + 15.0;
                        }
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var amount:Int = 10;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, (amount:Float), null);
                        a.addTag(7);
                        a.addTag(9);
                        tool.atk.AttackUtils.hit(a, e);
                        if (a.isSuccess()) {
                            var f: Float = e.getDiminishingFactor(64, 1, 5, null);
                            e.setAffectS(8, 0.2 * f);
                            if (Std.is(e, en.Hero)) {
                                (cast e : en.Hero).cancelMainSkills(null);
                                (cast e : en.Hero).stopClimbing();
                            }
                        }
                        e.cancelVelocities();
                        var rot3: Int = this.rot;
                        var cd: tool.Cooldown;
                        var cd3: tool.Cooldown;
                        var rot: Int;
                        var hero: en.Hero;
                        var from: tool.FPoint;
                        switch (rot3) {
                            case 0, 2:
                                e.bump(0.45 * ((e.cx + e.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? 1 : -1), 0.0, null);
                            default:
                                e.bump(0.0, 0.45 * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 > (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1), null);
                        }
                        cd = e.cd;
                        cd._setF(981467136, 0.1 * e.cd.baseFps, false);
                        cd3 = this.cd;
                        cd3._setF(952107008, 0.25 * this.cd.baseFps, false);
                        var r = (Std.is(e, en.Mob) || Std.is(e, en.Hero)) ? 1.0 : 0.1;
                        rot = this.rot;
                        switch (rot) {
                            case 0, 2:
                                this._level.fx.lightningWallHit((this.cx + this.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                            default:
                                this._level.fx.lightningWallHit((e.cx + e.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                        }
                        this._level.fx.disintegrate(e, this.lightningMainColor, r);
                        if (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower)) {
                            if (Std.is(e, pow.PolloPower)) {
                                hero = (cast e : pow.PolloPower).pHero;
                            } else {
                                hero = (cast e : en.Hero);
                            }
                            from = new tool.FPoint((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
                            this.hitHero(hero, from);
                        } else {
                            e.kill();
                        }
                    }
                }
            }
        }
    }

    public override function _isOnScreen(): Bool {
        var x: Float = 0.0;
        var y: Float = 0.0;
        var w: Float = 0.0;
        var h: Float = 0.0;
        if (this.isVertical) {
            var value: Float = (this.cx + this.xr) * 24.0;
            var spr2: HSprite = this.spr;
            var iPoint: h2d.col.IPoint;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = spr2.frameData;
                spr2.rawTile.setPosition(frameData2.x, frameData2.y);
                spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                iPoint = new h2d.col.IPoint();
                var pivotA: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivotA.isUndefined && !pivotA.usingFactor) {
                    iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
                } else {
                    var pivotB: libs.heaps.slib.SpritePivot = spr2.pivot;
                    if (!pivotB.isUndefined && pivotB.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = spr2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = spr2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pivotC: libs.heaps.slib.SpritePivot = spr2.pivot;
                if (!pivotC.isUndefined && !pivotC.usingFactor) {
                    iPoint.x = -Std.int(spr2.pivot.coordX);
                    iPoint.y = -Std.int(spr2.pivot.coordY);
                } else {
                    var pivotD: libs.heaps.slib.SpritePivot = spr2.pivot;
                    if (!pivotD.isUndefined && pivotD.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                    }
                }
            }
            spr2.rawTile.dx = iPoint.x;
            spr2.rawTile.dy = iPoint.y;
            x = value - spr2.rawTile.width / 2.0;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var endBallY2: Float = this.endBallY;
            var value3: Float = (value2 < endBallY2 ? value2 : endBallY2);
            y = value3;
            var spr3: HSprite = this.spr;
            var iPoint2: h2d.col.IPoint;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                var frameData3: FrameData;
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var pivotE: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivotE.isUndefined && !pivotE.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    var pivotF: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivotF.isUndefined && pivotF.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = spr3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = spr3.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var pivotG: libs.heaps.slib.SpritePivot = spr3.pivot;
                if (!pivotG.isUndefined && !pivotG.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX);
                    iPoint2.y = -Std.int(spr3.pivot.coordY);
                } else {
                    var pivotH: libs.heaps.slib.SpritePivot = spr3.pivot;
                    if (!pivotH.isUndefined && pivotH.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = iPoint2.x;
            spr3.rawTile.dy = iPoint2.y;
            w = spr3.rawTile.width;
            var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.endBallY;
            h = (value4 < 0.0 ? -value4 : value4);
        } else {
            var value5: Float = (this.cx + this.xr) * 24.0;
            var endBallX2: Float = this.endBallX;
            var value6: Float = (value5 < endBallX2 ? value5 : endBallX2);
            x = value6;
            var value7: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var spr4: HSprite = this.spr;
            var iPoint3: h2d.col.IPoint;
            if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null && spr4.frameData != null) {
                var frameData4: FrameData;
                frameData4 = spr4.frameData;
                spr4.rawTile.setPosition(frameData4.x, frameData4.y);
                spr4.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
                realHei4 = frameData4.realHei;
                iPoint3 = new h2d.col.IPoint();
                var pivotI: libs.heaps.slib.SpritePivot = spr4.pivot;
                if (!pivotI.isUndefined && !pivotI.usingFactor) {
                    iPoint3.x = -Std.int(spr4.pivot.coordX + realX4);
                    iPoint3.y = -Std.int(spr4.pivot.coordY + realY4);
                } else {
                    var pivotJ: libs.heaps.slib.SpritePivot = spr4.pivot;
                    if (!pivotJ.isUndefined && pivotJ.usingFactor) {
                        iPoint3.x = -Std.int(realWid4 * spr4.pivot.centerFactorX + realX4);
                        iPoint3.y = -Std.int(realHei4 * spr4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = spr4.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = spr4.rawTile.height;
                iPoint3 = new h2d.col.IPoint();
                var pivotK: libs.heaps.slib.SpritePivot = spr4.pivot;
                if (!pivotK.isUndefined && !pivotK.usingFactor) {
                    iPoint3.x = -Std.int(spr4.pivot.coordX);
                    iPoint3.y = -Std.int(spr4.pivot.coordY);
                } else {
                    var pivotL: libs.heaps.slib.SpritePivot = spr4.pivot;
                    if (!pivotL.isUndefined && pivotL.usingFactor) {
                        iPoint3.x = -Std.int(rawTileWidth3 * spr4.pivot.centerFactorX);
                        iPoint3.y = -Std.int(rawTileHeight3 * spr4.pivot.centerFactorY);
                    }
                }
            }
            spr4.rawTile.dx = iPoint3.x;
            spr4.rawTile.dy = iPoint3.y;
            y = value7 - spr4.rawTile.height / 2.0;
            var value8: Float = (this.cx + this.xr) * 24.0 - this.endBallX;
            w = (value8 < 0.0 ? -value8 : value8);
            var spr5: HSprite = this.spr;
            var iPoint4: h2d.col.IPoint;
            if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
                var frameData5: FrameData;
                frameData5 = spr5.frameData;
                spr5.rawTile.setPosition(frameData5.x, frameData5.y);
                spr5.rawTile.setSize(frameData5.wid, frameData5.hei);
                var realX5: Float;
                realX5 = frameData5.realX;
                var realY5: Float;
                realY5 = frameData5.realY;
                var realWid5: Float;
                realWid5 = frameData5.realWid;
                var realHei5: Float;
                realHei5 = frameData5.realHei;
                iPoint4 = new h2d.col.IPoint();
                var pivotM: libs.heaps.slib.SpritePivot = spr5.pivot;
                if (!pivotM.isUndefined && !pivotM.usingFactor) {
                    iPoint4.x = -Std.int(spr5.pivot.coordX + realX5);
                    iPoint4.y = -Std.int(spr5.pivot.coordY + realY5);
                } else {
                    var pivotN: libs.heaps.slib.SpritePivot = spr5.pivot;
                    if (!pivotN.isUndefined && pivotN.usingFactor) {
                        iPoint4.x = -Std.int(realWid5 * spr5.pivot.centerFactorX + realX5);
                        iPoint4.y = -Std.int(realHei5 * spr5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float;
                rawTileWidth4 = spr5.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = spr5.rawTile.height;
                iPoint4 = new h2d.col.IPoint();
                var pivotO: libs.heaps.slib.SpritePivot = spr5.pivot;
                if (!pivotO.isUndefined && !pivotO.usingFactor) {
                    iPoint4.x = -Std.int(spr5.pivot.coordX);
                    iPoint4.y = -Std.int(spr5.pivot.coordY);
                } else {
                    var pivotP: libs.heaps.slib.SpritePivot = spr5.pivot;
                    if (!pivotP.isUndefined && pivotP.usingFactor) {
                        iPoint4.x = -Std.int(rawTileWidth4 * spr5.pivot.centerFactorX);
                        iPoint4.y = -Std.int(rawTileHeight4 * spr5.pivot.centerFactorY);
                    }
                }
            }
            spr5.rawTile.dx = iPoint4.x;
            spr5.rawTile.dy = iPoint4.y;
            h = spr5.rawTile.height;
        }
        var viewport: Viewport = this._level.viewport;
        if (!(viewport.x + (viewport.wid >> 1) + 24.0 < x) && !(x + w < viewport.x - (viewport.wid >> 1) - 24.0)) {
            if (!(viewport.y + (viewport.hei >> 1) + 24.0 < y) && !(y + h < viewport.y - (viewport.hei >> 1) - 24.0)) {
                return true;
            }
            return false;
        }
        return false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.endBall.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LightningWall.__eclids;
    }

    public dynamic function onRotSet(lastRot: Int): Void {
    }
}
