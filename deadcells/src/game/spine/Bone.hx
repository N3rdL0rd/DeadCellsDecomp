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
        var la: Float;
        var lb: Float;
        var lc: Float;
        var ld: Float;
        var cos: Float;
        var sin: Float;
        if (parent == null) {
            var rotationY: Float = rotation + 90.0 + shearY;
            la = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            lb = Math.cos(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
            lc = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
            ld = Math.sin(rotationY * spine.utils.SpineUtils.degRad) * scaleY;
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
        var parentWorldX: Float = parent.worldX;
        this.worldX = pa * x + pb * y + parentWorldX;
        var parentWorldY: Float = parent.worldY;
        this.worldY = pc * x + pd * y + parentWorldY;
        var _continueAfterSwitch0: Bool = false;
        if (true) {
            var _switchCond0: Int = this.data.transformMode;
            if (_switchCond0 == 0) {
                var var73: Float;
                var73 = rotation + 90.0 + shearY;
                la = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
                lb = Math.cos(var73 * spine.utils.SpineUtils.degRad) * scaleY;
                lc = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
                ld = Math.sin(var73 * spine.utils.SpineUtils.degRad) * scaleY;
                this.a = pa * la + pb * lc;
                this.b = pa * lb + pb * ld;
                this.c = pc * la + pd * lc;
                this.d = pc * lb + pd * ld;
                return;
            }
            var s: Float;
            var za: Float;
            var zc: Float;
            var zb: Float;
            var zd: Float;
            var var103: Float;
            var var129: Float;
            var prx: Float;
            var var151: Float;
            var var155: Float;
            var var160: Float;
            switch (_switchCond0) {
                case 1:
                    var103 = rotation + 90.0 + shearY;
                    this.a = Math.cos((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
                    this.b = Math.cos(var103 * spine.utils.SpineUtils.degRad) * scaleY;
                    this.c = Math.sin((rotation + shearX) * spine.utils.SpineUtils.degRad) * scaleX;
                    this.d = Math.sin(var103 * spine.utils.SpineUtils.degRad) * scaleY;
                case 2:
                    var129 = pa * pa + pc * pc;
                    prx = 0.0;
                    if (var129 > 0.0001) {
                        s = Math.abs(pa * pd - pb * pc) / var129;
                        pb = pc * s;
                        pd = pa * s;
                        prx = Math.atan2(pc, pa) * spine.utils.SpineUtils.radDeg;
                    } else {
                        pa = 0.0;
                        pc = 0.0;
                        prx = 90.0 - Math.atan2(pd, pb) * spine.utils.SpineUtils.radDeg;
                    }
                    var151 = rotation + shearX - prx;
                    var155 = rotation + shearY - prx + 90.0;
                    var160 = Math.cos(var151 * spine.utils.SpineUtils.degRad) * scaleX;
                    lb = Math.cos(var155 * spine.utils.SpineUtils.degRad) * scaleY;
                    lc = Math.sin(var151 * spine.utils.SpineUtils.degRad) * scaleX;
                    ld = Math.sin(var155 * spine.utils.SpineUtils.degRad) * scaleY;
                    this.a = pa * var160 - pb * lc;
                    this.b = pa * lb - pb * ld;
                    this.c = pc * var160 + pd * lc;
                    this.d = pc * lb + pd * ld;
                default:
                    if (_switchCond0 == 3) {
                        cos = Math.cos(rotation * spine.utils.SpineUtils.degRad);
                        sin = Math.sin(rotation * spine.utils.SpineUtils.degRad);
                        var var191: Float;
                        var191 = pa * cos + pb * sin;
                        var var194: Float;
                        var194 = pc * cos + pd * sin;
                        s = Math.sqrt(var191 * var191 + (pc * cos + pd * sin) * (pc * cos + pd * sin));
                        if (s > 1e-05) {
                            s = 1.0 / s;
                        }
                        za = var191 * s;
                        zc = var194 * s;
                        s = Math.sqrt(za * za + zc * zc);
                        var var209: Float;
                        var209 = 1.57079635 + Math.atan2(zc, za);
                        var var210: Float;
                        var210 = Math.cos(var209) * s;
                        var var211: Float;
                        var211 = Math.sin(var209) * s;
                        la = Math.cos(shearX * spine.utils.SpineUtils.degRad) * scaleX;
                        lb = Math.cos((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
                        lc = Math.sin(shearX * spine.utils.SpineUtils.degRad) * scaleX;
                        ld = Math.sin((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
                        var var234: Bool;
                        if (this.data.transformMode != 4) {
                            var234 = pa * pd - pb * pc < 0.0;
                        } else {
                            var234 = this.skeleton.flipX != this.skeleton.flipY;
                        }
                        var var2810: Float;
                        var var2910: Float;
                        if (var234) {
                            zb = -var210;
                            zd = -var211;
                            var2810 = zb;
                            var2910 = zd;
                        } else {
                            var2810 = var210;
                            var2910 = var211;
                        }
                        this.a = za * la + var2810 * lc;
                        this.b = za * lb + var2810 * ld;
                        this.c = zc * la + var2910 * lc;
                        this.d = zc * lb + var2910 * ld;
                        return;
                    }
                    if (_switchCond0 == 4) {
                        cos = Math.cos(rotation * spine.utils.SpineUtils.degRad);
                        sin = Math.sin(rotation * spine.utils.SpineUtils.degRad);
                        za = pa * cos + pb * sin;
                        zc = pc * cos + pd * sin;
                        s = Math.sqrt(za * za + zc * zc);
                        if (s > 1e-05) {
                            s = 1.0 / s;
                        }
                        za *= s;
                        zc *= s;
                        s = Math.sqrt(za * za + zc * zc);
                        var var276: Float;
                        var276 = 1.57079635 + Math.atan2(zc, za);
                        zb = Math.cos(var276) * s;
                        zd = Math.sin(var276) * s;
                        la = Math.cos(shearX * spine.utils.SpineUtils.degRad) * scaleX;
                        lb = Math.cos((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
                        lc = Math.sin(shearX * spine.utils.SpineUtils.degRad) * scaleX;
                        ld = Math.sin((90.0 + shearY) * spine.utils.SpineUtils.degRad) * scaleY;
                        var var306: Bool;
                        if (this.data.transformMode != 4) {
                            var306 = pa * pd - pb * pc < 0.0;
                        } else {
                            var306 = this.skeleton.flipX != this.skeleton.flipY;
                        }
                        if (var306) {
                            zb = -zb;
                            zd = -zd;
                        }
                        this.a = za * la + zb * lc;
                        this.b = za * lb + zb * ld;
                        this.c = zc * la + zd * lc;
                        this.d = zc * lb + zd * ld;
                        return;
                    }
            }
        }
        if (this.skeleton.flipX) {
            var a2: Float = this.a;
            this.a = -a2;
            var b2: Float = this.b;
            this.b = -b2;
        }
        if (this.skeleton.flipY) {
            var c2: Float = this.c;
            this.c = -c2;
            var d2: Float = this.d;
            this.d = -d2;
        }
    }
}
