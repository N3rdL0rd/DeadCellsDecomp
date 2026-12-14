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
        var customSfx: hxd.res.Sound = cast null;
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
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var74: LibGroup;
        var var22: FrameData;
        var var106: Int;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "blobbySpit") {
            spr2.groupName = "blobbySpit";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            spr2.group = var17;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var74 = lib2.currentGroup;
            } else {
                var74 = lib2.groups.get(groupName3);
            }
            if (var74 == null) {
                var22 = null;
            } else {
                var22 = var74.frames[0];
            }
            spr2.frameData = var22;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var spr3: HSprite = this.spr;
        if (Std.random(50) > 0) {
            var106 = Std.random(5);
        } else {
            var106 = 5;
        }
        spr3.setFrame(var106);
        this.sprScaleX = this.sprScaleY = 1.5;
        this.subSpr = new Array();
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements2.groups.exists("bodyPart") || (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var33: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var var8: Int = (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length;
        var8 = var33(var8);
        var var34: Null<Int> = var8;
        if (var34 == null) {
            var34 = 0;
        }
        var sub: HSprite = new HSprite(assetsGameElements2, "bodyPart", var34, null);
        if (null != null) {
            null.addChild(sub);
        }
        var subPivot: SpritePivot = sub.pivot;
        subPivot.centerFactorX = 0.0;
        subPivot.centerFactorY = 0.0;
        subPivot.usingFactor = true;
        subPivot.isUndefined = false;
        if (null != null) {
            sub.smooth = null;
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
        var var174: Float = Math.PI * Std.random(10);
        sub.posChanged = true;
        sub.rotation = var174 * 0.2;
        sub.alpha = 1.0;
        this.subSpr.push(sub);
        var assetsGameElements3: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements3.groups.exists("bodyPart") || (assetsGameElements3.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var197: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var9 = (assetsGameElements3.groups.get("bodyPart") : LibGroup).frames.length;
        var9 = var197(var9);
        var var203: Null<Int> = var9;
        if (var203 == null) {
            var203 = 0;
        }
        var sub1: HSprite = new HSprite(assetsGameElements3, "bodyPart", var203, null);
        if (null != null) {
            null.addChild(sub1);
        }
        var sub1Pivot: SpritePivot = sub1.pivot;
        sub1Pivot.centerFactorX = 0.0;
        sub1Pivot.centerFactorY = 0.0;
        sub1Pivot.usingFactor = true;
        sub1Pivot.isUndefined = false;
        if (null != null) {
            sub1.smooth = null;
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
        var var268: Float = Math.PI * Std.random(10);
        sub1.posChanged = true;
        sub1.rotation = var268 * 0.2;
        sub1.alpha = 1.0;
        this.subSpr.push(sub1);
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
        var sub: HSprite;
        super.dispose();
        var var2: Int = 0;
        var subSpr2: Array<HSprite> = cast this.subSpr;
        while (var2 < subSpr2.length) {
            sub = subSpr2[var2];
            var2++;
            if (sub != null && sub.parent != null) {
                sub.parent.removeChild(sub);
            }
            sub = null;
        }
    }

    public override function postUpdate(): Void {
        var var34: Float;
        var var42: Float;
        var var56: Float;
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        this.rotation += (this.dx + this.bdx) * 0.2 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.rotation;
        for (sub in this.subSpr) {
            sub.posChanged = true;
            if (this.spr != null) {
                var34 = this.spr.x;
            } else {
                var34 = (this.cx + this.xr) * 24.0;
            }
            sub.x = var34;
            sub.posChanged = true;
            if (this.spr != null) {
                var42 = this.spr.y;
            } else {
                var42 = (this.cy + this.yr) * 24.0;
            }
            sub.y = var42;
            var56 = sub.rotation + (this.dx + this.bdx) * 0.3 * super.get_tmod();
            sub.posChanged = true;
            sub.rotation = var56;
        }
        var cd2: tool.Cooldown = this.cd;
        var var64: Float = (0.03 + Math.random() * 0.03) * this.cd.baseFps;
        if (cd2.fastCheck.exists(1526726656)) {
            var17 = true;
        } else {
            var var70: Float = Math.ffloor(var64 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1526726656);
            if (get2 == null || var70 >= get2.frames || !false) {
                if (var70 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var70;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1526726656, var70);
                        cd2.fastCheck.set(1526726656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17) {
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
