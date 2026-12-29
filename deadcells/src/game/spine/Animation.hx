// This file has been completely decompiled.
package spine;

class Animation {
    public var hashCode: Int;
    public var name: String;
    public var timelines: Array<spine.Timeline>;
    public var duration: Float;

    public function new(name: String, timelines: Array<spine.Timeline>, duration: Float) {
        this.duration = 0.0;
        this.hashCode = Std.int(Math.random() * 99999999.0);
        if (name == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        if (timelines == null) {
            throw new spine.support.error.IllegalArgumentException("timelines cannot be null.");
        }
        this.name = name;
        this.timelines = timelines;
        this.duration = duration;
    }

    public static function binarySearchWithStep(values: Array<Float>, target: Float, step: Int): Int {
        var low: Int = 0;
        var high: Int = Std.int(values.length / step - 2.0);
        if (high == 0) {
            return step;
        }
        var current: Int = high >>> 1;
        while (true) {
            var var17: Int = (current + 1) * step;
            if (target >= values[var17]) {
                low = current + 1;
            } else {
                high = current;
            }
            if (low == high) {
                return (low + 1) * step;
            }
            current = low + high >>> 1;
        }
        return 0;
    }

    public static function binarySearch(values: Array<Float>, target: Float): Int {
        var low: Int = 0;
        var high: Int = values.length - 2;
        if (high == 0) {
            return 1;
        }
        var current: Int = high >>> 1;
        while (true) {
            var var12: Int = current + 1;
            if (target >= values[var12]) {
                low = current + 1;
            } else {
                high = current;
            }
            if (low == high) {
                return low + 1;
            }
            current = low + high >>> 1;
        }
        return 0;
    }

    public function getDuration(): Float {
        return this.duration;
    }
}

class CurveTimeline implements spine.Timeline {
    public var curves: Array<Float>;

    public function new(frameCount: Int) {
        if (frameCount <= 0) {
            throw new spine.support.error.IllegalArgumentException("frameCount must be > 0: " + frameCount);
        }
        var var10: Float = (frameCount - 1) * 19;
        var var24: Int = Std.int(var10);
        var var12: Array<Float> = ([] : Array<Float>);
        if (var10 > 0.0) {
            var var29: Int = var12.length;
            if (var24 < var29) {
                (cast var12.splice(var24, var24 - var29) : Array<Float>);
            } else {
                if (var29 < var24) {
                    while (var29 < var24) {
                        var12.push(0.0);
                        var29++;
                    }
                }
            }
        }
        this.curves = var12;
    }

    public function getPropertyId(): Int {
        return 0;
    }

    public function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
    }

    public function setCurve(frameIndex: Int, cx1: Float, cy1: Float, cx2: Float, cy2: Float): Void {
        var tmpx: Float = (-cx1 * 2.0 + cx2) * 0.03;
        var tmpy: Float = (-cy1 * 2.0 + cy2) * 0.03;
        var dddfx: Float = ((cx1 - cx2) * 3.0 + 1.0) * 0.006;
        var dddfy: Float = ((cy1 - cy2) * 3.0 + 1.0) * 0.006;
        var ddfx: Float = tmpx * 2.0 + dddfx;
        var ddfy: Float = tmpy * 2.0 + dddfy;
        var dfx: Float = cx1 * 0.3 + tmpx + dddfx * 0.16666667;
        var dfy: Float = cy1 * 0.3 + tmpy + dddfy * 0.16666667;
        var i: Int = frameIndex * 19;
        var curves: Array<Float> = this.curves;
        var var50: Int = i;
        i++;
        curves[var50] = 2.0;
        var x: Float = dfx;
        var y: Float = dfy;
        var n: Int = i + 19 - 1;
        while (i < n) {
            curves[i] = x;
            curves[i + 1] = y;
            dfx += ddfx;
            dfy += ddfy;
            ddfx += dddfx;
            ddfy += dddfy;
            x += dfx;
            y += dfy;
            i += 2;
        }
    }

    public function getCurvePercent(frameIndex: Int, percent: Float): Float {
        percent = (percent < 0.0 ? 0.0 : (percent > 1.0 ? 1.0 : percent));
        var curves: Array<Float> = this.curves;
        var i: Int = frameIndex * 19;
        var type: Float = curves[i];
        if (type == 0.0) {
            return percent;
        }
        if (type == 1.0) {
            return 0.0;
        }
        i++;
        var x: Float = 0.0;
        var start: Int = i;
        var n: Int = i + 19 - 1;
        while (i < n) {
            x = curves[i];
            if (x >= percent) {
                if (i == start) {
                    return curves[i + 1] * percent / x;
                }
                var prevX: Float = curves[i - 2];
                var prevY: Float = curves[i - 1];
                return prevY + (curves[i + 1] - prevY) * (percent - prevX) / (x - prevX);
            }
            i += 2;
        }
        var y: Float = curves[i - 1];
        return y + (1.0 - y) * (percent - x) / (1.0 - x);
    }

    extern public inline function getFrameCount(): Int {
        return Std.int(this.curves.length / 19 + 1);
    }

    extern public inline function setStepped(frameIndex: Int): Void {
        this.curves[frameIndex * 19] = 1.0;
    }
}

class RotateTimeline extends spine.Animation.CurveTimeline {
    public var boneIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.boneIndex = 0;
        super(frameCount);
        var var5: Float = frameCount << 1;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (0 << 24) + this.boneIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var bone: spine.Bone = skeleton.bones[this.boneIndex];
        var frames: Array<Float> = this.frames;
        var r: Float;
        if (time < frames[0]) {
            var _continueAfterSwitch0: Bool = false;
            while (true) {
                if (pose == 0) {
                    bone.rotation = bone.data.rotation;
                    return;
                }
                if (pose == 1) {
                    r = bone.data.rotation - bone.rotation;
                    var var43: Int;
                    var43 = (16384 - Std.int(16384.499999999996 - r / 360.0)) * 360;
                    r -= var43;
                    bone.rotation += r * alpha;
                }
                break;
            }
            return;
        }
        if (time >= frames[frames.length - 2]) {
            if (pose == 0) {
                bone.rotation = bone.data.rotation + frames[frames.length + -1] * alpha;
            } else {
                r = bone.data.rotation + frames[frames.length + -1] - bone.rotation;
                var var90: Int;
                var90 = (16384 - Std.int(16384.499999999996 - r / 360.0)) * 360;
                r -= var90;
                bone.rotation += r * alpha;
            }
            return;
        }
        var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 2);
        var prevRotation: Float = frames[frame + -1];
        var frameTime: Float = frames[frame];
        var percent: Float = super.getCurvePercent((frame >> 1) - 1, 1.0 - (time - frameTime) / (frames[frame + -2] - frameTime));
        r = frames[frame + 1] - prevRotation;
        var var134: Int = (16384 - Std.int(16384.499999999996 - r / 360.0)) * 360;
        r -= var134;
        var var138: Float = prevRotation + r * percent;
        r = var138;
        if (pose == 0) {
            r = var138 - (16384 - Std.int(16384.499999999996 - var138 / 360.0)) * 360;
            bone.rotation = bone.data.rotation + r * alpha;
        } else {
            r = bone.data.rotation + r - bone.rotation;
            var var167: Int = (16384 - Std.int(16384.499999999996 - r / 360.0)) * 360;
            r -= var167;
            bone.rotation += r * alpha;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, degrees: Float): Void {
        frameIndex <<= 1;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = degrees;
    }
}

