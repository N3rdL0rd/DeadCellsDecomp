// This file has been completely decompiled.
package spine;

class IkConstraint implements spine.Constraint {
    public var data: spine.IkConstraintData;
    public var bones: Array<spine.Bone>;
    public var target: spine.Bone;
    public var mix: Float;
    public var bendDirection: Int;

    public function new(data: spine.IkConstraintData, skeleton: spine.Skeleton) {
        this.bendDirection = 0;
        this.mix = 1.0;
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        this.data = data;
        this.mix = data.mix;
        this.bendDirection = data.bendDirection;
        var bonesLength: Int = data.bones.length;
        this.bones = ([] : Array<spine.Bone>);
        for (boneData in data.bones) {
            this.bones.push(skeleton.findBone(boneData.name));
        }
        var targetName: String = data.target.name;
        this.target = skeleton.findBone(targetName);
    }

    public static function applyOne(bone: spine.Bone, targetX: Float, targetY: Float, alpha: Float): Void {
        if (!bone.appliedValid) {
            bone.appliedValid = true;
            var boneParent: spine.Bone = bone.parent;
            if (boneParent == null) {
                bone.ax = bone.worldX;
                bone.ay = bone.worldY;
                bone.arotation = Math.atan2(bone.c, bone.a) * spine.utils.SpineUtils.radDeg;
                bone.ascaleX = Math.sqrt(bone.a * bone.a + bone.c * bone.c);
                bone.ascaleY = Math.sqrt(bone.b * bone.b + bone.d * bone.d);
                bone.ashearX = 0.0;
                bone.ashearY = Math.atan2(bone.a * bone.b + bone.c * bone.d, bone.a * bone.d - bone.b * bone.c) * spine.utils.SpineUtils.radDeg;
            } else {
                var a2: Float;
                a2 = boneParent.a;
                var b2: Float;
                b2 = boneParent.b;
                var c2: Float;
                c2 = boneParent.c;
                var d2: Float;
                d2 = boneParent.d;
                var var70: Float;
                var70 = 1.0 / (a2 * d2 - b2 * c2);
                var var73: Float;
                var73 = bone.worldX - boneParent.worldX;
                var var75: Float;
                var75 = bone.worldY - boneParent.worldY;
                bone.ax = var73 * d2 * var70 - var75 * b2 * var70;
                bone.ay = var75 * a2 * var70 - var73 * c2 * var70;
                var var85: Float;
                var85 = var70 * d2;
                var var86: Float;
                var86 = var70 * a2;
                var var17: Float;
                var17 = var70 * b2;
                var var18: Float;
                var18 = var70 * c2;
                var var88: Float;
                var88 = var85 * bone.a - var17 * bone.c;
                var var92: Float;
                var92 = var85 * bone.b - var17 * bone.d;
                var var96: Float;
                var96 = var86 * bone.c - var18 * bone.a;
                var var100: Float;
                var100 = var86 * bone.d - var18 * bone.b;
                bone.ashearX = 0.0;
                bone.ascaleX = Math.sqrt(var88 * var88 + var96 * var96);
                if (bone.ascaleX > 0.0001) {
                    var var110: Float;
                    var110 = var88 * var100 - var92 * var96;
                    bone.ascaleY = (var88 * var100 - var92 * var96) / bone.ascaleX;
                    bone.ashearY = Math.atan2(var88 * var92 + var96 * var100, var110) * spine.utils.SpineUtils.radDeg;
                    bone.arotation = Math.atan2(var96, var88) * spine.utils.SpineUtils.radDeg;
                } else {
                    bone.ascaleX = 0.0;
                    bone.ascaleY = Math.sqrt(var92 * var92 + var100 * var100);
                    bone.ashearY = 0.0;
                    bone.arotation = 90.0 - Math.atan2(var100, var92) * spine.utils.SpineUtils.radDeg;
                }
            }
        }
        var p: spine.Bone = bone.parent;
        var id: Float = 1.0 / (p.a * p.d - p.b * p.c);
        var x: Float = targetX - p.worldX;
        var y: Float = targetY - p.worldY;
        var tx: Float = (x * p.d - y * p.b) * id - bone.ax;
        var ty: Float = (y * p.a - x * p.c) * id - bone.ay;
        var rotationIK: Float = Math.atan2(ty, tx) * spine.utils.SpineUtils.radDeg - bone.ashearX - bone.arotation;
        if (bone.ascaleX < 0.0) {
            rotationIK += 180.0;
        }
        if (rotationIK > 180.0) {
            rotationIK -= 360.0;
        } else {
            if (rotationIK < -180.0) {
                rotationIK += 360.0;
            }
        }
        bone.updateWorldTransformWithData(bone.ax, bone.ay, bone.arotation + rotationIK * alpha, bone.ascaleX, bone.ascaleY, bone.ashearX, bone.ashearY);
    }

