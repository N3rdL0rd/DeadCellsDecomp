// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class EnemyPoisonGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [21430, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.EnemyPoisonGrenade);

    public var r: Float;
    public var rSec: Float;
    public var sec: HSprite;

    public function new(from: Entity, timerS: Null<Float> = 3.0) {
        this.rSec = 0.0;
        this.r = 0.0;
        super(from, timerS);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var81: LibGroup;
        var var85: LibGroup;
        var var27: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var lib2: SpriteLib = spr2.lib;
        if (0 < 0 || !lib2.groups.exists("bodyPart") || (lib2.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var19: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var var9: Int = (lib2.groups.get("bodyPart") : LibGroup).frames.length;
        var9 = var19(var9);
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
        if (spr2.groupName != "bodyPart") {
            spr2.groupName = "bodyPart";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib4: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var81 = lib4.currentGroup;
            } else {
                var81 = lib4.groups.get(groupName2);
            }
            spr2.group = var81;
            var lib3: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var85 = lib3.currentGroup;
            } else {
                var85 = lib3.groups.get(groupName3);
            }
            if (var85 == null) {
                var27 = null;
            } else {
                var27 = var85.frames[var9];
            }
            spr2.frameData = var27;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}($var9)';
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
            spr2.setFrame(var9);
        } else {
            spr2.setEmptyTexture();
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        super.colorize(7503382, null);
        this.sprScaleX = this.sprScaleY = 1.8;
        super.set_sprAlpha(0.9);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (0 < 0 || !assetsGameElements2.groups.exists("bodyPart") || (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "bodyPart";
        }
        var var142: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
        var9 = (assetsGameElements2.groups.get("bodyPart") : LibGroup).frames.length;
        var9 = var142(var9);
        var var38: Null<Int> = var9;
        if (var38 == null) {
            var38 = 0;
        }
        var hSprite: HSprite = new HSprite(assetsGameElements2, "bodyPart", var38, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sec = hSprite;
        var secPivot: SpritePivot = this.sec.pivot;
        secPivot.centerFactorX = 0.5;
        secPivot.centerFactorY = 0.5;
        secPivot.usingFactor = true;
        secPivot.isUndefined = false;
        this._level.scroller.addChildAt(this.sec, Const.DP_ROOM_BACK);
        var secColor: h3d.Vector = this.sec.color;
        var var164: Null<Float> = 1.0;
        if (var164 == null) {
            var164 = 1.0;
        }
        var var10: Int = Std.int(cast(var164, Float) * 255.0) << 24 | 10662943;
        secColor.x = (var10 >> 16 & 255) / 255.0;
        secColor.y = (var10 >> 8 & 255) / 255.0;
        secColor.z = (var10 & 255) / 255.0;
        secColor.w = (var10 >>> 24) / 255.0;
        var sec2: HSprite = this.sec;
        sec2.posChanged = true;
        sec2.scaleX = 1.8;
        sec2.posChanged = true;
        sec2.scaleY = 1.8;
        this.sec.alpha = 0.66;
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
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var79: Float;
        var var88: Float;
        super.postUpdate();
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.r;
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1811939328)) {
            var11 = true;
        } else {
            var var35: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1811939328);
            if (get2 == null || !(var35 < get2.frames) || !false) {
                if (var35 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1811939328, var35);
                        cd2.fastCheck.set(1811939328, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            this._level.fx.tailPoison((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 6451747);
        }
        this.rSec += (this.dx + this.bdx) * 0.57 * super.get_tmod();
        var sec2: HSprite = this.sec;
        sec2.posChanged = true;
        if (this.spr != null) {
            var79 = this.spr.x;
        } else {
            var79 = (this.cx + this.xr) * 24.0;
        }
        sec2.x = var79;
        sec2.posChanged = true;
        if (this.spr != null) {
            var88 = this.spr.y;
        } else {
            var88 = (this.cy + this.yr) * 24.0;
        }
        sec2.y = var88;
        var sec3: HSprite = this.sec;
        sec3.posChanged = true;
        sec3.rotation = this.rSec + 3.0;
    }

    public override function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        super.throwUsingFakePhysics(cx, cy);
        this.curvePow *= 2.0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyPoisonGrenade.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.EnemyPoisonGrenade.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.r = 0.0;
        this.rSec = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
