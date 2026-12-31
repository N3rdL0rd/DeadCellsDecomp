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
    @:generated public static var __eclids: Array<Int> = [51505, 38538];

    public var alphaMap: h3d.shader.AlphaMap;
    public var baseSpr: HSprite;
    public var baseDepth: Int;
    public var baseEn: Entity;
    public var inverted: Bool = false;
    public var isUnderSliceLine: ((Int, Int) -> Bool) = (y, x) -> true;

    public function new(lvl: pr.Level, x: Float, y: Float, e: Entity, inverted: Bool = false, depth: Null<Int>, sliceFunc: ((Int, Int) -> Bool)) {
        this.baseSpr = e.spr;
        this.baseEn = e;
        super(lvl, 0, 0);
        var dir: Int = (e.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var depth2: Int = (depth != null ? cast(depth, Int) : Const.DP_ROOM_MAIN);
        this.baseDepth = depth2;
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
        var value: Float = this.cy + this.yr;
        var hei: Float = (this.inverted ? 0.0 : this.hei);
        return value * 24.0 + hei;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.baseSpr.lib, this.baseSpr.groupName, this.baseSpr.pivot.centerFactorX, this.baseSpr.pivot.centerFactorY, this.baseDepth, null, null, null);
        var sprLib3: SpriteLib = this.spr.lib;
        var sprGroupName: String = this.spr.groupName;
        var currentGroup: LibGroup = (sprGroupName == null ? sprLib3.currentGroup : sprLib3.groups.get(sprGroupName));
        var sprFrameData: FrameData = (currentGroup == null ? null : currentGroup.frames[0]);
        var t: h3d.mat.Texture = this.generateSliceMask();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        t.set_filter(h3d.mat.Data.Filter.Nearest);
        this.alphaMap = new h3d.shader.AlphaMap(t);
        var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale;
        var sprLib: SpriteLib = this.spr.lib;
        if (sprLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var sprLib2: SpriteLib = this.spr.lib;
        if (sprLib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var y: Float = sprLib2.pages[0].height / sprFrameData.hei;
        alphaMapUvScale__.x = sprLib.pages[0].width / sprFrameData.wid;
        alphaMapUvScale__.y = y;
        alphaMapUvScale__.z = 0.0;
        alphaMapUvScale__.w = 1.0;
        var modulX: Float = Math.max(sprFrameData.wid, sprFrameData.x) % Math.min(sprFrameData.wid, sprFrameData.x);
        var modulY: Float = Math.max(sprFrameData.hei, sprFrameData.y) % Math.min(sprFrameData.hei, sprFrameData.y);
        alphaMapUvScale__ = this.alphaMap.uvDelta;
        alphaMapUvScale__.x = -modulX / sprFrameData.wid;
        alphaMapUvScale__.y = -modulY / sprFrameData.hei;
        alphaMapUvScale__.z = 0.0;
        alphaMapUvScale__.w = 1.0;
        (cast this.spr.addShader(this.alphaMap) : h3d.shader.AlphaMap);
        if (this.baseSpr.shaders != null) {
            var shaders: hxsl.ShaderList = this.baseSpr.shaders;
            var end: hxsl.ShaderList = null;
            while (shaders != end) {
                var s: hxsl.Shader = shaders.s;
                shaders = shaders.next;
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
        var n: Int = 0;
        while (n < wid) {
            var x: Int = n;
            n++;
            var n2: Int = 0;
            var hei: Int = en.SlicePart.SLICE_MASK_HEI;
            while (n2 < hei) {
                var y: Int = n2;
                n2++;
                var isUnderSliceLine: Bool = (this.inverted ? !this.isUnderSliceLine(y, x) : this.isUnderSliceLine(y, x));
                if (isUnderSliceLine) {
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(1331691520)) {
            var spr2: HSprite = this.spr;
            var rotation: Float = spr2.rotation + this.dx * 0.05 * super.get_tmod();
            spr2.rotation = rotation;
            var spr3: HSprite = this.spr;
            var rotation2: Float = this.spr.rotation;
            while (rotation2 < -3.141592653589793) {
                rotation2 += 6.283185307179586;
            }
            while (rotation2 > 3.141592653589793) {
                rotation2 -= 6.283185307179586;
            }
            spr3.rotation = rotation2;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            var rtMotionSelf = this;
            rtMotionSelf.sprScaleX = rtMotionSelf.sprScaleY = (rtMotionSelf.sprScaleX + rtMotionSelf.sprScaleY) * 0.5 * 0.993;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.SlicePart.__eclids;
    }
}
