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
import libs.misc.TType;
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
        var var13: User = (this._level == null ? null : this._level.game.user);
        this.isSealed = var13.br_numActivated() < neededRunes;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var arrow2: HSprite = this.arrow;
        if (arrow2 != null && arrow2.parent != null) {
            arrow2.parent.removeChild(arrow2);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        if (this.neededRunes > 0) {
            var assetsCommon: SpriteLib = Assets.common;
            var var11: Int = this.neededRunes - 1;
            var assetsCommon2: SpriteLib = Assets.common;
            var zero: Int = 0;
            if (zero < 0 || !assetsCommon2.groups.exists("smallDoorMeta") || (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length <= zero) {
                throw "Unknown group " + "smallDoorMeta";
            }
            var var25: Int = (assetsCommon2.groups.get("smallDoorMeta") : LibGroup).frames.length - 1;
            var var26: Int;
            if (var11 < 0) {
                var26 = 0;
            } else {
                var26 = (var25 < var11 ? var25 : var11);
            }
            var var80: Null<Int> = var26;
            var var82: Null<Float> = cast 1;
            var var84: Null<Float> = cast 1;
            var rtSpriteSmooth38: Null<Bool> = null;
            var rtSpriteParent38: h2d.Object = null;
            if (var84 == null) {
                var84 = 0.0;
            }
            if (var82 == null) {
                var82 = 0.0;
            }
            if (var80 == null) {
                var80 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsCommon, "smallDoorMeta", var80);
            if (rtSpriteParent38 != null) {
                rtSpriteParent38.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var82, Float);
            pivot2.centerFactorY = cast(var84, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth38 != null) {
                hSprite.smooth = rtSpriteSmooth38;
            }
            this.hsDoor = hSprite;
        } else {
            var var97: Null<Int> = 0;
            var var99: Null<Float> = cast 1;
            var var101: Null<Float> = cast 1;
            var rtSpriteSmooth64: Null<Bool> = null;
            var rtSpriteParent64: h2d.Object = null;
            if (var101 == null) {
                var101 = 0.0;
            }
            if (var99 == null) {
                var99 = 0.0;
            }
            if (var97 == null) {
                var97 = 0;
            }
            var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", var97);
            if (rtSpriteParent64 != null) {
                rtSpriteParent64.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var99, Float);
            pivot3.centerFactorY = cast(var101, Float);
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
        var var140: Null<Int> = 0;
        var var142: Null<Float> = cast 1;
        var var144: Null<Float> = cast 1;
        var rtSpriteSmooth95: Null<Bool> = null;
        var rtSpriteParent95: h2d.Object = null;
        if (var144 == null) {
            var144 = 0.0;
        }
        if (var142 == null) {
            var142 = 0.0;
        }
        if (var140 == null) {
            var140 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var140);
        if (rtSpriteParent95 != null) {
            rtSpriteParent95.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var142, Float);
        pivot4.centerFactorY = cast(var144, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtSpriteSmooth95 != null) {
            hSprite3.smooth = rtSpriteSmooth95;
        }
        this.hsDarkDoor = hSprite3;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var var178: Null<Int> = 0;
        var var180: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        var rtSpriteSmooth127: Null<Bool> = null;
        var rtSpriteParent127: h2d.Object = null;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var180 == null) {
            var180 = 0.0;
        }
        if (var178 == null) {
            var178 = 0;
        }
        var hSprite4: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var178);
        if (rtSpriteParent127 != null) {
            rtSpriteParent127.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var180, Float);
        pivot5.centerFactorY = cast(var42, Float);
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
        var var219: Null<Int> = 0;
        var var221: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        var rtSpriteSmooth157: Null<Bool> = null;
        var rtSpriteParent157: h2d.Object = null;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var221 == null) {
            var221 = 0.0;
        }
        if (var219 == null) {
            var219 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "smallDoorMetaRuneOn", var219);
        if (rtSpriteParent157 != null) {
            rtSpriteParent157.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var221, Float);
        pivot6.centerFactorY = cast(var47, Float);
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
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.scaleX = 0.25 * (this.isArrival ? -1 : 1);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor2: HSprite = this.hsDoor;
            if (hsDoor2 != null && hsDoor2.parent != null) {
                hsDoor2.parent.removeChild(hsDoor2);
            }
            this.hsDoor = null;
        }
        if (this.hsDarkDoor != null) {
            var hsDarkDoor2: HSprite = this.hsDarkDoor;
            if (hsDarkDoor2 != null && hsDarkDoor2.parent != null) {
                hsDarkDoor2.parent.removeChild(hsDarkDoor2);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
            this.hsFront = null;
        }
        if (this.hsIndicator != null) {
            var hsIndicator2: HSprite = this.hsIndicator;
            if (hsIndicator2 != null && hsIndicator2.parent != null) {
                hsIndicator2.parent.removeChild(hsIndicator2);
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
        var var3: User = (this._level == null ? null : this._level.game.user);
        if (var3.br_hasAny()) {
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
            var var5: User = (this._level == null ? null : this._level.game.user);
            if (!var5.br_hasAny()) {
                e.setDelayS(0.5);
            }
        }
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsIndicator2: HSprite = this.hsIndicator;
        hsIndicator2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - 1.0;
        hsIndicator2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 85.0;
        var var33: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.hsIndicator.alpha = 0.8 + var33;
        var hsFront2: HSprite = this.hsFront;
        hsFront2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsFront2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hsFront3: HSprite = this.hsFront;
        hsFront3.scaleX = this.dir;
        var hsDoor2: HSprite = this.hsDoor;
        hsDoor2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 27 * (this.isArrival ? -1 : 1);
        hsDoor2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.RunicZDoor.__eclids;
    }
}
