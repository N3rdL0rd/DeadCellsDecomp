// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;

class UpgradeCell extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var proc: Pkg_libs_Process;
    public var outers: Array<HSprite>;
    public var cores: Array<HSprite>;
    public var coreLight: HSprite;
    public var center: Bool;
    public var cellScale: Float;
    public var coreColor: Int;
    public var outColor: Int;
    public var id: Int;
    public var radius: Int;

    public function new(p: Pkg_libs_Process, center: Null<Bool> = true, scale: Null<Float> = 1.0, colorOverride: Null<Int>) {
        super(null);
        this.cellScale = cast(scale, Float);
        this.center = cast(center, Bool);
        this.proc = p.createChildProcess(null, null, null);
        this.proc.onUpdateCb = this.update;
        this.id = Std.random(999);
        this.radius = Assets.gameElements.getTile("cytoplasm", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        var var15: Int = Color.brightnessInt(8060927, 0.2);
        this.coreColor = var15;
        if (colorOverride == null) {
            var15 = 1493733;
        } else {
            var15 = cast(colorOverride, Int);
        }
        this.outColor = var15;
        var var26: Array<HSprite> = ([] : Array<HSprite>);
        var26[4] = cast null;
        this.outers = var26;
        var outersLength: Int = this.outers.length;
        var e: HSprite;
        for (i in 0...outersLength) {
            var var24: Null<Int>;
            var24 = 0;
            var var9: Null<Float>;
            var9 = 0.5;
            var var35: Null<Float>;
            var35 = 0.5;
            if (var35 == null) {
                var35 = 0.0;
            }
            if (var9 == null) {
                var9 = 0.0;
            }
            if (var24 == null) {
                var24 = 0;
            }
            e = new HSprite(Assets.gameElements, "cytoplasm", var24, null);
            var zzParent0: h2d.Object<Dynamic> = null;
            if (zzParent0 != null) {
                zzParent0.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var9, Float);
            ePivot.centerFactorY = cast(var35, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            var zzSmooth0: Null<Bool> = null;
            if (zzSmooth0 != null) {
                e.smooth = zzSmooth0;
            }
            this.outers[i] = e;
            super.addChild(e);
            var outColor2: Int;
            outColor2 = this.outColor;
            var eColor: h3d.Vector;
            eColor = e.color;
            var var76: Null<Float>;
            var76 = 1.0;
            if (var76 == null) {
                var76 = 1.0;
            }
            var var82: Int;
            var82 = Std.int(cast(var76, Float) * 255.0) << 24 | outColor2;
            eColor.x = (var82 >> 16 & 255) / 255.0;
            eColor.y = (var82 >> 8 & 255) / 255.0;
            eColor.z = (var82 & 255) / 255.0;
            eColor.w = (var82 >>> 24) / 255.0;
            e.alpha = 0.5;
        }
        var var109: Array<HSprite> = ([] : Array<HSprite>);
        var109[2] = cast null;
        this.cores = var109;
        var coresLength: Int = this.cores.length;
        for (i in 0...coresLength) {
            var var115: Null<Int>;
            var115 = 0;
            var var117: Null<Float>;
            var117 = 0.5;
            var var119: Null<Float>;
            var119 = 0.5;
            if (var119 == null) {
                var119 = 0.0;
            }
            if (var117 == null) {
                var117 = 0.0;
            }
            if (var115 == null) {
                var115 = 0;
            }
            e = new HSprite(Assets.gameElements, "nucleus", var115, null);
            var zzParent1: h2d.Object<Dynamic> = null;
            if (zzParent1 != null) {
                zzParent1.addChild(e);
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = cast(var117, Float);
            ePivot2.centerFactorY = cast(var119, Float);
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            var zzSmooth1: Null<Bool> = null;
            if (zzSmooth1 != null) {
                e.smooth = zzSmooth1;
            }
            this.cores[i] = e;
            super.addChild(e);
            var coreColor2: Int;
            coreColor2 = this.coreColor;
            var eColor2: h3d.Vector;
            eColor2 = e.color;
            var var143: Null<Float>;
            var143 = 1.0;
            if (var143 == null) {
                var143 = 1.0;
            }
            var var152: Int;
            var152 = Std.int(cast(var143, Float) * 255.0) << 24 | coreColor2;
            eColor2.x = (var152 >> 16 & 255) / 255.0;
            eColor2.y = (var152 >> 8 & 255) / 255.0;
            eColor2.z = (var152 & 255) / 255.0;
            eColor2.w = (var152 >>> 24) / 255.0;
            e.blendMode = h2d.BlendMode.Add;
            if (i == this.cores.length - 1) {
                e.alpha = 0.7;
            } else {
                e.alpha = 0.4;
            }
        }
        var var182: Null<Int> = 0;
        var var184: Null<Float> = 0.5;
        var var186: Null<Float> = 0.5;
        if (var186 == null) {
            var186 = 0.0;
        }
        if (var184 == null) {
            var184 = 0.0;
        }
        if (var182 == null) {
            var182 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var182, null);
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var184, Float);
        pivot2.centerFactorY = cast(var186, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite.smooth = zzSmooth2;
        }
        this.coreLight = hSprite;
        this.coreLight.blendMode = h2d.BlendMode.Add;
        super.addChild(this.coreLight);
        var coreColor3: Int = this.coreColor;
        var coreLightColor: h3d.Vector = this.coreLight.color;
        var var211: Null<Float> = 1.0;
        if (var211 == null) {
            var211 = 1.0;
        }
        var var219: Int = Std.int(cast(var211, Float) * 255.0) << 24 | coreColor3;
        coreLightColor.x = (var219 >> 16 & 255) / 255.0;
        coreLightColor.y = (var219 >> 8 & 255) / 255.0;
        coreLightColor.z = (var219 & 255) / 255.0;
        coreLightColor.w = (var219 >>> 24) / 255.0;
        this.update();
    }

    public override function onRemove(): Void {
        super.onRemove();
        this.proc.destroyed = true;
        this.outers = null;
        this.cores = null;
        this.coreLight = null;
    }

    public function setBlendMode(m: h2d.BlendMode): Void {
        for (e in this.outers) {
            e.blendMode = m;
        }
        for (c in this.cores) {
            c.blendMode = m;
        }
    }

    public function update(): Void {
        var x: Int;
        if (this.center) {
            x = 0;
        } else {
            x = this.radius >> 1;
        }
        var y: Int;
        if (this.center) {
            y = 0;
        } else {
            y = this.radius >> 1;
        }
        var coreLight2: HSprite = this.coreLight;
        coreLight2.posChanged = true;
        coreLight2.x = x;
        coreLight2.posChanged = true;
        coreLight2.y = y;
        var coreLight3: HSprite = this.coreLight;
        var cellScale2: Float = this.cellScale;
        coreLight3.posChanged = true;
        coreLight3.scaleX = cellScale2;
        coreLight3.posChanged = true;
        coreLight3.scaleY = cellScale2;
        var outersLength: Int = this.outers.length;
        var e: HSprite;
        for (i in 0...outersLength) {
            e = this.outers[i];
            e.posChanged = true;
            e.x = x;
            e.posChanged = true;
            e.y = y;
            var cellScale3: Float;
            cellScale3 = this.cellScale;
            var var42: Float;
            var42 = Math.cos(this.id + i * 0.5 + this.proc.ftime * 0.1);
            e.posChanged = true;
            e.scaleX = cellScale3 + 0.1 * var42;
            e.posChanged = true;
            e.scaleY = this.cellScale * this.cellScale / e.scaleX;
        }
        var coresLength: Int = this.cores.length;
        for (i in 0...coresLength) {
            e = this.cores[i];
            var var68: Float;
            var68 = Math.cos(i * 2 + this.proc.ftime * 0.03);
            e.posChanged = true;
            e.x = x + var68;
            var var80: Float;
            var80 = Math.sin(i * 2 + this.proc.ftime * 0.03);
            e.posChanged = true;
            e.y = y + var80;
            var cellScale4: Float;
            cellScale4 = this.cellScale;
            var var93: Float;
            var93 = Math.cos(this.id + i + this.proc.ftime * 0.1);
            e.posChanged = true;
            e.scaleX = cellScale4 + 0.1 * var93;
            e.posChanged = true;
            e.scaleY = this.cellScale * this.cellScale / e.scaleX;
        }
    }
}