    public static function applyTwo(parent: spine.Bone, child: spine.Bone, targetX: Float, targetY: Float, bendDir: Int, alpha: Float): Void {
        if (alpha == 0.0) {
            child.updateWorldTransform();
            return;
        }
        if (!parent.appliedValid) {
            parent.appliedValid = true;
            var parentParent: spine.Bone = parent.parent;
            if (parentParent == null) {
                parent.ax = parent.worldX;
                parent.ay = parent.worldY;
                parent.arotation = Math.atan2(parent.c, parent.a) * spine.utils.SpineUtils.radDeg;
                parent.ascaleX = Math.sqrt(parent.a * parent.a + parent.c * parent.c);
                parent.ascaleY = Math.sqrt(parent.b * parent.b + parent.d * parent.d);
                parent.ashearX = 0.0;
                parent.ashearY = Math.atan2(parent.a * parent.b + parent.c * parent.d, parent.a * parent.d - parent.b * parent.c) * spine.utils.SpineUtils.radDeg;
            } else {
                var a3: Float;
                a3 = parentParent.a;
                var b2: Float;
                b2 = parentParent.b;
                var c3: Float;
                c3 = parentParent.c;
                var d2: Float;
                d2 = parentParent.d;
                var var104: Float;
                var104 = 1.0 / (a3 * d2 - b2 * c3);
                var var107: Float;
                var107 = parent.worldX - parentParent.worldX;
                var var109: Float;
                var109 = parent.worldY - parentParent.worldY;
                parent.ax = var107 * d2 * var104 - var109 * b2 * var104;
                parent.ay = var109 * a3 * var104 - var107 * c3 * var104;
                var var119: Float;
                var119 = var104 * d2;
                var var120: Float;
                var120 = var104 * a3;
                var var19: Float;
                var19 = var104 * b2;
                var var20: Float;
                var20 = var104 * c3;
                var var122: Float;
                var122 = var119 * parent.a - var19 * parent.c;
                var var126: Float;
                var126 = var119 * parent.b - var19 * parent.d;
                var var130: Float;
                var130 = var120 * parent.c - var20 * parent.a;
                var var134: Float;
                var134 = var120 * parent.d - var20 * parent.b;
                parent.ashearX = 0.0;
                parent.ascaleX = Math.sqrt(var122 * var122 + var130 * var130);
                if (parent.ascaleX > 0.0001) {
                    var var144: Float;
                    var144 = var122 * var134 - var126 * var130;
                    parent.ascaleY = (var122 * var134 - var126 * var130) / parent.ascaleX;
                    parent.ashearY = Math.atan2(var122 * var126 + var130 * var134, var144) * spine.utils.SpineUtils.radDeg;
                    parent.arotation = Math.atan2(var130, var122) * spine.utils.SpineUtils.radDeg;
                } else {
                    parent.ascaleX = 0.0;
                    parent.ascaleY = Math.sqrt(var126 * var126 + var134 * var134);
                    parent.ashearY = 0.0;
                    parent.arotation = 90.0 - Math.atan2(var134, var126) * spine.utils.SpineUtils.radDeg;
                }
            }
        }
        if (!child.appliedValid) {
            child.appliedValid = true;
            var childParent: spine.Bone = child.parent;
            if (childParent == null) {
                child.ax = child.worldX;
                child.ay = child.worldY;
                child.arotation = Math.atan2(child.c, child.a) * spine.utils.SpineUtils.radDeg;
                child.ascaleX = Math.sqrt(child.a * child.a + child.c * child.c);
                child.ascaleY = Math.sqrt(child.b * child.b + child.d * child.d);
                child.ashearX = 0.0;
                child.ashearY = Math.atan2(child.a * child.b + child.c * child.d, child.a * child.d - child.b * child.c) * spine.utils.SpineUtils.radDeg;
            } else {
                var a4: Float;
                a4 = childParent.a;
                var b3: Float;
                b3 = childParent.b;
                var c4: Float;
                c4 = childParent.c;
                var d3: Float;
                d3 = childParent.d;
                var var223: Float;
                var223 = 1.0 / (a4 * d3 - b3 * c4);
                var var226: Float;
                var226 = child.worldX - childParent.worldX;
                var var229: Float;
                var229 = child.worldY - childParent.worldY;
                child.ax = var226 * d3 * var223 - var229 * b3 * var223;
                child.ay = var229 * a4 * var223 - var226 * c4 * var223;
                var var240: Float;
                var240 = var223 * d3;
                var var241: Float;
                var241 = var223 * a4;
                var var242: Float;
                var242 = var223 * b3;
                var var243: Float;
                var243 = var223 * c4;
                var var248: Float;
                var248 = var240 * child.a - var242 * child.c;
                var var253: Float;
                var253 = var240 * child.b - var242 * child.d;
                var var258: Float;
                var258 = var241 * child.c - var243 * child.a;
                var var263: Float;
                var263 = var241 * child.d - var243 * child.b;
                child.ashearX = 0.0;
                child.ascaleX = Math.sqrt(var248 * var248 + var258 * var258);
                if (child.ascaleX > 0.0001) {
                    var var273: Float;
                    var273 = var248 * var263 - var253 * var258;
                    child.ascaleY = (var248 * var263 - var253 * var258) / child.ascaleX;
                    child.ashearY = Math.atan2(var248 * var253 + var258 * var263, var273) * spine.utils.SpineUtils.radDeg;
                    child.arotation = Math.atan2(var258, var248) * spine.utils.SpineUtils.radDeg;
                } else {
                    child.ascaleX = 0.0;
                    child.ascaleY = Math.sqrt(var253 * var253 + var263 * var263);
                    child.ashearY = 0.0;
                    child.arotation = 90.0 - Math.atan2(var263, var253) * spine.utils.SpineUtils.radDeg;
                }
            }
        }
        var px: Float = parent.ax;
        var py: Float = parent.ay;
        var psx: Float = parent.ascaleX;
        var psy: Float = parent.ascaleY;
        var csx: Float = child.ascaleX;
        var os1: Int = 0;
        var os2: Int = 0;
        var s2: Int = 0;
        var var301: Int;
        if (psx < 0.0) {
            psx = -psx;
            os1 = 180;
            var301 = -1;
            s2 = -1;
        } else {
            os1 = 0;
            var301 = 1;
            s2 = 1;
        }
        if (psy < 0.0) {
            psy = -psy;
            s2 = -var301;
        }
        if (csx < 0.0) {
            csx = -csx;
            os2 = 180;
        } else {
            os2 = 0;
        }
        var cx: Float = child.ax;
        var cy: Float = 0.0;
        var cwx: Float = 0.0;
        var cwy: Float = 0.0;
        var a: Float = parent.a;
        var b: Float = parent.b;
        var c: Float = parent.c;
        var d: Float = parent.d;
        var u: Bool = Math.abs(psx - psy) <= 0.0001;
        if (!u) {
            cy = 0.0;
            cwx = a * cx + parent.worldX;
            cwy = c * cx + parent.worldY;
        } else {
            cy = child.ay;
            cwx = a * cx + b * cy + parent.worldX;
            cwy = c * cx + d * cy + parent.worldY;
        }
        var pp: spine.Bone = parent.parent;
        a = pp.a;
        b = pp.b;
        c = pp.c;
        d = pp.d;
        var id: Float = 1.0 / (a * d - b * c);
        var x: Float = targetX - pp.worldX;
        var y: Float = targetY - pp.worldY;
        var tx: Float = (x * d - y * b) * id - px;
        var ty: Float = (y * a - x * c) * id - py;
        x = cwx - pp.worldX;
        y = cwy - pp.worldY;
        var dx: Float = (x * d - y * b) * id - px;
        var dy: Float = (y * a - x * c) * id - py;
        var l1: Float = Math.sqrt(dx * dx + dy * dy);
        var l2: Float = child.data.length * csx;
        var a1: Float = 0.0;
        var a2: Float = 0.0;
        while (true) {
            var _gotoLabel_outer: Int;
            _gotoLabel_outer = 0;
            if (u) {
                l2 *= psx;
                var cos: Float = (tx * tx + ty * ty - l1 * l1 - l2 * l2) / (2.0 * l1 * l2);
                if (cos < -1.0) {
                    cos = -1.0;
                } else {
                    if (cos > 1.0) {
                        cos = 1.0;
                    }
                }
                a2 = Math.acos(cos) * bendDir;
                a = l1 + l2 * cos;
                b = l2 * Math.sin(a2);
                a1 = Math.atan2(ty * a - tx * b, tx * a + ty * b);
            } else {
                a = psx * l2;
                b = psy * l2;
                var aa: Float = a * a;
                var bb: Float = b * b;
                var dd: Float = tx * tx + ty * ty;
                var ta: Float = Math.atan2(ty, tx);
                c = bb * l1 * l1 + aa * dd - aa * bb;
                var c1: Float = -2.0 * bb * l1;
                var c2: Float = bb - aa;
                d = c1 * c1 - 4.0 * c2 * c;
                if (d >= 0.0) {
                    var q: Float;
                    q = Math.sqrt(d);
                    if (c1 < 0.0) {
                        q = -q;
                    }
                    var var400: Float;
                    var400 = c1 + q;
                    q = -var400 / 2.0;
                    var r0: Float;
                    r0 = q / c2;
                    var r1: Float;
                    r1 = c / q;
                    var r: Float;
                    if (Math.abs(r0) < Math.abs(r1)) {
                        r = r0;
                    } else {
                        r = r1;
                    }
                    if (dd >= r * r) {
                        y = Math.sqrt(dd - r * r) * bendDir;
                        a1 = ta - Math.atan2(y, r);
                        a2 = Math.atan2(y / psy, (r - l1) / psx);
                        var _gotoLabel_outer1: Int;
                        _gotoLabel_outer1 = 1;
                        break;
                    }
                }
                var minAngle: Float = 3.1415927;
                var minX: Float = l1 - a;
                var minDist: Float = minX * minX;
                var minY: Float = 0.0;
                var maxAngle: Float = 0.0;
                var maxX: Float = l1 + a;
                var maxDist: Float = maxX * maxX;
                var maxY: Float = 0.0;
                c = -a * l1 / (aa - bb);
                if (c >= -1.0 && c <= 1.0) {
                    var var418: Float;
                    var418 = Math.acos(c);
                    c = var418;
                    x = a * Math.cos(c) + l1;
                    y = b * Math.sin(c);
                    d = x * x + y * y;
                    if (d < minDist) {
                        minAngle = c;
                        minDist = d;
                        minX = x;
                        minY = y;
                    }
                    if (maxDist < d) {
                        maxAngle = c;
                        maxDist = d;
                        maxX = x;
                        maxY = y;
                    }
                }
                if ((minDist + maxDist) / 2.0 >= dd) {
                    a1 = ta - Math.atan2(minY * bendDir, minX);
                    a2 = minAngle * bendDir;
                } else {
                    a1 = ta - Math.atan2(maxY * bendDir, maxX);
                    a2 = maxAngle * bendDir;
                }
            }
            if (_gotoLabel_outer == 0) {
                break;
            }
        }
        var var443: Float = Math.atan2(cy, cx) * s2;
        var rotation: Float = parent.arotation;
        var var450: Float = (a1 - var443) * spine.utils.SpineUtils.radDeg + os1 - rotation;
        a1 = var450;
        if (var450 > 180.0) {
            a1 = var450 - 360.0;
        } else {
            if (var450 < -180.0) {
                a1 = var450 + 360.0;
            }
        }
        parent.updateWorldTransformWithData(px, py, rotation + a1 * alpha, parent.ascaleX, parent.ascaleY, 0.0, 0.0);
        rotation = child.arotation;
        var var474: Float = ((a2 + var443) * spine.utils.SpineUtils.radDeg - child.ashearX) * s2 + os2 - rotation;
        a2 = var474;
        if (var474 > 180.0) {
            a2 = var474 - 360.0;
        } else {
            if (var474 < -180.0) {
                a2 = var474 + 360.0;
            }
        }
        child.updateWorldTransformWithData(cx, cy, rotation + a2 * alpha, child.ascaleX, child.ascaleY, child.ashearX, child.ashearY);
    }

    public function update(): Void {
        var target: spine.Bone = this.target;
        var bones: Array<spine.Bone> = cast this.bones;
        var _continueAfterSwitch0: Bool = false;
        if (true) {
            var _switchCond0: Int = bones.length;
            var var9: spine.Bone;
            var var24: spine.Bone;
            switch (_switchCond0) {
                case 1:
                    if (bones.length > 0) {
                        var9 = bones[0];
                    } else {
                        var9 = null;
                    }
                    spine.IkConstraint.applyOne(var9, target.worldX, target.worldY, this.mix);
                case 2:
                    if (bones.length > 0) {
                        var24 = bones[0];
                    } else {
                        var24 = null;
                    }
                    spine.IkConstraint.applyTwo(var24, bones[1], target.worldX, target.worldY, this.bendDirection, this.mix);
            }
        }
    }
}
