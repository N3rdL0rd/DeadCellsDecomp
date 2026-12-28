// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class BlobbySpit extends en.Bullet {
    public static var __eclids: Array<Int> = [55061, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BlobbySpit);

    public var trailColor1: Int;
    public var trailColor2: Int;
    public var rotation: Float;
    public var subSpr: Array<HSprite>;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, customSfxName: String) {
        var customSfx: hxd.res.Sound;
        this.rotation = 0.0;
        super(from, atk, ang, spd, null);
        this.radius = 12.0;
        if (customSfxName != null && customSfxName.length > 0) {
            try {
                customSfx = hxd.Res.load(customSfxName).toSound();
                this.blockSound = customSfx;
                this.hitSound = customSfx;
            } catch (var12:Dynamic) {
                this.hitSound = this.blockSound = null;
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "blobbySpit");
        var spr3: HSprite = this.spr;
        spr3.setFrame(((Std.random(50) > 0 ? Std.random(5) : 5)));
        this.sprScaleX = this.sprScaleY = 1.5;
        this.subSpr = new Array();
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom10: ((Int) -> Int) = Std.random;
            var rtSpriteParent20: h2d.Object<Dynamic> = null;
            var frameZero: Int = 0;
            if (frameZero < 0 || !assetsGameElements2.groups.exists("bodyPart") || frameZero >= (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length) {
                throw "Unknown group " + "bodyPart";
            }
            var var34: Null<Int> = (rtSpriteRandom10 == null ? Std.random : rtSpriteRandom10)((assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length);
            var rtSpriteSmooth20: Null<Bool> = null;
            if (var34 == null) {
                var34 = 0;
            }
            var sub: HSprite = new HSprite(assetsGameElements2, "bodyPart", var34);
            if (rtSpriteParent20 != null) {
                rtSpriteParent20.addChild(sub);
            }
            var subPivot: SpritePivot = sub.pivot;
            subPivot.centerFactorX = 0.0;
            subPivot.centerFactorY = 0.0;
            subPivot.usingFactor = true;
            subPivot.isUndefined = false;
            if (rtSpriteSmooth20 != null) {
                sub.smooth = rtSpriteSmooth20;
            }
            this._level.scroller.addChildAt(sub, Const.DP_ROOM_BACK);
            var subPivot2: SpritePivot = sub.pivot;
            subPivot2.centerFactorX = 0.5;
            subPivot2.centerFactorY = 0.5;
            subPivot2.usingFactor = true;
            subPivot2.isUndefined = false;
            var subColor: h3d.Vector = sub.color;
            var var42: Null<Float> = 1.0;
            if (var42 == null) {
                var42 = 1.0;
            }
            var var9: Int = Std.int(cast(var42, Float) * 255.0) << 24 | 2065076;
            subColor.x = (var9 >> 16 & 255) / 255.0;
            subColor.y = (var9 >> 8 & 255) / 255.0;
            subColor.z = (var9 & 255) / 255.0;
            subColor.w = (var9 >>> 24) / 255.0;
            sub.posChanged = true;
            sub.scaleX = 1.8;
            sub.posChanged = true;
            sub.scaleY = 1.8;
            var var174: Float = Math.PI * Std.random(10) * 0.2;
            sub.posChanged = true;
            sub.rotation = var174;
            sub.alpha = 1.0;
            this.subSpr.push(sub);
        }
        {
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            var rtSpriteRandom58: ((Int) -> Int) = Std.random;
            var rtSpriteParent68: h2d.Object<Dynamic> = null;
            var rtSpriteZero58: Int = 0;
            if (rtSpriteZero58 < 0 || !assetsGameElements3.groups.exists("bodyPart") || rtSpriteZero58 >= (assetsGameElements3.groups.get("bodyPart") : LibGroup).frames.length) {
                throw "Unknown group " + "bodyPart";
            }
            var var203: Null<Int> = (rtSpriteRandom58 == null ? Std.random : rtSpriteRandom58)((assetsGameElements3.groups.get("bodyPart") : LibGroup).frames.length);
            var rtSpriteSmooth68: Null<Bool> = null;
            if (var203 == null) {
                var203 = 0;
            }
            var sub1: HSprite = new HSprite(assetsGameElements3, "bodyPart", var203);
            if (rtSpriteParent68 != null) {
                rtSpriteParent68.addChild(sub1);
            }
            var sub1Pivot: SpritePivot = sub1.pivot;
            sub1Pivot.centerFactorX = 0.0;
            sub1Pivot.centerFactorY = 0.0;
            sub1Pivot.usingFactor = true;
            sub1Pivot.isUndefined = false;
            if (rtSpriteSmooth68 != null) {
                sub1.smooth = rtSpriteSmooth68;
            }
            this._level.scroller.addChildAt(sub1, Const.DP_ROOM_BACK);
            var sub1Pivot2: SpritePivot = sub1.pivot;
            sub1Pivot2.centerFactorX = 0.5;
            sub1Pivot2.centerFactorY = 0.5;
            sub1Pivot2.usingFactor = true;
            sub1Pivot2.isUndefined = false;
            var sub1Color: h3d.Vector = sub1.color;
            var var225: Null<Float> = 1.0;
            if (var225 == null) {
                var225 = 1.0;
            }
            var var235: Int = Std.int(cast(var225, Float) * 255.0) << 24 | 2065076;
            sub1Color.x = (var235 >> 16 & 255) / 255.0;
            sub1Color.y = (var235 >> 8 & 255) / 255.0;
            sub1Color.z = (var235 & 255) / 255.0;
            sub1Color.w = (var235 >>> 24) / 255.0;
            sub1.posChanged = true;
            sub1.scaleX = 1.8;
            sub1.posChanged = true;
            sub1.scaleY = 1.8;
            var var268: Float = Math.PI * Std.random(10) * 0.2;
            sub1.posChanged = true;
            sub1.rotation = var268;
            sub1.alpha = 1.0;
            this.subSpr.push(sub1);
        }
        var var276: Null<Float> = 2.0;
        if (var276 == null) {
            var276 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1161471, 1.2 * cast(var276, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (sub in this.subSpr) {
            if (sub != null) {
                sub.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var var2: Int = 0;
        var subSpr2: Array<HSprite> = cast this.subSpr;
        while (var2 < subSpr2.length) {
            var sub: HSprite;
            sub = subSpr2[var2];
            var2++;
            if (sub != null && sub.parent != null) {
                sub.parent.removeChild(sub);
            }
            sub = null;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.rotation += (this.dx + this.bdx) * 0.2 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.rotation;
        for (sub in this.subSpr) {
            sub.posChanged = true;
            sub.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
            sub.posChanged = true;
            sub.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
            var var56: Float = sub.rotation + (this.dx + this.bdx) * 0.3 * super.get_tmod();
            sub.posChanged = true;
            sub.rotation = var56;
        }
        var cd: tool.Cooldown = this.cd;
        if (!cd._hasSetF(1526726656, (0.03 + Math.random() * 0.03) * cd.baseFps, false)) {
            this._level.fx.slimeTrail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, this.trailColor1, this.trailColor2);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BlobbySpit.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.BlobbySpit.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.rotation = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
