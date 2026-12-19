// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.Outline;
class SlicePart extends Entity {
    public static var SLICE_MASK_WID: Int = 50;
    public static var SLICE_MASK_HEI: Int = 50;
    public static var VISIBLE_COLOR: Int = -1;
    public static var HIDE_COLOR: Int = 0;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.SlicePart);
    public static var __eclids: Array<Int> = [51505, 38538];

    public var alphaMap: h3d.shader.AlphaMap;
    public var baseSpr: HSprite;
    public var baseDepth: Int;
    public var baseEn: Entity;
    public var inverted: Bool;
    public var isUnderSliceLine: ((Int, Int) -> Bool);

    public function new(lvl: pr.Level, x: Float, y: Float, e: Entity, inverted: Bool = false, depth: Null<Int>, sliceFunc: ((Int, Int) -> Bool)) {
        this.isUnderSliceLine = (y, x) -> true;
        this.inverted = false;
        this.baseSpr = e.spr;
        this.baseEn = e;
        super(lvl, 0, 0);
        var var33: Int = (e.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var33) {
            this.onDirChange(var33);
        }
        this.dir = var33;
        super.setPosPixel(x, y);
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.disableRepellingForS(99999.0, null);
        this.baseWeight = 0.0;
        this.frict = 1.0;
        this.collisionMode = CollisionMode.None;
        this.radius = 3.5999999999999996;
        this.hei = this.radius * 2.0;
        this.inverted = inverted;
        var var48: Int;
        if (depth != null) {
            var48 = cast(depth, Int);
        } else {
            var48 = Const.DP_ROOM_MAIN;
        }
        this.baseDepth = var48;
        this.isUnderSliceLine = sliceFunc;
        var aliveDuration: Float = 5.0 + Math.random() * 3.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, aliveDuration * this.cd.baseFps, false);
        this.colLayer = 0;
    }

    public override function get_targetSprPosX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_targetSprPosY(): Float {
        var var5: Float = this.cy + this.yr;
        var var8: Float;
        if (this.inverted) {
            var8 = 0.0;
        } else {
            var8 = this.hei;
        }
        return var5 * 24.0 + var8;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.baseSpr.lib, this.baseSpr.groupName, this.baseSpr.pivot.centerFactorX, this.baseSpr.pivot.centerFactorY, this.baseDepth, null, null, null);
        var sprLib3: SpriteLib = this.spr.lib;
        var sprGroupName: String = this.spr.groupName;
        var var14: LibGroup;
        if (sprGroupName == null) {
            var14 = sprLib3.currentGroup;
        } else {
            var14 = sprLib3.groups.get(sprGroupName);
        }
        var sprFrameData: FrameData;
        if (var14 == null) {
            sprFrameData = null;
        } else {
            sprFrameData = var14.frames[0];
        }
        var t: h3d.mat.Texture = this.generateSliceMask();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        t.set_filter(h3d.mat.Filter.Nearest);
        this.alphaMap = new h3d.shader.AlphaMap(t);
        var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale__;
        var sprLib: SpriteLib = this.spr.lib;
        if (sprLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var sprLib2: SpriteLib = this.spr.lib;
        if (sprLib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var var70: Float = sprLib2.pages[0].height / sprFrameData.hei;
        alphaMapUvScale__.x = sprLib.pages[0].width / sprFrameData.wid;
        alphaMapUvScale__.y = var70;
        alphaMapUvScale__.z = 0.0;
        alphaMapUvScale__.w = 1.0;
        var modulX: Float = Math.max(sprFrameData.wid, sprFrameData.x) % Math.min(sprFrameData.wid, sprFrameData.x);
        var modulY: Float = Math.max(sprFrameData.hei, sprFrameData.y) % Math.min(sprFrameData.hei, sprFrameData.y);
        var alphaMapUvDelta__: h3d.Vector = this.alphaMap.uvDelta__;
        alphaMapUvDelta__.x = -modulX / sprFrameData.wid;
        alphaMapUvDelta__.y = -modulY / sprFrameData.hei;
        alphaMapUvDelta__.z = 0.0;
        alphaMapUvDelta__.w = 1.0;
        (cast this.spr.addShader(this.alphaMap) : h3d.shader.AlphaMap);
        if (this.baseSpr.shaders != null) {
            var var119: hxsl.ShaderList = this.baseSpr.shaders;
            while (var119 != null) {
                var s: hxsl.Shader;
                s = var119.s;
                var next2: hxsl.ShaderList;
                next2 = var119.next;
                var119 = var119.next;
                if (!Std.is(s, Outline)) {
                    this.spr.addShader(s);
                }
            }
        }
        this.hei = sprFrameData.hei / 2.0;
        this.radius = sprFrameData.wid / 2.0;
        super.set_easeSpritePos(true);
    }

    public function generateSliceMask(): h3d.mat.Texture {
        var p: hxd.Pixels = hxd.Pixels.alloc(en.SlicePart.SLICE_MASK_WID, en.SlicePart.SLICE_MASK_HEI, hxd.PixelFormat.BGRA);
        if (this.isUnderSliceLine == null) {
            this.isUnderSliceLine = (y, x) -> y >= x;
        }
        var wid: Int = en.SlicePart.SLICE_MASK_WID;
        var var18: Int = 0;
        while (var18 < wid) {
            var x: Int = var18;
            var18++;
            var var9: Int = 0;
            var hei: Int = en.SlicePart.SLICE_MASK_HEI;
            while (var9 < hei) {
                var y: Int = var9;
                var9++;
                var var24: Bool;
                if (this.inverted) {
                    var24 = !this.isUnderSliceLine(y, x);
                } else {
                    var24 = this.isUnderSliceLine(y, x);
                }
                if (var24) {
                    p.setPixel(x, y, en.SlicePart.VISIBLE_COLOR);
                } else {
                    p.setPixel(x, y, en.SlicePart.HIDE_COLOR);
                }
            }
        }
        return h3d.mat.Texture.fromPixels(p, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap;
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                var var30: LevelMap;
                if (this._level == null) {
                    var30 = null;
                } else {
                    var30 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var32: Int;
                var32 = this.cy + 1;
                var var55: LevelMap;
                var var57: Int;
                var var58: Int;
                if (cx2 < 0 || cx2 >= var30.wid || var32 < 0 || var32 >= var30.hei || var30.collisions[cx2 + var32 * var30.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var55 = null;
                            } else {
                                var55 = this._level.map;
                            }
                            var57 = this.cx;
                            var58 = this.cy;
                            var19 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var55 = null;
                        } else {
                            var55 = this._level.map;
                        }
                        var57 = this.cx;
                        var58 = this.cy;
                        var19 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19 && !this.cd.fastCheck.exists(1331691520)) {
            var spr2: HSprite = this.spr;
            var var80: Float = spr2.rotation + this.dx * 0.05 * super.get_tmod();
            spr2.posChanged = true;
            spr2.rotation = var80;
            var spr3: HSprite = this.spr;
            var var83: Float = this.spr.rotation;
            while (var83 < -3.141592653589793) {
                var83 += 6.283185307179586;
            }
            while (var83 > 3.141592653589793) {
                var83 -= 6.283185307179586;
            }
            spr3.posChanged = true;
            spr3.rotation = var83;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            var var99: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
            this.sprScaleX = this.sprScaleY = var99 * 0.993;
            if ((this.sprScaleX + this.sprScaleY) * 0.5 <= 0.2) {
                super.destroy();
            }
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.isOutOfGame) {
            super.destroy();
        }
    }

    public override function getCLID(): Int {
        return en.SlicePart.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.inverted = false;
        this.isUnderSliceLine = (y, x) -> true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SlicePart.__eclids;
    }
}