class TranslateTimeline extends spine.Animation.CurveTimeline {
    public var boneIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.boneIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 3;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (1 << 24) + this.boneIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var bone: spine.Bone = skeleton.bones[this.boneIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch1: Bool = false;
            while (true) {
                if (pose == 0) {
                    bone.x = bone.data.x;
                    bone.y = bone.data.y;
                    return;
                }
                if (pose == 1) {
                    var boneX: Float;
                    boneX = bone.x;
                    var var39: Float;
                    var39 = (bone.data.x - bone.x) * alpha;
                    bone.x = boneX + var39;
                    var boneY: Float;
                    boneY = bone.y;
                    var var46: Float;
                    var46 = (bone.data.y - bone.y) * alpha;
                    bone.y = boneY + var46;
                }
                break;
            }
            return;
        }
        var x: Float;
        var y: Float;
        if (time >= frames[frames.length - 3]) {
            x = frames[frames.length + -2];
            y = frames[frames.length + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 3);
            x = frames[frame + -2];
            y = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 3.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -3] - frameTime));
            var var113: Float = (frames[frame + 1] - x) * percent;
            x += var113;
            var var123: Float = (frames[frame + 2] - y) * percent;
            y += var123;
        }
        if (pose == 0) {
            bone.x = bone.data.x + x * alpha;
            bone.y = bone.data.y + y * alpha;
        } else {
            var boneX2: Float = bone.x;
            var var140: Float = (bone.data.x + x - bone.x) * alpha;
            bone.x = boneX2 + var140;
            var boneY2: Float = bone.y;
            var var148: Float = (bone.data.y + y - bone.y) * alpha;
            bone.y = boneY2 + var148;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, x: Float, y: Float): Void {
        frameIndex *= 3;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = x;
        this.frames[frameIndex + 2] = y;
    }
}

class ScaleTimeline extends spine.Animation.TranslateTimeline {
    public function new(frameCount: Int) {
        super(frameCount);
    }

    public override function getPropertyId(): Int {
        return (2 << 24) + this.boneIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var bone: spine.Bone = skeleton.bones[this.boneIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch2: Bool = false;
            while (true) {
                if (pose == 0) {
                    bone.scaleX = bone.data.scaleX;
                    bone.scaleY = bone.data.scaleY;
                    return;
                }
                if (pose == 1) {
                    var boneScaleX: Float;
                    boneScaleX = bone.scaleX;
                    var var40: Float;
                    var40 = (bone.data.scaleX - bone.scaleX) * alpha;
                    bone.scaleX = boneScaleX + var40;
                    var boneScaleY: Float;
                    boneScaleY = bone.scaleY;
                    var var47: Float;
                    var47 = (bone.data.scaleY - bone.scaleY) * alpha;
                    bone.scaleY = boneScaleY + var47;
                }
                break;
            }
            return;
        }
        var x: Float;
        var y: Float;
        if (time >= frames[frames.length - 3]) {
            x = frames[frames.length + -2] * bone.data.scaleX;
            y = frames[frames.length + -1] * bone.data.scaleY;
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 3);
            x = frames[frame + -2];
            y = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 3.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -3] - frameTime));
            var var121: Float = x + (frames[frame + 1] - x) * percent;
            x = var121 * bone.data.scaleX;
            var var134: Float = y + (frames[frame + 2] - y) * percent;
            y = var134 * bone.data.scaleY;
        }
        if (alpha == 1.0) {
            bone.scaleX = x;
            bone.scaleY = y;
        } else {
            var bx: Float;
            var by: Float;
            if (pose == 0) {
                bx = bone.data.scaleX;
                by = bone.data.scaleY;
            } else {
                bx = bone.scaleX;
                by = bone.scaleY;
            }
            if (direction == 1) {
                var var147: Float;
                var147 = Math.abs(x);
                x = var147 * (bx > 0.0 ? 1 : (bx < 0.0 ? -1 : 0));
                var var152: Float;
                var152 = Math.abs(y);
                y = var152 * (by > 0.0 ? 1 : (by < 0.0 ? -1 : 0));
            } else {
                var var158: Float;
                var158 = Math.abs(bx);
                bx = var158 * (x > 0.0 ? 1 : (x < 0.0 ? -1 : 0));
                var var164: Float;
                var164 = Math.abs(by);
                by = var164 * (y > 0.0 ? 1 : (y < 0.0 ? -1 : 0));
            }
            bone.scaleX = bx + (x - bx) * alpha;
            bone.scaleY = by + (y - by) * alpha;
        }
    }
}

class ShearTimeline extends spine.Animation.TranslateTimeline {
    public function new(frameCount: Int) {
        super(frameCount);
    }

    public override function getPropertyId(): Int {
        return (3 << 24) + this.boneIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var bone: spine.Bone = skeleton.bones[this.boneIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch3: Bool = false;
            while (true) {
                if (pose == 0) {
                    bone.shearX = bone.data.shearX;
                    bone.shearY = bone.data.shearY;
                    return;
                }
                if (pose == 1) {
                    var boneShearX: Float;
                    boneShearX = bone.shearX;
                    var var39: Float;
                    var39 = (bone.data.shearX - bone.shearX) * alpha;
                    bone.shearX = boneShearX + var39;
                    var boneShearY: Float;
                    boneShearY = bone.shearY;
                    var var46: Float;
                    var46 = (bone.data.shearY - bone.shearY) * alpha;
                    bone.shearY = boneShearY + var46;
                }
                break;
            }
            return;
        }
        var x: Float;
        var y: Float;
        if (time >= frames[frames.length - 3]) {
            x = frames[frames.length + -2];
            y = frames[frames.length + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 3);
            x = frames[frame + -2];
            y = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 3.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -3] - frameTime));
            var var113: Float = (frames[frame + 1] - x) * percent;
            x += var113;
            var var123: Float = (frames[frame + 2] - y) * percent;
            y += var123;
        }
        if (pose == 0) {
            bone.shearX = bone.data.shearX + x * alpha;
            bone.shearY = bone.data.shearY + y * alpha;
        } else {
            var boneShearX2: Float = bone.shearX;
            var var140: Float = (bone.data.shearX + x - bone.shearX) * alpha;
            bone.shearX = boneShearX2 + var140;
            var boneShearY2: Float = bone.shearY;
            var var148: Float = (bone.data.shearY + y - bone.shearY) * alpha;
            bone.shearY = boneShearY2 + var148;
        }
    }
}

