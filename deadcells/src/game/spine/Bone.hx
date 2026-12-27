// This file has been completely decompiled.
package spine;

class Bone implements spine.Updatable {
    public var data: spine.BoneData;
    public var skeleton: spine.Skeleton;
    public var parent: spine.Bone;
    public var children: Array<spine.Bone>;
    public var x: Float;
    public var y: Float;
    public var rotation: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var shearX: Float;
    public var shearY: Float;
    public var ax: Float;
    public var ay: Float;
    public var arotation: Float;
    public var ascaleX: Float;
    public var ascaleY: Float;
    public var ashearX: Float;
    public var ashearY: Float;
    public var appliedValid: Bool;
    public var a: Float;
    public var b: Float;
    public var worldX: Float;
    public var c: Float;
    public var d: Float;
    public var worldY: Float;
    public var sorted: Bool;

    public function new(data: spine.BoneData, skeleton: spine.Skeleton, parent: spine.Bone) {
        this.sorted = false;
        this.worldY = 0.0;
        this.d = 0.0;
        this.c = 0.0;
        this.worldX = 0.0;
        this.b = 0.0;
        this.a = 0.0;
        this.appliedValid = false;
        this.ashearY = 0.0;
        this.ashearX = 0.0;
        this.ascaleY = 0.0;
        this.ascaleX = 0.0;
        this.arotation = 0.0;
        this.ay = 0.0;
        this.ax = 0.0;
        this.shearY = 0.0;
        this.shearX = 0.0;
        this.scaleY = 0.0;
        this.scaleX = 0.0;
        this.rotation = 0.0;
        this.y = 0.0;
        this.x = 0.0;
        this.children = ([] : Array<spine.Bone>);
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        this.data = data;
        this.skeleton = skeleton;
        this.parent = parent;
        var data2: spine.BoneData = this.data;
        this.x = data2.x;
        this.y = data2.y;
        this.rotation = data2.rotation;
        this.scaleX = data2.scaleX;
        this.scaleY = data2.scaleY;
        this.shearX = data2.shearX;
        this.shearY = data2.shearY;
    }

    public function update(): Void {
        this.updateWorldTransformWithData(this.x, this.y, this.rotation, this.scaleX, this.scaleY, this.shearX, this.shearY);
    }

    public function updateWorldTransform(): Void {
        this.updateWorldTransformWithData(this.x, this.y, this.rotation, this.scaleX, this.scaleY, this.shearX, this.shearY);
    }

