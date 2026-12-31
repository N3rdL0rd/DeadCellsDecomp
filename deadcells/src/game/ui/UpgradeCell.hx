// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;

class UpgradeCell extends h2d.Object {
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

    public function new(p: Pkg_libs_Process, center: Null<Bool> = true, scale: Null<Float> = 1.0, colorOverride: Null<Int>) { super(null); this.cellScale = cast(scale, Float); this.center = cast(center, Bool); this.proc = p.createChildProcess(null, null, null); this.proc.onUpdateCb = this.update; this.id = Std.random(999); this.radius = Assets.gameElements.getTile("cytoplasm").width; this.coreColor = Color.brightnessInt(8060927, 0.2); var isDefault: Bool = (colorOverride == null); this.outColor = isDefault ? 1493733 : cast(colorOverride, Int); var arr: Array<HSprite> = []; arr[4] = null; this.outers = arr; for (i in 0...this.outers.length) { var n: Null<Int> = 0; var centerFactorX: Null<Float> = 0.5; var centerFactorY: Null<Float> = 0.5; if (centerFactorY == null) { centerFactorY = 0.0; } if (centerFactorX == null) { centerFactorX = 0.0; } if (n == null) { n = 0; } var e: HSprite = new HSprite(Assets.gameElements, "cytoplasm", n); var zzParent0: h2d.Object = null; if (zzParent0 != null) { zzParent0.addChild(e); } var ePivot: SpritePivot = e.pivot; ePivot.centerFactorX = cast(centerFactorX, Float); ePivot.centerFactorY = cast(centerFactorY, Float); ePivot.usingFactor = true; ePivot.isUndefined = false; var zzSmooth0: Null<Bool> = null; if (zzSmooth0 != null) { e.smooth = zzSmooth0; } this.outers[i] = e; super.addChild(e); var outColor: Int = this.outColor; var eColor: h3d.Vector = e.color; var value: Null<Float> = 1.0; if (value == null) { value = 1.0; } var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | outColor; eColor.x = (color >> 16 & 255) / 255.0; eColor.y = (color >> 8 & 255) / 255.0; eColor.z = (color & 255) / 255.0; eColor.w = (color >>> 24) / 255.0; e.alpha = 0.5; } var arr2: Array<HSprite> = []; arr2[2] = null; this.cores = arr2; for (i in 0...this.cores.length) { var n3: Null<Int> = 0; var centerFactorX2: Null<Float> = 0.5; var centerFactorY2: Null<Float> = 0.5; if (centerFactorY2 == null) { centerFactorY2 = 0.0; } if (centerFactorX2 == null) { centerFactorX2 = 0.0; } if (n3 == null) { n3 = 0; } var e: HSprite = new HSprite(Assets.gameElements, "nucleus", n3); var zzParent1: h2d.Object = null; if (zzParent1 != null) { zzParent1.addChild(e); } var ePivot2: SpritePivot = e.pivot; ePivot2.centerFactorX = cast(centerFactorX2, Float); ePivot2.centerFactorY = cast(centerFactorY2, Float); ePivot2.usingFactor = true; ePivot2.isUndefined = false; var zzSmooth1: Null<Bool> = null; if (zzSmooth1 != null) { e.smooth = zzSmooth1; } this.cores[i] = e; super.addChild(e); var coreColor2: Int = this.coreColor; var eColor2: h3d.Vector = e.color; var value2: Null<Float> = 1.0; if (value2 == null) { value2 = 1.0; } var color: Int = Std.int(cast(value2, Float) * 255.0) << 24 | coreColor2; eColor2.x = (color >> 16 & 255) / 255.0; eColor2.y = (color >> 8 & 255) / 255.0; eColor2.z = (color & 255) / 255.0; eColor2.w = (color >>> 24) / 255.0; e.blendMode = h2d.BlendMode.Add; if (i == this.cores.length - 1) { e.alpha = 0.7; } else { e.alpha = 0.4; } } var n5: Null<Int> = 0; var centerFactorX3: Null<Float> = 0.5; var centerFactorY3: Null<Float> = 0.5; if (centerFactorY3 == null) { centerFactorY3 = 0.0; } if (centerFactorX3 == null) { centerFactorX3 = 0.0; } if (n5 == null) { n5 = 0; } var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", n5); var zzParent2: h2d.Object = null; if (zzParent2 != null) { zzParent2.addChild(hSprite); } var pivot: SpritePivot = hSprite.pivot; pivot.centerFactorX = cast(centerFactorX3, Float); pivot.centerFactorY = cast(centerFactorY3, Float); pivot.usingFactor = true; pivot.isUndefined = false; var zzSmooth2: Null<Bool> = null; if (zzSmooth2 != null) { hSprite.smooth = zzSmooth2; } this.coreLight = hSprite; this.coreLight.blendMode = h2d.BlendMode.Add; super.addChild(this.coreLight); var coreColor3: Int = this.coreColor; var coreLightColor: h3d.Vector = this.coreLight.color; var value3: Null<Float> = 1.0; if (value3 == null) { value3 = 1.0; } var color: Int = Std.int(cast(value3, Float) * 255.0) << 24 | coreColor3; coreLightColor.x = (color >> 16 & 255) / 255.0; coreLightColor.y = (color >> 8 & 255) / 255.0; coreLightColor.z = (color & 255) / 255.0; coreLightColor.w = (color >>> 24) / 255.0; this.update(); }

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
        var x: Int = (this.center ? 0 : this.radius >> 1);
        var y: Int = (this.center ? 0 : this.radius >> 1);
        var coreLight2: HSprite = this.coreLight;
        coreLight2.x = x;
        coreLight2.y = y;
        var coreLight3: HSprite = this.coreLight;
        var cellScale2: Float = this.cellScale;
        coreLight3.scaleX = cellScale2;
        coreLight3.scaleY = cellScale2;
        var outersLength: Int = this.outers.length;
        var e: HSprite;
        for (i in 0...outersLength) {
            e = this.outers[i];
            e.x = x;
            e.y = y;
            var cellScale3: Float;
            cellScale3 = this.cellScale;
            var cosVal: Float;
            cosVal = Math.cos(this.id + i * 0.5 + this.proc.ftime * 0.1);
            e.scaleX = cellScale3 + 0.1 * cosVal;
            e.scaleY = this.cellScale * this.cellScale / e.scaleX;
        }
        var coresLength: Int = this.cores.length;
        for (i in 0...coresLength) {
            e = this.cores[i];
            var cosVal: Float;
            cosVal = Math.cos(i * 2 + this.proc.ftime * 0.03);
            e.x = x + cosVal;
            var sinVal: Float;
            sinVal = Math.sin(i * 2 + this.proc.ftime * 0.03);
            e.y = y + sinVal;
            var cellScale4: Float;
            cellScale4 = this.cellScale;
            var cosVal2: Float;
            cosVal2 = Math.cos(this.id + i + this.proc.ftime * 0.1);
            e.scaleX = cellScale4 + 0.1 * cosVal2;
            e.scaleY = this.cellScale * this.cellScale / e.scaleX;
        }
    }
}