class ColorTimeline extends spine.Animation.CurveTimeline {
    public var slotIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.slotIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 5;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (5 << 24) + this.slotIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var slot: spine.Slot = skeleton.slots[this.slotIndex];
        var frames: Array<Float> = this.frames;
        var color: spine.support.graphics.Color;
        if (time < frames[0]) {
            var _continueAfterSwitch4: Bool = false;
            while (true) {
                if (pose == 0) {
                    var slotColor: spine.support.graphics.Color;
                    slotColor = slot.color;
                    var dataColor: spine.support.graphics.Color;
                    dataColor = slot.data.color;
                    slotColor.r = dataColor.r;
                    slotColor.g = dataColor.g;
                    slotColor.b = dataColor.b;
                    slotColor.a = dataColor.a;
                    return;
                }
                if (pose == 1) {
                    color = slot.color;
                    var setup: spine.support.graphics.Color;
                    setup = slot.data.color;
                    var colorR: Float;
                    colorR = color.r;
                    var var44: Float;
                    var44 = (setup.r - color.r) * alpha;
                    color.r = colorR + var44;
                    var colorG: Float;
                    colorG = color.g;
                    var var50: Float;
                    var50 = (setup.g - color.g) * alpha;
                    color.g = colorG + var50;
                    var colorB: Float;
                    colorB = color.b;
                    var var56: Float;
                    var56 = (setup.b - color.b) * alpha;
                    color.b = colorB + var56;
                    var colorA: Float;
                    colorA = color.a;
                    var var62: Float;
                    var62 = (setup.a - color.a) * alpha;
                    color.a = colorA + var62;
                }
                break;
            }
            return;
        }
        var r: Float;
        var g: Float;
        var b: Float;
        var a: Float;
        if (time >= frames[frames.length - 5]) {
            var i: Int = frames.length;
            r = frames[i + -4];
            g = frames[i + -3];
            b = frames[i + -2];
            a = frames[i + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 5);
            r = frames[frame + -4];
            g = frames[frame + -3];
            b = frames[frame + -2];
            a = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 5.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -5] - frameTime));
            var var154: Float = (frames[frame + 1] - r) * percent;
            r += var154;
            var var164: Float = (frames[frame + 2] - g) * percent;
            g += var164;
            var var174: Float = (frames[frame + 3] - b) * percent;
            b += var174;
            var var184: Float = (frames[frame + 4] - a) * percent;
            a += var184;
        }
        if (alpha == 1.0) {
            var slotColor2: spine.support.graphics.Color = slot.color;
            slotColor2.r = r;
            slotColor2.g = g;
            slotColor2.b = b;
            if (a != -1.0) {
                slotColor2.a = a;
            }
        } else {
            color = slot.color;
            if (pose == 0) {
                var dataColor2: spine.support.graphics.Color;
                dataColor2 = slot.data.color;
                color.r = dataColor2.r;
                color.g = dataColor2.g;
                color.b = dataColor2.b;
                color.a = dataColor2.a;
            }
            var colorR2: Float = color.r;
            var var199: Float = (r - color.r) * alpha;
            color.r = colorR2 + var199;
            var colorG2: Float = color.g;
            var var204: Float = (g - color.g) * alpha;
            color.g = colorG2 + var204;
            var colorB2: Float = color.b;
            var var209: Float = (b - color.b) * alpha;
            color.b = colorB2 + var209;
            var colorA2: Float = color.a;
            var var214: Float = (a - color.a) * alpha;
            color.a = colorA2 + var214;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, r: Float, g: Float, b: Float, a: Float): Void {
        frameIndex *= 5;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = r;
        this.frames[frameIndex + 2] = g;
        this.frames[frameIndex + 3] = b;
        this.frames[frameIndex + 4] = a;
    }
}

