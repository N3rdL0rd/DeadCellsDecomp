// This file has been completely decompiled.
package en.inter.zdoor;

import cine.ClassicDiscreetDoor;
import cine.UseRunicZDoor;
import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;

class RunicZDoor extends en.inter.ZDoor {
    @:generated public static var __eclids: Array<Int> = [1594, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var hsIndicator: HSprite;
    @:s public var isArrival: Bool;
    @:s public var isOpen: Bool;
    @:s public var neededRunes: Int;
    @:s public var isSealed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, neededRunes: Int) {
        super(lvl, x, y, destMap, linkId);
        this.isArrival = isArrival;
        this.isOpen = isArrival;
        this.neededRunes = neededRunes;
        var user: User = (this._level == null ? null : this._level.game.user);
        this.isSealed = user.br_numActivated() < neededRunes;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var arrow: HSprite = this.arrow;
        if (arrow != null && arrow.parent != null) {
            arrow.parent.removeChild(arrow);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        if (this.neededRunes > 0) {
            var assetsCommon: SpriteLib = Assets.common;
            var n: Int = this.neededRunes - 1;
            var assetsCommon2: SpriteLib = Assets.common;
            var zero: Int = 0;
            if (zero < 0 || !assetsCommon2.groups.exists("smallDoorMeta") || (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length <= zero) {
                throw "Unknown group " + "smallDoorMeta";
            }
            var n2: Int = (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length - 1;
            var n3: Int;
            if (n < 0) {
                n3 = 0;
            } else {
                n3 = (n2 < n ? n2 : n);
            }
            var n4: Null<Int> = n3;
            var centerFactorX: Null<Float> = cast 1;
            var centerFactorY: Null<Float> = cast 1;
            var rtSpriteSmooth38: Null<Bool> = null;
            var rtSpriteParent38: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsCommon, "smallDoorMeta", n4);
            if (rtSpriteParent38 != null) {
                rtSpriteParent38.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth38 != null) {
                hSprite.smooth = rtSpriteSmooth38;
            }
            this.hsDoor = hSprite;
        } else {
            var n5: Null<Int> = 0;
            var centerFactorX2: Null<Float> = cast 1;
            var centerFactorY2: Null<Float> = cast 1;
            var rtSpriteSmooth64: Null<Bool> = null;
            var rtSpriteParent64: h2d.Object = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n5 == null) {
                n5 = 0;
            }
            var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", n5);
            if (rtSpriteParent64 != null) {
                rtSpriteParent64.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(centerFactorX2, Float);
            pivot3.centerFactorY = cast(centerFactorY2, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth64 != null) {
                hSprite2.smooth = rtSpriteSmooth64;
            }
            this.hsDoor = hSprite2;
        }
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var n6: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 1;
        var centerFactorY3: Null<Float> = cast 1;
        var rtSpriteSmooth95: Null<Bool> = null;
        var rtSpriteParent95: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", n6);
        if (rtSpriteParent95 != null) {
            rtSpriteParent95.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth95 != null) {
            hSprite3.smooth = rtSpriteSmooth95;
        }
        this.hsDarkDoor = hSprite3;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor: HSprite = this.hsDarkDoor;
        hsDarkDoor.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var n7: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = cast 1;
        var rtSpriteSmooth127: Null<Bool> = null;
        var rtSpriteParent127: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        var hSprite4: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", n7);
        if (rtSpriteParent127 != null) {
            rtSpriteParent127.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rtSpriteSmooth127 != null) {
            hSprite4.smooth = rtSpriteSmooth127;
        }
        this.hsFront = hSprite4;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var n8: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = 0.5;
        var rtSpriteSmooth157: Null<Bool> = null;
        var rtSpriteParent157: h2d.Object = null;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n8 == null) {
            n8 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "smallDoorMetaRuneOn", n8);
        if (rtSpriteParent157 != null) {
            rtSpriteParent157.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (rtSpriteSmooth157 != null) {
            hSprite5.smooth = rtSpriteSmooth157;
        }
        this.hsIndicator = hSprite5;
        this._level.scroller.addChildAt(this.hsIndicator, this.curLayer);
        this.hsIndicator.blendMode = h2d.BlendMode.Add;
        this.hsIndicator.set_visible(!this.isSealed);
        if (!this.isSealed) {
            var l: tool.EntityLight = super.createConfLight("RunicZDoor");
            l.offY = -28.0;
        }
        if (this.isOpen) {
            this.hsDarkDoor.set_visible(true);
            var hsDoor: HSprite = this.hsDoor;
            hsDoor.scaleX = 0.25 * (this.isArrival ? -1 : 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor: HSprite = this.hsDoor;
            if (hsDoor != null && hsDoor.parent != null) {
                hsDoor.parent.removeChild(hsDoor);
            }
            this.hsDoor = null;
        }
        if (this.hsDarkDoor != null) {
            var hsDarkDoor: HSprite = this.hsDarkDoor;
            if (hsDarkDoor != null && hsDarkDoor.parent != null) {
                hsDarkDoor.parent.removeChild(hsDarkDoor);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront: HSprite = this.hsFront;
            if (hsFront != null && hsFront.parent != null) {
                hsFront.parent.removeChild(hsFront);
            }
            this.hsFront = null;
        }
        if (this.hsIndicator != null) {
            var hsIndicator: HSprite = this.hsIndicator;
            if (hsIndicator != null && hsIndicator.parent != null) {
                hsIndicator.parent.removeChild(hsIndicator);
            }
            this.hsIndicator = null;
        }
    }

    public override function getClueIconId(forMap: Bool): String {
        if (!forMap) {
            return null;
        }
        return super.getClueIconId(forMap);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.isOpen && !this.isOutOfGame && this.visible);
        }
        if (this.hsIndicator != null) {
            this.hsIndicator.set_visible(!this.isSealed && !this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        if (!this.isSealed) {
            super.minimapTracking();
        }
    }

    public override function enter(h: en.Hero): Void {
        if (this.isSealed) {
            new ClassicDiscreetDoor(h, this, function() {
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user.br_hasAny()) {
            if (this.neededRunes > 1) {
                this.popError(GetText.inlineL113(Lang.t, "::n:: cellules de boss requises", { _n: this.neededRunes }), null);
            } else {
                this.popError(GetText.inlineL113(Lang.t, "1 cellule de boss requise", null), null);
            }
        }
    });
        } else {
            new UseRunicZDoor(h, this, function() {
                cine.LevelTransition.gotoSub(this.destMap, this.linkId);
            });
        }
    }

    public function open(): Void {
        this.isOpen = true;
        this.hsDarkDoor.set_visible(true);
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.hsDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.scaleX = cast(_setV, Float);
    }, null, 0.08 * (this.isArrival ? -1 : 1), TType.TLinear, 100.0);
        _tween.end(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.hsDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.scaleX = cast(_setV, Float);
        }, null, 0.25 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1050.0);
    });
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.isSealed) {
            var user: User = (this._level == null ? null : this._level.game.user);
            if (!user.br_hasAny()) {
                e.setDelayS(0.5);
            }
        }
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsIndicator: HSprite = this.hsIndicator;
        hsIndicator.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - 1.0;
        hsIndicator.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 85.0;
        var value: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.hsIndicator.alpha = 0.8 + value;
        var hsFront2: HSprite = this.hsFront;
        hsFront2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsFront2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hsFront3: HSprite = this.hsFront;
        hsFront3.scaleX = this.dir;
        var hsDoor: HSprite = this.hsDoor;
        hsDoor.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 27 * (this.isArrival ? -1 : 1);
        hsDoor.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.RunicZDoor.__eclids;
    }
}
