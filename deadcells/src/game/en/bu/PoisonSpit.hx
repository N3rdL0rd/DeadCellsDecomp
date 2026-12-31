// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class PoisonSpit extends en.Bullet {
    public static var __eclids: Array<Int> = [48860, 1428, 38538];

    @:s public var mainColor: Int = 7503382;
    @:s public var tailColor: Int = 3329342;
    @:s public var secondaryColor: Int = 10662943;
    @:s public var lightColor: Int = 9237234;
    @:s public var dirtColor: Int = 2583863;
    @:s public var fxColor: Int = 6451747;
    public var lightPow: Float;
    public var r: Float = 0.0;
    public var rSec: Float = 0.0;
    public var sec: HSprite;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, mainColor: Int = 7503382, tailColor: Int = 3329342, secondaryColor: Int = 10662943, lightColor: Int = 9237234, dirtColor: Int = 2583863, fxColor: Int = 6451747) {
        super(from, atk, ang, 0.5, null);
        this.radius = 6.0;
        this.mainColor = mainColor;
        this.tailColor = tailColor;
        this.secondaryColor = secondaryColor;
        this.lightColor = lightColor;
        this.dirtColor = dirtColor;
        this.fxColor = fxColor;
    }

    public override function initGfx(): Void {
        super.initGfx();
        {
            var spr2: HSprite = this.spr;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rtRandom = Std.random;
            var lib2: SpriteLib = spr2.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib2.groups.exists("bodyPart") || (lib2.groups.get("bodyPart") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "bodyPart";
            }
            var var9: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("bodyPart") : LibGroup).frames.length);
            spr2.set(assetsGameElements, "bodyPart", var9);
        }
        super.colorize(this.mainColor, null);
        this.sprScaleX = this.sprScaleY = 1.5;
        super.set_sprAlpha(0.9);
        this.tail = en.BulletTail.Line(this.tailColor, 2.0, null);
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom21: ((Int) -> Int) = Std.random;
            var rtSpriteParent31: h2d.Object = null;
            var rtSpriteZero21: Int = 0;
            if (rtSpriteZero21 < 0 || !assetsGameElements2.groups.exists("bodyPart") || rtSpriteZero21 >= (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length) {
                throw "Unknown group " + "bodyPart";
            }
            var var39: Null<Int> = (rtSpriteRandom21 == null ? Std.random : rtSpriteRandom21)((assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length);
            var rtSpriteSmooth31: Null<Bool> = null;
            if (var39 == null) {
                var39 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsGameElements2, "bodyPart", var39);
            if (rtSpriteParent31 != null) {
                rtSpriteParent31.addChild(hSprite);
            }
            var pivot3: SpritePivot = hSprite.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth31 != null) {
                hSprite.smooth = rtSpriteSmooth31;
            }
            this.sec = hSprite;
        }
        var secPivot: SpritePivot = this.sec.pivot;
        secPivot.centerFactorX = 0.5;
        secPivot.centerFactorY = 0.5;
        secPivot.usingFactor = true;
        secPivot.isUndefined = false;
        this._level.scroller.addChildAt(this.sec, Const.DP_ROOM_BACK);
        var var10: Int = this.secondaryColor;
        var secColor: h3d.Vector = this.sec.color;
        var var168: Null<Float> = 1.0;
        if (var168 == null) {
            var168 = 1.0;
        }
        var var174: Int = Std.int(cast(var168, Float) * 255.0) << 24 | var10;
        secColor.x = (var174 >> 16 & 255) / 255.0;
        secColor.y = (var174 >> 8 & 255) / 255.0;
        secColor.z = (var174 & 255) / 255.0;
        secColor.w = (var174 >>> 24) / 255.0;
        var sec2: HSprite = this.sec;
        sec2.scaleX = 1.5;
        sec2.scaleY = 1.5;
        this.sec.alpha = 0.66;
        var10 = this.lightColor;
        var var206: Null<Float> = this.lightPow;
        if (var206 == null) {
            var206 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(var10, 1.2 * cast(var206, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.sec != null) {
            this.sec.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var sec2: HSprite = this.sec;
        if (sec2 != null && sec2.parent != null) {
            sec2.parent.removeChild(sec2);
        }
        this.sec = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.rotation = this.r;
        if (!this.cd._hasSetF(1811939328, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.tailPoison((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.fxColor);
        }
        this.rSec += (this.dx + this.bdx) * 0.57 * super.get_tmod();
        var sec2: HSprite = this.sec;
        sec2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        sec2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var sec3: HSprite = this.sec;
        sec3.rotation = this.rSec + 3.0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.PoisonSpit.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.0, this.mainColor, this.dirtColor);
    }
}