class TwoColorTimeline extends spine.Animation.CurveTimeline {
    public var slotIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.slotIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 8;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (14 << 24) + this.slotIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var slot: spine.Slot = skeleton.slots[this.slotIndex];
        var frames: Array<Float> = this.frames;
        var light_: spine.support.graphics.Color;
        var dark: spine.support.graphics.Color;
        if (time < frames[0]) {
            var _continueAfterSwitch5: Bool = false;
            while (true) {
                if (pose == 0) {
                    var slotColor: spine.support.graphics.Color;
                    slotColor = slot.color;
                    var dataColor: spine.support.graphics.Color;
                    dataColor = slot.data.color;
                    slotColor.r = dataColor.r;
                    slotColor.g = dataColor.g;
                    slotColor.b = dataColor.b;
                    slotColor.a = dataColor.a;
                    var slotDarkColor: spine.support.graphics.Color;
                    slotDarkColor = slot.darkColor;
                    var dataDarkColor: spine.support.graphics.Color;
                    dataDarkColor = slot.data.darkColor;
                    slotDarkColor.r = dataDarkColor.r;
                    slotDarkColor.g = dataDarkColor.g;
                    slotDarkColor.b = dataDarkColor.b;
                    slotDarkColor.a = dataDarkColor.a;
                    return;
                }
                if (pose == 1) {
                    light_ = slot.color;
                    dark = slot.darkColor;
                    var setupLight: spine.support.graphics.Color;
                    setupLight = slot.data.color;
                    var setupDark: spine.support.graphics.Color;
                    setupDark = slot.data.darkColor;
                    var light_R: Float;
                    light_R = light_.r;
                    var var57: Float;
                    var57 = (setupLight.r - light_.r) * alpha;
                    light_.r = light_R + var57;
                    var light_G: Float;
                    light_G = light_.g;
                    var var63: Float;
                    var63 = (setupLight.g - light_.g) * alpha;
                    light_.g = light_G + var63;
                    var light_B: Float;
                    light_B = light_.b;
                    var var69: Float;
                    var69 = (setupLight.b - light_.b) * alpha;
                    light_.b = light_B + var69;
                    var light_A: Float;
                    light_A = light_.a;
                    var var75: Float;
                    var75 = (setupLight.a - light_.a) * alpha;
                    light_.a = light_A + var75;
                    var darkR: Float;
                    darkR = dark.r;
                    var var81: Float;
                    var81 = (setupDark.r - dark.r) * alpha;
                    dark.r = darkR + var81;
                    var darkG: Float;
                    darkG = dark.g;
                    var var87: Float;
                    var87 = (setupDark.g - dark.g) * alpha;
                    dark.g = darkG + var87;
                    var darkB: Float;
                    darkB = dark.b;
                    var var93: Float;
                    var93 = (setupDark.b - dark.b) * alpha;
                    dark.b = darkB + var93;
                    dark.a += 0.0;
                }
                break;
            }
            return;
        }
        var r: Float;
        var g: Float;
        var b: Float;
        var a: Float;
        var r2: Float;
        var g2: Float;
        var b2: Float;
        if (time >= frames[frames.length - 8]) {
            var i: Int = frames.length;
            r = frames[i + -7];
            g = frames[i + -6];
            b = frames[i + -5];
            a = frames[i + -4];
            r2 = frames[i + -3];
            g2 = frames[i + -2];
            b2 = frames[i + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 8);
            r = frames[frame + -7];
            g = frames[frame + -6];
            b = frames[frame + -5];
            a = frames[frame + -4];
            r2 = frames[frame + -3];
            g2 = frames[frame + -2];
            b2 = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 8.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -8] - frameTime));
            var var230: Float = (frames[frame + 1] - r) * percent;
            r += var230;
            var var240: Float = (frames[frame + 2] - g) * percent;
            g += var240;
            var var250: Float = (frames[frame + 3] - b) * percent;
            b += var250;
            var var260: Float = (frames[frame + 4] - a) * percent;
            a += var260;
            var var270: Float = (frames[frame + 5] - r2) * percent;
            r2 += var270;
            var var280: Float = (frames[frame + 6] - g2) * percent;
            g2 += var280;
            var var290: Float = (frames[frame + 7] - b2) * percent;
            b2 += var290;
        }
        if (alpha == 1.0) {
            var slotColor2: spine.support.graphics.Color = slot.color;
            slotColor2.r = r;
            slotColor2.g = g;
            slotColor2.b = b;
            if (a != -1.0) {
                slotColor2.a = a;
            }
            var slotDarkColor2: spine.support.graphics.Color = slot.darkColor;
            slotDarkColor2.r = r2;
            slotDarkColor2.g = g2;
            slotDarkColor2.b = b2;
            slotDarkColor2.a = 1.0;
        } else {
            light_ = slot.color;
            dark = slot.darkColor;
            if (pose == 0) {
                var dataColor2: spine.support.graphics.Color;
                dataColor2 = slot.data.color;
                light_.r = dataColor2.r;
                light_.g = dataColor2.g;
                light_.b = dataColor2.b;
                light_.a = dataColor2.a;
                var dataDarkColor2: spine.support.graphics.Color;
                dataDarkColor2 = slot.data.darkColor;
                dark.r = dataDarkColor2.r;
                dark.g = dataDarkColor2.g;
                dark.b = dataDarkColor2.b;
                dark.a = dataDarkColor2.a;
            }
            var light_R2: Float = light_.r;
            var var312: Float = (r - light_.r) * alpha;
            light_.r = light_R2 + var312;
            var light_G2: Float = light_.g;
            var var317: Float = (g - light_.g) * alpha;
            light_.g = light_G2 + var317;
            var light_B2: Float = light_.b;
            var var322: Float = (b - light_.b) * alpha;
            light_.b = light_B2 + var322;
            var light_A2: Float = light_.a;
            var var327: Float = (a - light_.a) * alpha;
            light_.a = light_A2 + var327;
            var darkR2: Float = dark.r;
            var var332: Float = (r2 - dark.r) * alpha;
            dark.r = darkR2 + var332;
            var darkG2: Float = dark.g;
            var var337: Float = (g2 - dark.g) * alpha;
            dark.g = darkG2 + var337;
            var darkB2: Float = dark.b;
            var var342: Float = (b2 - dark.b) * alpha;
            dark.b = darkB2 + var342;
            dark.a += 0.0;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, r: Float, g: Float, b: Float, a: Float, r2: Float, g2: Float, b2: Float): Void {
        frameIndex *= 8;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = r;
        this.frames[frameIndex + 2] = g;
        this.frames[frameIndex + 3] = b;
        this.frames[frameIndex + 4] = a;
        this.frames[frameIndex + 5] = r2;
        this.frames[frameIndex + 6] = g2;
        this.frames[frameIndex + 7] = b2;
    }
}

class AttachmentTimeline implements spine.Timeline {
    public var slotIndex: Int;
    public var frames: Array<Float>;
    public var attachmentNames: Array<String>;

    public function new(frameCount: Int) {
        this.slotIndex = 0;
        var var22: Int = Std.int(frameCount);
        var var4: Array<Float> = ([] : Array<Float>);
        if (frameCount > 0) {
            var var25: Int = var4.length;
            if (var22 < var25) {
                (cast var4.splice(var22, var22 - var25) : Array<Float>);
            } else {
                if (var25 < var22) {
                    while (var25 < var22) {
                        var4.push(0.0);
                        var25++;
                    }
                }
            }
        }
        this.frames = var4;
        var var27: Int = Std.int(frameCount);
        var var14: Array<Dynamic> = [];
        if (frameCount != 0) {
            var length2: Int = var14.length;
            if (var27 < length2) {
                var14.splice(var27, var27 - length2);
            } else {
                if (length2 < var27) {
                    var14[var27 - 1] = null;
                }
            }
        }
        this.attachmentNames = (cast (var14));
    }

    public function getPropertyId(): Int {
        return (4 << 24) + this.slotIndex;
    }

    public function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var slot: spine.Slot = skeleton.slots[this.slotIndex];
        var attachmentName: String;
        if (direction == 1 && pose == 0) {
            attachmentName = slot.data.attachmentName;
            var var18: spine.attachments.Attachment = (attachmentName == null ? null : skeleton.getAttachment(this.slotIndex, attachmentName));
            if (slot.attachment != var18) {
                slot.attachment = var18;
                slot.attachmentTime = slot.bone.skeleton.time;
                var slotAttachmentVertices: Array<Float>;
                slotAttachmentVertices = slot.attachmentVertices;
                (cast slotAttachmentVertices.splice(0, slotAttachmentVertices.length) : Array<Float>);
            }
            return;
        }
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            if (pose == 0) {
                attachmentName = slot.data.attachmentName;
                var var40: spine.attachments.Attachment = (attachmentName == null ? null : skeleton.getAttachment(this.slotIndex, attachmentName));
                if (slot.attachment != var40) {
                    slot.attachment = var40;
                    slot.attachmentTime = slot.bone.skeleton.time;
                    var slotAttachmentVertices2: Array<Float>;
                    slotAttachmentVertices2 = slot.attachmentVertices;
                    (cast slotAttachmentVertices2.splice(0, slotAttachmentVertices2.length) : Array<Float>);
                }
            }
            return;
        }
        var frameIndex: Int;
        if (time >= frames[frames.length - 1]) {
            frameIndex = frames.length - 1;
        } else {
            frameIndex = spine.Animation.binarySearch(frames, time) - 1;
        }
        attachmentName = this.attachmentNames[frameIndex];
        var var65: spine.attachments.Attachment = (attachmentName == null ? null : skeleton.getAttachment(this.slotIndex, attachmentName));
        if (slot.attachment != var65) {
            slot.attachment = var65;
            slot.attachmentTime = slot.bone.skeleton.time;
            var slotAttachmentVertices3: Array<Float> = slot.attachmentVertices;
            (cast slotAttachmentVertices3.splice(0, slotAttachmentVertices3.length) : Array<Float>);
        }
    }

    extern public inline function getFrameCount(): Int {
        return this.frames.length;
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, attachmentName: String): Void {
        this.frames[frameIndex] = time;
        this.attachmentNames[frameIndex] = attachmentName;
    }
}

