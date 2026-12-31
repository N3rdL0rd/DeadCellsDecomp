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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var lavaBg: Null<Int>;
        if (levelMap != null) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap2.biome != null) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap3.biome.lavaBg == null) {
                    lavaBg = 9115141;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    lavaBg = levelMap4.biome.lavaBg;
                }
            } else {
                lavaBg = 9115141;
            }
        } else {
            lavaBg = 9115141;
        }
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | cast(lavaBg, Int);
        sprColor.x = (color >> 16 & 255) / 255.0;
        sprColor.y = (color >> 8 & 255) / 255.0;
        sprColor.z = (color & 255) / 255.0;
        sprColor.w = (color >>> 24) / 255.0;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "lavaSurface", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.surface = hSprite;
        this._level.scroller.addChildAt(this.surface, Const.DP_FOREGROUND);
        var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
        var lavaSurface: Null<Int>;
        if (levelMap5 != null) {
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap6.biome != null) {
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap7.biome.lavaBg == null) {
                    lavaSurface = 16567075;
                } else {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    lavaSurface = levelMap8.biome.lavaSurface;
                }
            } else {
                lavaSurface = 16567075;
            }
        } else {
            lavaSurface = 16567075;
        }
        var surfaceColor: h3d.Vector = this.surface.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | cast(lavaSurface, Int);
        surfaceColor.x = (color2 >> 16 & 255) / 255.0;
        surfaceColor.y = (color2 >> 8 & 255) / 255.0;
        surfaceColor.z = (color2 & 255) / 255.0;
        surfaceColor.w = (color2 >>> 24) / 255.0;
        this.surface.blendMode = h2d.BlendMode.Add;
    }

    public override function init(): Void {
        super.init();
    }

    public override function dispose(): Void {
        super.dispose();
        var surface: HSprite = this.surface;
        if (surface != null && surface.parent != null) {
            surface.parent.removeChild(surface);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var cwidPx: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr3.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr3.rawTile.width;
            var rawTileHeight: Float = spr3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr3.pivot.coordX);
                iPoint.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = iPoint.x;
        spr3.rawTile.dy = iPoint.y;
        spr2.scaleX = cwidPx / spr3.rawTile.width;
        var spr4: HSprite = this.spr;
        var value: Float = (this.chei + this.overflowTarget * this.overflowCoeff) * 24.0;
        var spr5: HSprite = this.spr;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr5.pivot.coordX + realX3);
                iPoint.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    iPoint.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr5.rawTile.width;
            var rawTileHeight2: Float = spr5.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr5.pivot.coordX);
                iPoint.y = -Std.int(spr5.pivot.coordY);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth2 * spr5.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight2 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = iPoint.x;
        spr5.rawTile.dy = iPoint.y;
        spr4.scaleY = value / spr5.rawTile.height;
        var spr6: HSprite = this.spr;
        spr6.x = this.cx * 24;
        spr6.y = (this.cy - this.overflowTarget * this.overflowCoeff) * 24.0;
        var surface2: HSprite = this.surface;
        surface2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        surface2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var surface3: HSprite = this.surface;
        var cwidPx2: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
        if (!surface4.destroyed && surface4.lib != null && surface4.groupName != null && surface4.frameData != null) {
            var frameData4: FrameData = surface4.frameData;
            surface4.rawTile.setPosition(frameData4.x, frameData4.y);
            surface4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(surface4.pivot.coordX + realX4);
                iPoint.y = -Std.int(surface4.pivot.coordY + realY4);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid4 * surface4.pivot.centerFactorX + realX4);
                    iPoint.y = -Std.int(realHei4 * surface4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = surface4.rawTile.width;
            var rawTileHeight3: Float = surface4.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(surface4.pivot.coordX);
                iPoint.y = -Std.int(surface4.pivot.coordY);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth3 * surface4.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight3 * surface4.pivot.centerFactorY);
                }
            }
        }
        surface4.rawTile.dx = iPoint.x;
        surface4.rawTile.dy = iPoint.y;
        surface3.scaleX = cwidPx2 / surface4.rawTile.width;
        if (!this.cd.hasSetS("lavaFx", 0.06, false)) {
            var fx2: Fx = this._level.fx;
            fx2.lavaGiant((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), this.cwid * 24, this.chei * 24);
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                var viewport: Viewport;
                viewport = this._level.viewport;
                var xPx: Float;
                xPx = (this.cx + this.xr) * 24.0;
                var centerY: Float;
                centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var onScreenPadding: Int;
                onScreenPadding = this.onScreenPadding;
                if (!(viewport.x + (viewport.wid >> 1) + onScreenPadding < xPx) && !(xPx + this.cwid * 24 < viewport.x - (viewport.wid >> 1) - onScreenPadding)) {
                    if (!(viewport.y + (viewport.hei >> 1) + onScreenPadding < centerY) && !(centerY + this.chei * 24 < viewport.y - (viewport.hei >> 1) - onScreenPadding)) {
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
            for (e in (cast this._level.entitiesByClass.get(38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed && (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower))) {
                    var overflowHei: Float;
                    overflowHei = this.overflowTarget * this.overflowCoeff;
                    if (e.cx >= this.cx && e.cx < this.cx + this.cwid && (e.cy + e.yr) * 24.0 >= (this.cy - overflowHei) * 24.0 && (e.cy + e.yr) * 24.0 < (this.cy + this.chei + overflowHei) * 24.0) {
                        if (!e.cd.hasSetS("giantLava", 0.8, false)) {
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
