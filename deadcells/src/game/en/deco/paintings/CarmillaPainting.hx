// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class CarmillaPainting extends en.deco.paintings.LoopPainting {
    public static var __eclids: Array<Int> = [42164, 33972, 19924, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.paintings.CarmillaPainting);

    public var eyeLeft: en.deco.paintings.CarmillaPainting.CarmillaEye;
    public var eyeRight: en.deco.paintings.CarmillaPainting.CarmillaEye;

    public function new(lvl: pr.Level, x: Int, y: Int, _speed: Float) {
        super(lvl, x, y, "animatedPainting/wallJunk_Carmilla", _speed, true);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.eyeLeft = new en.deco.paintings.CarmillaPainting.CarmillaEye(this._level);
        this.eyeRight = new en.deco.paintings.CarmillaPainting.CarmillaEye(this._level);
    }

    public override function dispose(): Void {
        super.dispose();
        this.eyeLeft.dispose();
        this.eyeRight.dispose();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.eyeLeft.updateLastSprPos();
        this.eyeRight.updateLastSprPos();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hero: en.Hero = pr.Game.ME.hero;
        var r: Float = this._level.accu * 0.5;
        this.eyeLeft.track(hero, r);
        this.eyeRight.track(hero, r);
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.setEyesPos();
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.setEyesPos();
    }

    public function setEyesPos(): Void {
        var eyeCenterX: Float = (this.cx + this.xr) * 24.0 - 1.0;
        var eyeCenterY: Float = (this.cy + this.yr) * 24.0 + 9.5;
        if (this.eyeLeft != null) {
            this.eyeLeft.setPos(eyeCenterX, eyeCenterX - 8.0, eyeCenterY);
        }
        if (this.eyeRight != null) {
            this.eyeRight.setPos(eyeCenterX, eyeCenterX + 8.0, eyeCenterY);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.CarmillaPainting.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.paintings.CarmillaPainting.__clid;
    }
}

class CarmillaEye {
    public var spr: HSprite;
    public var posX: Float;
    public var posY: Float;
    public var refX: Float;
    public var targetSprPosX: Float;
    public var targetSprPosY: Float;
    public var lastSprPosX: Float;
    public var lastSprPosY: Float;

    public function new(level_: pr.Level) {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        var var3: Null<Int> = 0;
        var var6: Null<Float> = 0.5;
        var var7: Null<Float> = 0.5;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestHeadEye", var3, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.spr = hSprite;
        this.spr.set_colorAdd(new h3d.Vector(153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 255.0 * 0.00392156862745098));
        level_.scroller.addChildAt(this.spr, Const.DP_ROOM_WALLS);
        level_.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        this.lastSprPosX = this.posX;
        this.lastSprPosY = this.posY;
    }

    public function dispose(): Void {
        var spr2: HSprite = this.spr;
        if (spr2 != null && spr2.parent != null) {
            spr2.parent.removeChild(spr2);
        }
    }

    public function track(h: en.Hero, r: Float): Void {
        this.targetSprPosX = this.posX;
        this.targetSprPosY = this.posY;
        var var12: Bool;
        if (h.canBeDetected()) {
            var refX2: Float = this.refX;
            var posY2: Float = this.posY;
            var var20: Float = (h.cx + h.xr) * 24.0;
            var var28: Float = (h.cy + h.yr) * 24.0 - h.hei * 0.5;
            var12 = Math.sqrt((var20 - refX2) * (var20 - refX2) + (var28 - posY2) * (var28 - posY2)) <= 240.0;
        } else {
            var12 = false;
        }
        if (var12) {
            var ang: Float = Math.atan2(this.posY - ((h.cy + h.yr) * 24.0 - h.hei * 0.5), this.refX - (h.cx + h.xr) * 24.0) + Math.PI;
            this.targetSprPosX += Math.cos(ang) * 3.0;
            this.targetSprPosY += Math.sin(ang) * 3.0;
        }
        var spr2: HSprite = this.spr;
        var lastSprPosX2: Float = this.lastSprPosX;
        spr2.posChanged = true;
        spr2.x = (this.targetSprPosX - lastSprPosX2) * r + lastSprPosX2;
        var spr3: HSprite = this.spr;
        var lastSprPosY2: Float = this.lastSprPosY;
        spr3.posChanged = true;
        spr3.y = (this.targetSprPosY - lastSprPosY2) * r + lastSprPosY2;
    }

    public function updateLastSprPos(): Void {
        this.lastSprPosX = this.targetSprPosX;
        this.lastSprPosY = this.targetSprPosY;
    }

    public function setPos(refX: Float, posX: Float, posY: Float): Void {
        this.refX = refX;
        this.posX = posX;
        this.posY = posY;
    }
}