class DeformTimeline extends spine.Animation.CurveTimeline {
    public var slotIndex: Int;
    public var attachment: spine.attachments.VertexAttachment;
    public var frames: Array<Float>;
    public var frameVertices: Array<Array<Float>>;

    public function new(frameCount: Int) {
        this.slotIndex = 0;
        super(frameCount);
        var var23: Int = Std.int(frameCount);
        var var4: Array<Float> = ([] : Array<Float>);
        if (frameCount > 0) {
            var var26: Int = var4.length;
            if (var23 < var26) {
                (cast var4.splice(var23, var23 - var26) : Array<Float>);
            } else {
                if (var26 < var23) {
                    while (var26 < var23) {
                        var4.push(0.0);
                        var26++;
                    }
                }
            }
        }
        this.frames = var4;
        var var28: Int = Std.int(frameCount);
        var var14: Array<Array<Float>> = ([] : Array<Array<Float>>);
        if (frameCount > 0) {
            var length2: Int = var14.length;
            if (var28 < length2) {
                var14.splice(var28, var28 - length2);
            } else {
                if (length2 < var28) {
                    var14[var28 - 1] = null;
                }
            }
        }
        var sequenceLimit: Int = 0;
        for (var40 in 0...sequenceLimit) {
            var var44: Array<Float>;
            var44 = ([] : Array<Float>);
            var14[var40] = var44;
        }
        this.frameVertices = var14;
    }

    public override function getPropertyId(): Int {
        return (6 << 27) + this.attachment.id + this.slotIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var slot: spine.Slot = skeleton.slots[this.slotIndex];
        var slotAttachment: spine.attachments.Attachment = slot.attachment;
        if (!Std.is(slotAttachment, spine.attachments.VertexAttachment) || !(cast slotAttachment : spine.attachments.VertexAttachment).applyDeform(this.attachment)) {
            return;
        }
        var verticesArray: Array<Float> = slot.attachmentVertices;
        if (verticesArray.length == 0) {
            alpha = 1.0;
        }
        var frameVertices: Array<Array<Float>> = cast this.frameVertices;
        var vertexCount: Int = frameVertices[0].length;
        var frames: Array<Float> = this.frames;
        var vertexAttachment: spine.attachments.VertexAttachment;
        var vertices: Array<Float>;
        var prev: Float;
        if (time < frames[0]) {
            vertexAttachment = (cast slotAttachment : spine.attachments.VertexAttachment);
            var _continueAfterSwitch6: Bool = false;
            while (true) {
                if (pose == 0) {
                    (cast verticesArray.splice(0, verticesArray.length) : Array<Float>);
                    return;
                }
                if (pose == 1) {
                    if (alpha == 1.0) {
                        (cast verticesArray.splice(0, verticesArray.length) : Array<Float>);
                        return;
                    }
                    var len1: Int = verticesArray.length;
                    if (vertexCount < len1) {
                        (cast verticesArray.splice(vertexCount, vertexCount - len1) : Array<Float>);
                    } else {
                        if (len1 < vertexCount) {
                            while (len1 < vertexCount) {
                                verticesArray.push(0.0);
                                len1++;
                            }
                        }
                    }
                    vertices = verticesArray;
                    if (vertexAttachment.bones == null) {
                        var setupVertices1: Array<Float> = vertexAttachment.vertices;
                        var i1: Int = 0;
                        while (i1 < vertexCount) {
                            vertices[i1] = vertices[i1] + (setupVertices1[i1] - vertices[i1]) * alpha;
                            i1++;
                        }
                    } else {
                        alpha = 1.0 - alpha;
                        var i2: Int = 0;
                        while (i2 < vertexCount) {
                            vertices[i2] = vertices[i2] * alpha;
                            i2++;
                        }
                    }
                }
                break;
            }
            return;
        }
        var len2: Int = verticesArray.length;
        if (vertexCount < len2) {
            (cast verticesArray.splice(vertexCount, vertexCount - len2) : Array<Float>);
        } else {
            if (len2 < vertexCount) {
                while (len2 < vertexCount) {
                    verticesArray.push(0.0);
                    len2++;
                }
            }
        }
        vertices = verticesArray;
        if (time >= frames[frames.length - 1]) {
            var lastVertices: Array<Float> = frameVertices[frames.length - 1];
            if (alpha == 1.0) {
                spine.support.utils.Array.Array.copyFloats(lastVertices, 0, verticesArray, 0, vertexCount);
            } else {
                if (pose == 0) {
                    vertexAttachment = (cast slotAttachment : spine.attachments.VertexAttachment);
                    if (vertexAttachment.bones == null) {
                        var setupVertices2: Array<Float> = vertexAttachment.vertices;
                        var i3: Int = 0;
                        while (i3 < vertexCount) {
                            var setup1: Float = setupVertices2[i3];
                            vertices[i3] = setup1 + (lastVertices[i3] - setup1) * alpha;
                            i3++;
                        }
                    } else {
                        var i4: Int = 0;
                        while (i4 < vertexCount) {
                            vertices[i4] = lastVertices[i4] * alpha;
                            i4++;
                        }
                    }
                } else {
                    var i5: Int = 0;
                    while (i5 < vertexCount) {
                        vertices[i5] = vertices[i5] + (lastVertices[i5] - vertices[i5]) * alpha;
                        i5++;
                    }
                }
            }
            return;
        }
        var frame: Int = spine.Animation.binarySearch(frames, time);
        var prevVertices: Array<Float> = frameVertices[frame - 1];
        var nextVertices: Array<Float> = frameVertices[frame];
        var frameTime: Float = frames[frame];
        var percent: Float = super.getCurvePercent(frame - 1, 1.0 - (time - frameTime) / (frames[frame - 1] - frameTime));
        if (alpha == 1.0) {
            var i6: Int = 0;
            while (i6 < vertexCount) {
                prev = prevVertices[i6];
                vertices[i6] = prev + (nextVertices[i6] - prev) * percent;
                i6++;
            }
        } else {
            if (pose == 0) {
                vertexAttachment = (cast slotAttachment : spine.attachments.VertexAttachment);
                if (vertexAttachment.bones == null) {
                    var setupVertices3: Array<Float> = vertexAttachment.vertices;
                    var i7: Int = 0;
                    while (i7 < vertexCount) {
                        prev = prevVertices[i7];
                        var setup2: Float = setupVertices3[i7];
                        vertices[i7] = setup2 + (prev + (nextVertices[i7] - prev) * percent - setup2) * alpha;
                        i7++;
                    }
                } else {
                    var i8: Int = 0;
                    while (i8 < vertexCount) {
                        prev = prevVertices[i8];
                        vertices[i8] = (prev + (nextVertices[i8] - prev) * percent) * alpha;
                        i8++;
                    }
                }
            } else {
                var i9: Int = 0;
                while (i9 < vertexCount) {
                    prev = prevVertices[i9];
                    vertices[i9] = vertices[i9] + (prev + (nextVertices[i9] - prev) * percent - vertices[i9]) * alpha;
                    i9++;
                }
            }
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, vertices: Array<Float>): Void {
        this.frames[frameIndex] = time;
        this.frameVertices[frameIndex] = vertices;
    }
}

class EventTimeline implements spine.Timeline {
    public var frames: Array<Float>;
    public var events: Array<spine.Event>;