    public function updateWorldTransformWithData(x: Float, y: Float, rotation: Float, scaleX: Float, scaleY: Float, shearX: Float, shearY: Float): Void {
        this.ax = x;
        this.ay = y;
        this.arotation = rotation;
        this.ascaleX = scaleX;
        this.ascaleY = scaleY;
        this.ashearX = shearX;
        this.ashearY = shearY;
        this.appliedValid = true;
        var parent: spine.Bone = this.parent;
        if (parent == null) {
            var rotationY: Float = rotation + 90.0 + shearY;
            var la: Float = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            var lb: Float = Math.cos(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            var lc: Float = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            var ld: Float = Math.sin(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            var skeleton: spine.Skeleton = this.skeleton;
            if (skeleton.flipX) {
                x = -x;
                la = -la;
                lb = -lb;
            }
            if (skeleton.flipY) {
                y = -y;
                lc = -lc;
                ld = -ld;
            }
            this.a = la;
            this.b = lb;
            this.c = lc;
            this.d = ld;
            this.worldX = x + skeleton.x;
            this.worldY = y + skeleton.y;
            return;
        }
        var pa: Float = parent.a;
        var pb: Float = parent.b;
        var pc: Float = parent.c;
        var pd: Float = parent.d;
        this.worldX = pa * x + pb * y + parent.worldX;
        this.worldY = pc * x + pd * y + parent.worldY;
        var mode: Int = this.data.transformMode;
        if (mode == 0) {
            var rotationY: Float = rotation + 90.0 + shearY;
            var la: Float = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            var lb: Float = Math.cos(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            var lc: Float = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            var ld: Float = Math.sin(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            this.a = pa * la + pb * lc;
            this.b = pa * lb + pb * ld;
            this.c = pc * la + pd * lc;
            this.d = pc * lb + pd * ld;
            return;
        } else if (mode == 1) {
            var rotationY: Float = rotation + 90.0 + shearY;
            this.a = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            this.b = Math.cos(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            this.c = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            this.d = Math.sin(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
        } else if (mode == 2) {
            var s: Float = pa * pa + pc * pc;
            var prx: Float = 0.0;
            if (s > 0.0001) {
                s = Math.abs(pa * pd - pb * pc) / s;
                pb = pc * s;
                pd = pa * s;
                prx = Math.atan2(pc, pa) * spine.utils.SpineUtils.radDeg;
            } else {
                pa = 0.0;
                pc = 0.0;
                prx = 90.0 - Math.atan2(pd, pb) * spine.utils.SpineUtils.radDeg;
            }
            var rx: Float = rotation + shearX - prx;
            var ry: Float = rotation + shearY - prx + 90.0;
            var la: Float = Math.cos(rx * spine.utils.SpineUtils.degRad) * scaleX;
            var lb: Float = Math.cos(ry * spine.utils.SpineUtils.degRad) * scaleY;
            var lc: Float = Math.sin(rx * spine.utils.SpineUtils.degRad) * scaleX;
            var ld: Float = Math.sin(ry * spine.utils.SpineUtils.degRad) * scaleY;
            this.a = pa * la - pb * lc;
            this.b = pa * lb - pb * ld;
            this.c = pc * la + pd * lc;
            this.d = pc * lb + pd * ld;
        } else if (mode == 3) {
            var cos: Float = Math.cos(rotation * spine.utils.SpineUtils.degRad);
            var sin: Float = Math.sin(rotation * spine.utils.SpineUtils.degRad);
            var za: Float = pa * cos + pb * sin;
            var zc: Float = pc * cos + pd * sin;
            var s: Float = Math.sqrt(za * za + zc * zc);
            if (s > 0.00001) {
                s = 1.0 / s;
            }
            za *= s;
            zc *= s;
            s = Math.sqrt(za * za + zc * zc);
            var r: Float = 1.57079635 + Math.atan2(zc, za);
            var zb: Float = Math.cos(r) * s;
            var zd: Float = Math.sin(r) * s;
            var la: Float = Math.cos(shearX * spine.utils.SpineUtils.degRad) * scaleX;
            var lb: Float = Math.cos((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
            var lc: Float = Math.sin(shearX * spine.utils.SpineUtils.degRad) * scaleX;
            var ld: Float = Math.sin((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
            if (this.data.transformMode != 4 ? pa * pd - pb * pc < 0.0 : this.skeleton.flipX != this.skeleton.flipY) {
                zb = -zb;
                zd = -zd;
            }
            this.a = za * la + zb * lc;
            this.b = za * lb + zb * ld;
            this.c = zc * la + zd * lc;
            this.d = zc * lb + zd * ld;
            return;
        } else if (mode == 4) {
            var cos: Float = Math.cos(rotation * spine.utils.SpineUtils.degRad);
            var sin: Float = Math.sin(rotation * spine.utils.SpineUtils.degRad);
            var za: Float = pa * cos + pb * sin;
            var zc: Float = pc * cos + pd * sin;
            var s: Float = Math.sqrt(za * za + zc * zc);
            if (s > 0.00001) {
                s = 1.0 / s;
            }
            za *= s;
            zc *= s;
            s = Math.sqrt(za * za + zc * zc);
            var r: Float = 1.57079635 + Math.atan2(zc, za);
            var zb: Float = Math.cos(r) * s;
            var zd: Float = Math.sin(r) * s;
            var la: Float = Math.cos(shearX * spine.utils.SpineUtils.degRad) * scaleX;
            var lb: Float = Math.cos((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
            var lc: Float = Math.sin(shearX * spine.utils.SpineUtils.degRad) * scaleX;
            var ld: Float = Math.sin((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
            if (this.data.transformMode != 4 ? pa * pd - pb * pc < 0.0 : this.skeleton.flipX != this.skeleton.flipY) {
                zb = -zb;
                zd = -zd;
            }
            this.a = za * la + zb * lc;
            this.b = za * lb + zb * ld;
            this.c = zc * la + zd * lc;
            this.d = zc * lb + zd * ld;
            return;
        }
        if (this.skeleton.flipX) {
            this.a = -this.a;
            this.b = -this.b;
        }
        if (this.skeleton.flipY) {
            this.c = -this.c;
            this.d = -this.d;
        }
    }
}
