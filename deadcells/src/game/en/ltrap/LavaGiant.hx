// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class LavaGiant extends en.LevelTrap {
    public static var __eclids: Array<Int> = [9836, 41441, 38538];

    @:s public var cwid: Int;
    @:s public var chei: Int;
    @:s public var overflowTarget: Int;
    @:s public var overflowCoeff: Float;
    public var surface: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.xr = 0.0;
        this.yr = 0.2;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.cwid = w;
        this.chei = h;
        this.onScreenPadding = 50;
        this.overflowCoeff = 0.0;
        this.overflowTarget = 1;
        this.isAlwaysUpdated = true;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "lavaBg", cast 0, cast 0, Const.DP_FOREGROUND, null, null, null);
        var var14: LevelMap = (this._level == null ? null : this._level.map);
        var var41: Null<Int>;
        if (var14 != null) {
            var var34: LevelMap = (this._level == null ? null : this._level.map);
            if (var34.biome != null) {
                var var37: LevelMap = (this._level == null ? null : this._level.map);
                if (var37.biome.lavaBg == null) {
                    var41 = 9115141;
                } else {
                    var var43: LevelMap = (this._level == null ? null : this._level.map);
                    var41 = var43.biome.lavaBg;
                }
            } else {
                var41 = 9115141;
            }
        } else {
            var41 = 9115141;
        }
        var sprColor: h3d.Vector = this.spr.color;
        var var47: Null<Float> = 1.0;
        if (var47 == null) {
            var47 = 1.0;
        }
        var var5: Int = Std.int(cast(var47, Float) * 255.0) << 24 | cast(var41, Int);
        sprColor.x = (var5 >> 16 & 255) / 255.0;
        sprColor.y = (var5 >> 8 & 255) / 255.0;
        sprColor.z = (var5 & 255) / 255.0;
        sprColor.w = (var5 >>> 24) / 255.0;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "lavaSurface", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.surface = hSprite;
        this._level.scroller.addChildAt(this.surface, Const.DP_FOREGROUND);
        var var88: LevelMap = (this._level == null ? null : this._level.map);
        var var100: Null<Int>;
        if (var88 != null) {
            var var91: LevelMap = (this._level == null ? null : this._level.map);
            if (var91.biome != null) {
                var var95: LevelMap = (this._level == null ? null : this._level.map);
                if (var95.biome.lavaBg == null) {
                    var100 = 16567075;
                } else {
                    var var102: LevelMap = (this._level == null ? null : this._level.map);
                    var100 = var102.biome.lavaSurface;
                }
            } else {
                var100 = 16567075;
            }
        } else {
            var100 = 16567075;
        }
        var surfaceColor: h3d.Vector = this.surface.color;
        var var108: Null<Float> = 1.0;
        if (var108 == null) {
            var108 = 1.0;
        }
        var var118: Int = Std.int(cast(var108, Float) * 255.0) << 24 | cast(var100, Int);
        surfaceColor.x = (var118 >> 16 & 255) / 255.0;
        surfaceColor.y = (var118 >> 8 & 255) / 255.0;
        surfaceColor.z = (var118 & 255) / 255.0;
        surfaceColor.w = (var118 >>> 24) / 255.0;
        this.surface.blendMode = h2d.BlendMode.Add;
    }

    public override function init(): Void {
        super.init();
    }

    public override function dispose(): Void {
        super.dispose();
        var surface2: HSprite = this.surface;
        if (surface2 != null && surface2.parent != null) {
            surface2.parent.removeChild(surface2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var37: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
        var var17: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var17 = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                var17.x = -Std.int(spr3.pivot.coordX + realX2);
                var17.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    var17.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    var17.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr3.rawTile.width;
            var rawTileHeight: Float = spr3.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                var17.x = -Std.int(spr3.pivot.coordX);
                var17.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    var17.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var17.x;
        spr3.rawTile.dy = var17.y;
        spr2.scaleX = var37 / spr3.rawTile.width;
        var spr4: HSprite = this.spr;
        var var118: Float = (this.chei + this.overflowTarget * this.overflowCoeff) * 24.0;
        var spr5: HSprite = this.spr;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var17 = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                var17.x = -Std.int(spr5.pivot.coordX + realX3);
                var17.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    var17.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    var17.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                var17.x = -Std.int(spr5.pivot.coordX);
                var17.y = -Std.int(spr5.pivot.coordY);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    var17.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = var17.x;
        spr5.rawTile.dy = var17.y;
        spr4.scaleY = var118 / spr5.rawTile.height;
        var spr6: HSprite = this.spr;
        spr6.x = this.cx * 24;
        spr6.y = (this.cy - this.overflowTarget * this.overflowCoeff) * 24.0;
        var surface2: HSprite = this.surface;
        surface2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        surface2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var surface3: HSprite = this.surface;
        var var249: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
        if (!surface4.destroyed && surface4.lib != null && surface4.groupName != null && surface4.frameData != null) {
            var frameData4: FrameData = surface4.frameData;
            surface4.rawTile.setPosition(frameData4.x, frameData4.y);
            surface4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var17 = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                var17.x = -Std.int(surface4.pivot.coordX + realX4);
                var17.y = -Std.int(surface4.pivot.coordY + realY4);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    var17.x = -Std.int(realWid4 * surface4.pivot.centerFactorX + realX4);
                    var17.y = -Std.int(realHei4 * surface4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = surface4.rawTile.width;
            var rawTileHeight3: Float = surface4.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                var17.x = -Std.int(surface4.pivot.coordX);
                var17.y = -Std.int(surface4.pivot.coordY);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    var17.x = -Std.int(rawTileWidth3 * surface4.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight3 * surface4.pivot.centerFactorY);
                }
            }
        }
        surface4.rawTile.dx = var17.x;
        surface4.rawTile.dy = var17.y;
        surface3.scaleX = var249 / surface4.rawTile.width;
        if (!this.cd._hasSetF(968884224, 0.06 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            fx2.lavaGiant((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), this.cwid * 24, this.chei * 24);
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                var viewport2: Viewport;
                viewport2 = this._level.viewport;
                var var20: Float;
                var20 = (this.cx + this.xr) * 24.0;
                var var28: Float;
                var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var onScreenPadding2: Int;
                onScreenPadding2 = this.onScreenPadding;
                if (!(viewport2.x + (viewport2.wid >> 1) + onScreenPadding2 < var20) && !(var20 + this.cwid * 24 < viewport2.x - (viewport2.wid >> 1) - onScreenPadding2)) {
                    if (!(viewport2.y + (viewport2.hei >> 1) + onScreenPadding2 < var28) && !(var28 + this.chei * 24 < viewport2.y - (viewport2.hei >> 1) - onScreenPadding2)) {
                        return true;
                    }
                    return false;
                }
                return false;
            }
            return false;
        } else {
            return false;
        }
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
        if (!this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed && (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower))) {
                    var overflowHei: Float;
                    overflowHei = this.overflowTarget * this.overflowCoeff;
                    if (e.cx >= this.cx && e.cx < this.cx + this.cwid && (e.cy + e.yr) * 24.0 >= (this.cy - overflowHei) * 24.0 && (e.cy + e.yr) * 24.0 < (this.cy + this.chei + overflowHei) * 24.0) {
                        if (!e.cd._hasSetF(-1627389952, 0.8 * e.cd.baseFps, false)) {
                            var a: tool.atk.AttackData;
                            a = tool.atk.AttackUtils.createFromMob(this, 8, null);
                            a.dmgType = DamageType.Fire;
                            a.addTag(7);
                            a.addTag(9);
                            tool.atk.AttackUtils.hit(a, e);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LavaGiant.__eclids;
    }
}