    public function new(frameCount: Int) {
        var var2: Int = Std.int(frameCount);
        var var4: Array<Float> = ([] : Array<Float>);
        if (frameCount > 0) {
            var var24: Int = var4.length;
            if (var2 < var24) {
                (cast var4.splice(var2, var2 - var24) : Array<Float>);
            } else {
                if (var24 < var2) {
                    while (var24 < var2) {
                        var4.push(0.0);
                        var24++;
                    }
                }
            }
        }
        this.frames = var4;
        var var26: Int = Std.int(frameCount);
        var var14: Array<Dynamic> = [];
        if (frameCount != 0) {
            var length2: Int = var14.length;
            if (var26 < length2) {
                var14.splice(var26, var26 - length2);
            } else {
                if (length2 < var26) {
                    var14[var26 - 1] = null;
                }
            }
        }
        this.events = (cast (var14));
    }

    public function getPropertyId(): Int {
        return 7 << 24;
    }

    public function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, firedEvents: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        if (firedEvents == null) {
            return;
        }
        var frames: Array<Float> = this.frames;
        var frameCount: Int = frames.length;
        if (time < lastTime) {
            this.apply(skeleton, lastTime, 999999999.0, cast firedEvents, alpha, pose, direction);
            lastTime = -1.0;
        } else {
            if (lastTime >= frames[frameCount - 1]) {
                return;
            }
        }
        if (time < frames[0]) {
            return;
        }
        var frame: Int = 0;
        if (lastTime < frames[0]) {
            frame = 0;
        } else {
            var binarySearch2: Int = spine.Animation.binarySearch(frames, lastTime);
            frame = binarySearch2;
            var frameTime: Float;
            frameTime = frames[binarySearch2];
            while (frame > 0) {
                var var44: Int;
                var44 = frame - 1;
                if (frames[var44] != frameTime) {
                    break;
                }
                frame--;
            }
        }
        while (frame < frameCount && frames[frame] <= time) {
            firedEvents.push(this.events[frame]);
            frame++;
        }
    }

    extern public inline function getFrameCount(): Int {
        return this.frames.length;
    }

    extern public inline function setFrame(frameIndex: Int, event: spine.Event): Void {
        this.frames[frameIndex] = event.time;
        this.events[frameIndex] = event;
    }
}

class DrawOrderTimeline implements spine.Timeline {
    public var frames: Array<Float>;
    public var drawOrders: Array<Array<Int>>;

    public function new(frameCount: Int) {
        var var2: Int = Std.int(frameCount);
        var var4: Array<Float> = ([] : Array<Float>);
        if (frameCount > 0) {
            var var26: Int = var4.length;
            if (var2 < var26) {
                (cast var4.splice(var2, var2 - var26) : Array<Float>);
            } else {
                if (var26 < var2) {
                    while (var26 < var2) {
                        var4.push(0.0);
                        var26++;
                    }
                }
            }
        }
        this.frames = var4;
        var var28: Int = Std.int(frameCount);
        var var14: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (frameCount > 0) {
            var length2: Int = var14.length;
            if (var28 < length2) {
                var14.splice(var28, var28 - length2);
            } else {
                if (length2 < var28) {
                    var14[var28 - 1] = null;
                }
            }
        }
        var sequenceLimit: Int = 0;
        for (var39 in 0...sequenceLimit) {
            var var43: Array<Int>;
            var43 = ([] : Array<Int>);
            var14[var39] = var43;
        }
        this.drawOrders = var14;
    }

    public function getPropertyId(): Int {
        return 8 << 24;
    }

    public function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var drawOrder: Array<spine.Slot> = cast skeleton.drawOrder;
        var slots: Array<spine.Slot> = cast skeleton.slots;
        if (direction == 1 && pose == 0) {
            spine.support.utils.Array.Array.copy(slots, 0, drawOrder, 0, slots.length);
            return;
        }
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            if (pose == 0) {
                spine.support.utils.Array.Array.copy(slots, 0, drawOrder, 0, slots.length);
            }
            return;
        }
        var frame: Int;
        if (time >= frames[frames.length - 1]) {
            frame = frames.length - 1;
        } else {
            frame = spine.Animation.binarySearch(frames, time) - 1;
        }
        var drawOrderToSetupIndex: Array<Int> = this.drawOrders[frame];
        if (drawOrderToSetupIndex == null) {
            spine.support.utils.Array.Array.copy(slots, 0, drawOrder, 0, slots.length);
        } else {
            var i: Int = 0;
            var n: Int = drawOrderToSetupIndex.length;
            while (i < n) {
                drawOrder[i] = slots[drawOrderToSetupIndex[i]];
                i++;
            }
        }
    }

    extern public inline function getFrameCount(): Int {
        return this.frames.length;
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, drawOrder: Array<Int>): Void {
        this.frames[frameIndex] = time;
        this.drawOrders[frameIndex] = drawOrder;
    }
}

class IkConstraintTimeline extends spine.Animation.CurveTimeline {
    public var ikConstraintIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.ikConstraintIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 3;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (9 << 24) + this.ikConstraintIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var constraint: spine.IkConstraint = skeleton.ikConstraints[this.ikConstraintIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch7: Bool = false;
            while (true) {
                if (pose == 0) {
                    constraint.mix = constraint.data.mix;
                    constraint.bendDirection = constraint.data.bendDirection;
                    return;
                }
                if (pose == 1) {
                    constraint.mix = constraint.mix + (constraint.data.mix - constraint.mix) * alpha;
                    constraint.bendDirection = constraint.data.bendDirection;
                }
                break;
            }
            return;
        }
        if (time >= frames[frames.length - 3]) {
            if (pose == 0) {
                constraint.mix = constraint.data.mix + (frames[frames.length + -2] - constraint.data.mix) * alpha;
                var var69: Int = (direction == 1 ? constraint.data.bendDirection : Std.int(frames[frames.length + -1]));
                constraint.bendDirection = var69;
            } else {
                constraint.mix = constraint.mix + (frames[frames.length + -2] - constraint.mix) * alpha;
                if (direction == 0) {
                    constraint.bendDirection = Std.int(frames[frames.length + -1]);
                }
            }
            return;
        }
        var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 3);
        var mix: Float = frames[frame + -2];
        var frameTime: Float = frames[frame];
        var percent: Float = super.getCurvePercent(Std.int(frame / 3.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -3] - frameTime));
        if (pose == 0) {
            constraint.mix = constraint.data.mix + (mix + (frames[frame + 1] - mix) * percent - constraint.data.mix) * alpha;
            var var146: Int = (direction == 1 ? constraint.data.bendDirection : Std.int(frames[frame + -1]));
            constraint.bendDirection = var146;
        } else {
            constraint.mix = constraint.mix + (mix + (frames[frame + 1] - mix) * percent - constraint.mix) * alpha;
            if (direction == 0) {
                constraint.bendDirection = Std.int(frames[frame + -1]);
            }
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, mix: Float, bendDirection: Int): Void {
        frameIndex *= 3;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = mix;
        this.frames[frameIndex + 2] = bendDirection;
    }
}

class TransformConstraintTimeline extends spine.Animation.CurveTimeline {
    public var transformConstraintIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.transformConstraintIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 5;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (10 << 24) + this.transformConstraintIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var constraint: spine.TransformConstraint = skeleton.transformConstraints[this.transformConstraintIndex];
        var frames: Array<Float> = this.frames;
        var data: spine.TransformConstraintData;
        if (time < frames[0]) {
            data = constraint.data;
            var _continueAfterSwitch8: Bool = false;
            while (true) {
                if (pose == 0) {
                    constraint.rotateMix = data.rotateMix;
                    constraint.translateMix = data.translateMix;
                    constraint.scaleMix = data.scaleMix;
                    constraint.shearMix = data.shearMix;
                    return;
                }
                if (pose == 1) {
                    var constraintRotateMix: Float;
                    constraintRotateMix = constraint.rotateMix;
                    var var41: Float;
                    var41 = (data.rotateMix - constraint.rotateMix) * alpha;
                    constraint.rotateMix = constraintRotateMix + var41;
                    var constraintTranslateMix: Float;
                    constraintTranslateMix = constraint.translateMix;
                    var var47: Float;
                    var47 = (data.translateMix - constraint.translateMix) * alpha;
                    constraint.translateMix = constraintTranslateMix + var47;
                    var constraintScaleMix: Float;
                    constraintScaleMix = constraint.scaleMix;
                    var var53: Float;
                    var53 = (data.scaleMix - constraint.scaleMix) * alpha;
                    constraint.scaleMix = constraintScaleMix + var53;
                    var constraintShearMix: Float;
                    constraintShearMix = constraint.shearMix;
                    var var59: Float;
                    var59 = (data.shearMix - constraint.shearMix) * alpha;
                    constraint.shearMix = constraintShearMix + var59;
                }
                break;
            }
            return;
        }
        var rotate: Float;
        var translate: Float;
        var scale: Float;
        var shear: Float;
        if (time >= frames[frames.length - 5]) {
            var i: Int = frames.length;
            rotate = frames[i + -4];
            translate = frames[i + -3];
            scale = frames[i + -2];
            shear = frames[i + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 5);
            rotate = frames[frame + -4];
            translate = frames[frame + -3];
            scale = frames[frame + -2];
            shear = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 5.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -5] - frameTime));
            var var151: Float = (frames[frame + 1] - rotate) * percent;
            rotate += var151;
            var var161: Float = (frames[frame + 2] - translate) * percent;
            translate += var161;
            var var171: Float = (frames[frame + 3] - scale) * percent;
            scale += var171;
            var var181: Float = (frames[frame + 4] - shear) * percent;
            shear += var181;
        }
        if (pose == 0) {
            data = constraint.data;
            var dataRotateMix: Float = data.rotateMix;
            var var187: Float = (rotate - data.rotateMix) * alpha;
            constraint.rotateMix = dataRotateMix + var187;
            var dataTranslateMix: Float = data.translateMix;
            var var192: Float = (translate - data.translateMix) * alpha;
            constraint.translateMix = dataTranslateMix + var192;
            var dataScaleMix: Float = data.scaleMix;
            var var197: Float = (scale - data.scaleMix) * alpha;
            constraint.scaleMix = dataScaleMix + var197;
            var dataShearMix: Float = data.shearMix;
            var var202: Float = (shear - data.shearMix) * alpha;
            constraint.shearMix = dataShearMix + var202;
        } else {
            var constraintRotateMix2: Float = constraint.rotateMix;
            var var207: Float = (rotate - constraint.rotateMix) * alpha;
            constraint.rotateMix = constraintRotateMix2 + var207;
            var constraintTranslateMix2: Float = constraint.translateMix;
            var var212: Float = (translate - constraint.translateMix) * alpha;
            constraint.translateMix = constraintTranslateMix2 + var212;
            var constraintScaleMix2: Float = constraint.scaleMix;
            var var217: Float = (scale - constraint.scaleMix) * alpha;
            constraint.scaleMix = constraintScaleMix2 + var217;
            var constraintShearMix2: Float = constraint.shearMix;
            var var222: Float = (shear - constraint.shearMix) * alpha;
            constraint.shearMix = constraintShearMix2 + var222;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, rotateMix: Float, translateMix: Float, scaleMix: Float, shearMix: Float): Void {
        frameIndex *= 5;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = rotateMix;
        this.frames[frameIndex + 2] = translateMix;
        this.frames[frameIndex + 3] = scaleMix;
        this.frames[frameIndex + 4] = shearMix;
    }
}

class PathConstraintPositionTimeline extends spine.Animation.CurveTimeline {
    public var pathConstraintIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.pathConstraintIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 2;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (11 << 24) + this.pathConstraintIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var constraint: spine.PathConstraint = skeleton.pathConstraints[this.pathConstraintIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch9: Bool = false;
            while (true) {
                if (pose == 0) {
                    constraint.position = constraint.data.position;
                    return;
                }
                if (pose == 1) {
                    var constraintPosition: Float;
                    constraintPosition = constraint.position;
                    var var36: Float;
                    var36 = (constraint.data.position - constraint.position) * alpha;
                    constraint.position = constraintPosition + var36;
                }
                break;
            }
            return;
        }
        var position: Float;
        if (time >= frames[frames.length - 2]) {
            position = frames[frames.length + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 2);
            position = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 2.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -2] - frameTime));
            var var89: Float = (frames[frame + 1] - position) * percent;
            position += var89;
        }
        if (pose == 0) {
            var dataPosition: Float = constraint.data.position;
            var var97: Float = (position - constraint.data.position) * alpha;
            constraint.position = dataPosition + var97;
        } else {
            var constraintPosition2: Float = constraint.position;
            var var102: Float = (position - constraint.position) * alpha;
            constraint.position = constraintPosition2 + var102;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, position: Float): Void {
        frameIndex *= 2;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = position;
    }
}

class PathConstraintSpacingTimeline extends spine.Animation.PathConstraintPositionTimeline {
    public function new(frameCount: Int) {
        super(frameCount);
    }

    public override function getPropertyId(): Int {
        return (12 << 24) + this.pathConstraintIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var constraint: spine.PathConstraint = skeleton.pathConstraints[this.pathConstraintIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch10: Bool = false;
            while (true) {
                if (pose == 0) {
                    constraint.spacing = constraint.data.spacing;
                    return;
                }
                if (pose == 1) {
                    var constraintSpacing: Float;
                    constraintSpacing = constraint.spacing;
                    var var36: Float;
                    var36 = (constraint.data.spacing - constraint.spacing) * alpha;
                    constraint.spacing = constraintSpacing + var36;
                }
                break;
            }
            return;
        }
        var spacing: Float;
        if (time >= frames[frames.length - 2]) {
            spacing = frames[frames.length + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 2);
            spacing = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 2.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -2] - frameTime));
            var var89: Float = (frames[frame + 1] - spacing) * percent;
            spacing += var89;
        }
        if (pose == 0) {
            var dataSpacing: Float = constraint.data.spacing;
            var var97: Float = (spacing - constraint.data.spacing) * alpha;
            constraint.spacing = dataSpacing + var97;
        } else {
            var constraintSpacing2: Float = constraint.spacing;
            var var102: Float = (spacing - constraint.spacing) * alpha;
            constraint.spacing = constraintSpacing2 + var102;
        }
    }
}

class PathConstraintMixTimeline extends spine.Animation.CurveTimeline {
    public var pathConstraintIndex: Int;
    public var frames: Array<Float>;

    public function new(frameCount: Int) {
        this.pathConstraintIndex = 0;
        super(frameCount);
        var var5: Float = frameCount * 3;
        var var16: Int = Std.int(var5);
        var var7: Array<Float> = ([] : Array<Float>);
        if (var5 > 0.0) {
            var var20: Int = var7.length;
            if (var16 < var20) {
                (cast var7.splice(var16, var16 - var20) : Array<Float>);
            } else {
                if (var20 < var16) {
                    while (var20 < var16) {
                        var7.push(0.0);
                        var20++;
                    }
                }
            }
        }
        this.frames = var7;
    }

    public override function getPropertyId(): Int {
        return (13 << 24) + this.pathConstraintIndex;
    }

    public override function apply(skeleton: spine.Skeleton, lastTime: Float, time: Float, events: Array<spine.Event>, alpha: Float, pose: Int, direction: Int): Void {
        var constraint: spine.PathConstraint = skeleton.pathConstraints[this.pathConstraintIndex];
        var frames: Array<Float> = this.frames;
        if (time < frames[0]) {
            var _continueAfterSwitch11: Bool = false;
            while (true) {
                if (pose == 0) {
                    constraint.rotateMix = constraint.data.rotateMix;
                    constraint.translateMix = constraint.data.translateMix;
                    return;
                }
                if (pose == 1) {
                    var constraintRotateMix: Float;
                    constraintRotateMix = constraint.rotateMix;
                    var var39: Float;
                    var39 = (constraint.data.rotateMix - constraint.rotateMix) * alpha;
                    constraint.rotateMix = constraintRotateMix + var39;
                    var constraintTranslateMix: Float;
                    constraintTranslateMix = constraint.translateMix;
                    var var46: Float;
                    var46 = (constraint.data.translateMix - constraint.translateMix) * alpha;
                    constraint.translateMix = constraintTranslateMix + var46;
                }
                break;
            }
            return;
        }
        var rotate: Float;
        var translate: Float;
        if (time >= frames[frames.length - 3]) {
            rotate = frames[frames.length + -2];
            translate = frames[frames.length + -1];
        } else {
            var frame: Int = spine.Animation.binarySearchWithStep(frames, time, 3);
            rotate = frames[frame + -2];
            translate = frames[frame + -1];
            var frameTime: Float = frames[frame];
            var percent: Float = super.getCurvePercent(Std.int(frame / 3.0 - 1.0), 1.0 - (time - frameTime) / (frames[frame + -3] - frameTime));
            var var113: Float = (frames[frame + 1] - rotate) * percent;
            rotate += var113;
            var var123: Float = (frames[frame + 2] - translate) * percent;
            translate += var123;
        }
        if (pose == 0) {
            var dataRotateMix: Float = constraint.data.rotateMix;
            var var131: Float = (rotate - constraint.data.rotateMix) * alpha;
            constraint.rotateMix = dataRotateMix + var131;
            var dataTranslateMix: Float = constraint.data.translateMix;
            var var138: Float = (translate - constraint.data.translateMix) * alpha;
            constraint.translateMix = dataTranslateMix + var138;
        } else {
            var constraintRotateMix2: Float = constraint.rotateMix;
            var var143: Float = (rotate - constraint.rotateMix) * alpha;
            constraint.rotateMix = constraintRotateMix2 + var143;
            var constraintTranslateMix2: Float = constraint.translateMix;
            var var148: Float = (translate - constraint.translateMix) * alpha;
            constraint.translateMix = constraintTranslateMix2 + var148;
        }
    }

    extern public inline function setFrame(frameIndex: Int, time: Float, rotateMix: Float, translateMix: Float): Void {
        frameIndex *= 3;
        this.frames[frameIndex] = time;
        this.frames[frameIndex + 1] = rotateMix;
        this.frames[frameIndex + 2] = translateMix;
    }
}
