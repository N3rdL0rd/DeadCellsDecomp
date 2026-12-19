// This file has been completely decompiled.
package spine;

class TransformConstraint implements spine.Constraint {
    public var data: spine.TransformConstraintData;
    public var bones: Array<spine.Bone>;
    public var target: spine.Bone;
    public var rotateMix: Float;
    public var translateMix: Float;
    public var scaleMix: Float;
    public var shearMix: Float;
    public var temp: spine.support.math.Vector2;

    public function new(data: spine.TransformConstraintData, skeleton: spine.Skeleton) {
        this.temp = new spine.support.math.Vector2();
        this.shearMix = 0.0;
        this.scaleMix = 0.0;
        this.translateMix = 0.0;
        this.rotateMix = 0.0;
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        this.data = data;
        this.rotateMix = data.rotateMix;
        this.translateMix = data.translateMix;
        this.scaleMix = data.scaleMix;
        this.shearMix = data.shearMix;
        var bonesLength: Int = data.bones.length;
        this.bones = ([] : Array<spine.Bone>);
        for (boneData in data.bones) {
            this.bones.push(skeleton.findBone(boneData.name));
        }
        var targetName: String = data.target.name;
        this.target = skeleton.findBone(targetName);
    }

    public function update(): Void {
        if (this.data.local) {
            if (this.data.relative) {
                var rotateMix2: Float;
                rotateMix2 = this.rotateMix;
                var translateMix2: Float;
                translateMix2 = this.translateMix;
                var scaleMix2: Float;
                scaleMix2 = this.scaleMix;
                var shearMix2: Float;
                shearMix2 = this.shearMix;
                var target2: spine.Bone;
                target2 = this.target;
                if (!target2.appliedValid) {
                    target2.appliedValid = true;
                    var parent2: spine.Bone;
                    parent2 = target2.parent;
                    if (parent2 == null) {
                        target2.ax = target2.worldX;
                        target2.ay = target2.worldY;
                        target2.arotation = Math.atan2(target2.c, target2.a) * spine.utils.SpineUtils.radDeg;
                        target2.ascaleX = Math.sqrt(target2.a * target2.a + target2.c * target2.c);
                        target2.ascaleY = Math.sqrt(target2.b * target2.b + target2.d * target2.d);
                        target2.ashearX = 0.0;
                        target2.ashearY = Math.atan2(target2.a * target2.b + target2.c * target2.d, target2.a * target2.d - target2.b * target2.c) * spine.utils.SpineUtils.radDeg;
                    } else {
                        var a2: Float;
                        a2 = parent2.a;
                        var b2: Float;
                        b2 = parent2.b;
                        var c2: Float;
                        c2 = parent2.c;
                        var d2: Float;
                        d2 = parent2.d;
                        var var86: Float;
                        var86 = 1.0 / (a2 * d2 - b2 * c2);
                        var var89: Float;
                        var89 = target2.worldX - parent2.worldX;
                        var var91: Float;
                        var91 = target2.worldY - parent2.worldY;
                        target2.ax = var89 * d2 * var86 - var91 * b2 * var86;
                        target2.ay = var91 * a2 * var86 - var89 * c2 * var86;
                        var var101: Float;
                        var101 = var86 * d2;
                        var var102: Float;
                        var102 = var86 * a2;
                        var var21: Float;
                        var21 = var86 * b2;
                        var var22: Float;
                        var22 = var86 * c2;
                        var var104: Float;
                        var104 = var101 * target2.a - var21 * target2.c;
                        var var108: Float;
                        var108 = var101 * target2.b - var21 * target2.d;
                        var var112: Float;
                        var112 = var102 * target2.c - var22 * target2.a;
                        var var116: Float;
                        var116 = var102 * target2.d - var22 * target2.b;
                        target2.ashearX = 0.0;
                        target2.ascaleX = Math.sqrt(var104 * var104 + var112 * var112);
                        if (target2.ascaleX > 0.0001) {
                            var var126: Float;
                            var126 = var104 * var116 - var108 * var112;
                            target2.ascaleY = (var104 * var116 - var108 * var112) / target2.ascaleX;
                            target2.ashearY = Math.atan2(var104 * var108 + var112 * var116, var126) * spine.utils.SpineUtils.radDeg;
                            target2.arotation = Math.atan2(var112, var104) * spine.utils.SpineUtils.radDeg;
                        } else {
                            target2.ascaleX = 0.0;
                            target2.ascaleY = Math.sqrt(var108 * var108 + var116 * var116);
                            target2.ashearY = 0.0;
                            target2.arotation = 90.0 - Math.atan2(var116, var108) * spine.utils.SpineUtils.radDeg;
                        }
                    }
                }
                var bones2: Array<spine.Bone>;
                bones2 = cast this.bones;
                var var31: Int;
                var31 = 0;
                var length2: Int;
                length2 = bones2.length;
                while (var31 < length2) {
                    var var151: spine.Bone;
                    var151 = bones2[var31];
                    if (!var151.appliedValid) {
                        var151.appliedValid = true;
                        var parent3: spine.Bone;
                        parent3 = var151.parent;
                        if (parent3 == null) {
                            var worldX2: Float;
                            worldX2 = var151.worldX;
                            var151.ax = var151.worldX;
                            var worldY2: Float;
                            worldY2 = var151.worldY;
                            var151.ay = var151.worldY;
                            var a3: Float;
                            a3 = var151.a;
                            var151.arotation = Math.atan2(var151.c, var151.a) * spine.utils.SpineUtils.radDeg;
                            var a4: Float;
                            a4 = var151.a;
                            var var164: Float;
                            var164 = var151.a * var151.a;
                            var c3: Float;
                            c3 = var151.c;
                            var151.ascaleX = Math.sqrt(var164 + var151.c * var151.c);
                            var b3: Float;
                            b3 = var151.b;
                            var var172: Float;
                            var172 = var151.b * var151.b;
                            var d3: Float;
                            d3 = var151.d;
                            var151.ascaleY = Math.sqrt(var172 + var151.d * var151.d);
                            var151.ashearX = 0.0;
                            var b4: Float;
                            b4 = var151.b;
                            var var181: Float;
                            var181 = var151.a * var151.b;
                            var d4: Float;
                            d4 = var151.d;
                            var var185: Float;
                            var185 = var181 + var151.c * var151.d;
                            var d5: Float;
                            d5 = var151.d;
                            var var188: Float;
                            var188 = var151.a * var151.d;
                            var c4: Float;
                            c4 = var151.c;
                            var151.ashearY = Math.atan2(var185, var188 - var151.b * var151.c) * spine.utils.SpineUtils.radDeg;
                        } else {
                            var a5: Float;
                            a5 = parent3.a;
                            var b5: Float;
                            b5 = parent3.b;
                            var c5: Float;
                            c5 = parent3.c;
                            var d6: Float;
                            d6 = parent3.d;
                            var var205: Float;
                            var205 = 1.0 / (a5 * d6 - b5 * c5);
                            var worldX3: Float;
                            worldX3 = parent3.worldX;
                            var var208: Float;
                            var208 = var151.worldX - parent3.worldX;
                            var worldY3: Float;
                            worldY3 = parent3.worldY;
                            var var211: Float;
                            var211 = var151.worldY - parent3.worldY;
                            var151.ax = var208 * d6 * var205 - var211 * b5 * var205;
                            var151.ay = var211 * a5 * var205 - var208 * c5 * var205;
                            var var222: Float;
                            var222 = var205 * d6;
                            var var223: Float;
                            var223 = var205 * a5;
                            var var224: Float;
                            var224 = var205 * b5;
                            var var225: Float;
                            var225 = var205 * c5;
                            var a6: Float;
                            a6 = var151.a;
                            var var227: Float;
                            var227 = var222 * var151.a;
                            var c6: Float;
                            c6 = var151.c;
                            var var230: Float;
                            var230 = var227 - var224 * var151.c;
                            var b6: Float;
                            b6 = var151.b;
                            var var232: Float;
                            var232 = var222 * var151.b;
                            var d7: Float;
                            d7 = var151.d;
                            var var235: Float;
                            var235 = var232 - var224 * var151.d;
                            var c7: Float;
                            c7 = var151.c;
                            var var237: Float;
                            var237 = var223 * var151.c;
                            var a7: Float;
                            a7 = var151.a;
                            var var240: Float;
                            var240 = var237 - var225 * var151.a;
                            var d8: Float;
                            d8 = var151.d;
                            var var242: Float;
                            var242 = var223 * var151.d;
                            var b7: Float;
                            b7 = var151.b;
                            var var245: Float;
                            var245 = var242 - var225 * var151.b;
                            var151.ashearX = 0.0;
                            var151.ascaleX = Math.sqrt(var230 * var230 + var240 * var240);
                            if (var151.ascaleX > 0.0001) {
                                var var255: Float;
                                var255 = var230 * var245 - var235 * var240;
                                var ascaleX2: Float;
                                ascaleX2 = var151.ascaleX;
                                var151.ascaleY = var255 / var151.ascaleX;
                                var151.ashearY = Math.atan2(var230 * var235 + var240 * var245, var255) * spine.utils.SpineUtils.radDeg;
                                var151.arotation = Math.atan2(var240, var230) * spine.utils.SpineUtils.radDeg;
                            } else {
                                var151.ascaleX = 0.0;
                                var151.ascaleY = Math.sqrt(var235 * var235 + var245 * var245);
                                var151.ashearY = 0.0;
                                var151.arotation = 90.0 - Math.atan2(var245, var235) * spine.utils.SpineUtils.radDeg;
                            }
                        }
                    }
                    var var281: Float;
                    var281 = var151.arotation;
                    if (rotateMix2 != 0.0) {
                        var data2: spine.TransformConstraintData;
                        data2 = this.data;
                        var281 += (target2.arotation + this.data.offsetRotation) * rotateMix2;
                    }
                    var var289: Float;
                    var289 = var151.ax;
                    var var290: Float;
                    var290 = var151.ay;
                    if (translateMix2 != 0.0) {
                        var data3: spine.TransformConstraintData;
                        data3 = this.data;
                        var289 += (target2.ax + this.data.offsetX) * translateMix2;
                        var data4: spine.TransformConstraintData;
                        data4 = this.data;
                        var290 += (target2.ay + this.data.offsetY) * translateMix2;
                    }
                    var var304: Float;
                    var304 = var151.ascaleX;
                    var var305: Float;
                    var305 = var151.ascaleY;
                    if (scaleMix2 > 0.0) {
                        var ascaleX3: Float;
                        ascaleX3 = target2.ascaleX;
                        var var309: Float;
                        var309 = target2.ascaleX - 1.0;
                        var data5: spine.TransformConstraintData;
                        data5 = this.data;
                        var304 *= (var309 + this.data.offsetScaleX) * scaleMix2 + 1.0;
                        var ascaleY2: Float;
                        ascaleY2 = target2.ascaleY;
                        var var319: Float;
                        var319 = target2.ascaleY - 1.0;
                        var data6: spine.TransformConstraintData;
                        data6 = this.data;
                        var305 *= (var319 + this.data.offsetScaleY) * scaleMix2 + 1.0;
                    }
                    var var327: Float;
                    var327 = var151.ashearY;
                    if (shearMix2 > 0.0) {
                        var data7: spine.TransformConstraintData;
                        data7 = this.data;
                        var327 += (target2.ashearY + this.data.offsetShearY) * shearMix2;
                    }
                    var ashearX2: Float;
                    ashearX2 = var151.ashearX;
                    var151.updateWorldTransformWithData(var289, var290, var281, var304, var305, var151.ashearX, var327);
                    var31++;
                }
            } else {
                var rotateMix3: Float;
                rotateMix3 = this.rotateMix;
                var translateMix3: Float;
                translateMix3 = this.translateMix;
                var scaleMix3: Float;
                scaleMix3 = this.scaleMix;
                var shearMix3: Float;
                shearMix3 = this.shearMix;
                var target3: spine.Bone;
                target3 = this.target;
                if (!target3.appliedValid) {
                    target3.appliedValid = true;
                    var parent4: spine.Bone;
                    parent4 = target3.parent;
                    if (parent4 == null) {
                        target3.ax = target3.worldX;
                        target3.ay = target3.worldY;
                        target3.arotation = Math.atan2(target3.c, target3.a) * spine.utils.SpineUtils.radDeg;
                        target3.ascaleX = Math.sqrt(target3.a * target3.a + target3.c * target3.c);
                        target3.ascaleY = Math.sqrt(target3.b * target3.b + target3.d * target3.d);
                        target3.ashearX = 0.0;
                        target3.ashearY = Math.atan2(target3.a * target3.b + target3.c * target3.d, target3.a * target3.d - target3.b * target3.c) * spine.utils.SpineUtils.radDeg;
                    } else {
                        var a8: Float;
                        a8 = parent4.a;
                        var b8: Float;
                        b8 = parent4.b;
                        var c8: Float;
                        c8 = parent4.c;
                        var d9: Float;
                        d9 = parent4.d;
                        var var395: Float;
                        var395 = 1.0 / (a8 * d9 - b8 * c8);
                        var var398: Float;
                        var398 = target3.worldX - parent4.worldX;
                        var var401: Float;
                        var401 = target3.worldY - parent4.worldY;
                        target3.ax = var398 * d9 * var395 - var401 * b8 * var395;
                        target3.ay = var401 * a8 * var395 - var398 * c8 * var395;
                        var var412: Float;
                        var412 = var395 * d9;
                        var var413: Float;
                        var413 = var395 * a8;
                        var var414: Float;
                        var414 = var395 * b8;
                        var var415: Float;
                        var415 = var395 * c8;
                        var var420: Float;
                        var420 = var412 * target3.a - var414 * target3.c;
                        var var425: Float;
                        var425 = var412 * target3.b - var414 * target3.d;
                        var var430: Float;
                        var430 = var413 * target3.c - var415 * target3.a;
                        var var435: Float;
                        var435 = var413 * target3.d - var415 * target3.b;
                        target3.ashearX = 0.0;
                        target3.ascaleX = Math.sqrt(var420 * var420 + var430 * var430);
                        if (target3.ascaleX > 0.0001) {
                            var var445: Float;
                            var445 = var420 * var435 - var425 * var430;
                            target3.ascaleY = (var420 * var435 - var425 * var430) / target3.ascaleX;
                            target3.ashearY = Math.atan2(var420 * var425 + var430 * var435, var445) * spine.utils.SpineUtils.radDeg;
                            target3.arotation = Math.atan2(var430, var420) * spine.utils.SpineUtils.radDeg;
                        } else {
                            target3.ascaleX = 0.0;
                            target3.ascaleY = Math.sqrt(var425 * var425 + var435 * var435);
                            target3.ashearY = 0.0;
                            target3.arotation = 90.0 - Math.atan2(var435, var425) * spine.utils.SpineUtils.radDeg;
                        }
                    }
                }
                var bones3: Array<spine.Bone>;
                bones3 = cast this.bones;
                var var472: Int;
                var472 = 0;
                var length3: Int;
                length3 = bones3.length;
                while (var472 < length3) {
                    var var475: spine.Bone;
                    var475 = bones3[var472];
                    if (!var475.appliedValid) {
                        var475.appliedValid = true;
                        var parent5: spine.Bone;
                        parent5 = var475.parent;
                        if (parent5 == null) {
                            var worldX4: Float;
                            worldX4 = var475.worldX;
                            var475.ax = var475.worldX;
                            var worldY4: Float;
                            worldY4 = var475.worldY;
                            var475.ay = var475.worldY;
                            var a9: Float;
                            a9 = var475.a;
                            var475.arotation = Math.atan2(var475.c, var475.a) * spine.utils.SpineUtils.radDeg;
                            var a10: Float;
                            a10 = var475.a;
                            var var491: Float;
                            var491 = var475.a * var475.a;
                            var c9: Float;
                            c9 = var475.c;
                            var475.ascaleX = Math.sqrt(var491 + var475.c * var475.c);
                            var b9: Float;
                            b9 = var475.b;
                            var var499: Float;
                            var499 = var475.b * var475.b;
                            var d10: Float;
                            d10 = var475.d;
                            var475.ascaleY = Math.sqrt(var499 + var475.d * var475.d);
                            var475.ashearX = 0.0;
                            var b10: Float;
                            b10 = var475.b;
                            var var508: Float;
                            var508 = var475.a * var475.b;
                            var d11: Float;
                            d11 = var475.d;
                            var var512: Float;
                            var512 = var508 + var475.c * var475.d;
                            var d12: Float;
                            d12 = var475.d;
                            var var515: Float;
                            var515 = var475.a * var475.d;
                            var c10: Float;
                            c10 = var475.c;
                            var475.ashearY = Math.atan2(var512, var515 - var475.b * var475.c) * spine.utils.SpineUtils.radDeg;
                        } else {
                            var a11: Float;
                            a11 = parent5.a;
                            var b11: Float;
                            b11 = parent5.b;
                            var c11: Float;
                            c11 = parent5.c;
                            var d13: Float;
                            d13 = parent5.d;
                            var var532: Float;
                            var532 = 1.0 / (a11 * d13 - b11 * c11);
                            var worldX5: Float;
                            worldX5 = parent5.worldX;
                            var var535: Float;
                            var535 = var475.worldX - parent5.worldX;
                            var worldY5: Float;
                            worldY5 = parent5.worldY;
                            var var538: Float;
                            var538 = var475.worldY - parent5.worldY;
                            var475.ax = var535 * d13 * var532 - var538 * b11 * var532;
                            var475.ay = var538 * a11 * var532 - var535 * c11 * var532;
                            var var549: Float;
                            var549 = var532 * d13;
                            var var550: Float;
                            var550 = var532 * a11;
                            var var551: Float;
                            var551 = var532 * b11;
                            var var552: Float;
                            var552 = var532 * c11;
                            var a12: Float;
                            a12 = var475.a;
                            var var554: Float;
                            var554 = var549 * var475.a;
                            var c12: Float;
                            c12 = var475.c;
                            var var557: Float;
                            var557 = var554 - var551 * var475.c;
                            var b12: Float;
                            b12 = var475.b;
                            var var559: Float;
                            var559 = var549 * var475.b;
                            var d14: Float;
                            d14 = var475.d;
                            var var562: Float;
                            var562 = var559 - var551 * var475.d;
                            var c13: Float;
                            c13 = var475.c;
                            var var564: Float;
                            var564 = var550 * var475.c;
                            var a13: Float;
                            a13 = var475.a;
                            var var567: Float;
                            var567 = var564 - var552 * var475.a;
                            var d15: Float;
                            d15 = var475.d;
                            var var569: Float;
                            var569 = var550 * var475.d;
                            var b13: Float;
                            b13 = var475.b;
                            var var572: Float;
                            var572 = var569 - var552 * var475.b;
                            var475.ashearX = 0.0;
                            var475.ascaleX = Math.sqrt(var557 * var557 + var567 * var567);
                            if (var475.ascaleX > 0.0001) {
                                var var582: Float;
                                var582 = var557 * var572 - var562 * var567;
                                var ascaleX4: Float;
                                ascaleX4 = var475.ascaleX;
                                var475.ascaleY = var582 / var475.ascaleX;
                                var475.ashearY = Math.atan2(var557 * var562 + var567 * var572, var582) * spine.utils.SpineUtils.radDeg;
                                var475.arotation = Math.atan2(var567, var557) * spine.utils.SpineUtils.radDeg;
                            } else {
                                var475.ascaleX = 0.0;
                                var475.ascaleY = Math.sqrt(var562 * var562 + var572 * var572);
                                var475.ashearY = 0.0;
                                var475.arotation = 90.0 - Math.atan2(var572, var562) * spine.utils.SpineUtils.radDeg;
                            }
                        }
                    }
                    var var608: Float;
                    var608 = var475.arotation;
                    if (rotateMix3 != 0.0) {
                        var arotation2: Float;
                        arotation2 = target3.arotation;
                        var var611: Float;
                        var611 = target3.arotation - var608;
                        var data8: spine.TransformConstraintData;
                        data8 = this.data;
                        var var614: Float;
                        var614 = var611 + this.data.offsetRotation;
                        var608 += (var614 - (16384 - Std.int(16384.499999999996 - var614 / 360.0)) * 360) * rotateMix3;
                    }
                    var var628: Float;
                    var628 = var475.ax;
                    var var629: Float;
                    var629 = var475.ay;
                    if (translateMix3 != 0.0) {
                        var ax2: Float;
                        ax2 = target3.ax;
                        var var632: Float;
                        var632 = target3.ax - var628;
                        var data9: spine.TransformConstraintData;
                        data9 = this.data;
                        var628 += (var632 + this.data.offsetX) * translateMix3;
                        var ay2: Float;
                        ay2 = target3.ay;
                        var var639: Float;
                        var639 = target3.ay - var629;
                        var data10: spine.TransformConstraintData;
                        data10 = this.data;
                        var629 += (var639 + this.data.offsetY) * translateMix3;
                    }
                    var var645: Float;
                    var645 = var475.ascaleX;
                    var var646: Float;
                    var646 = var475.ascaleY;
                    if (scaleMix3 > 0.0) {
                        if (var645 != 0.0) {
                            var ascaleX5: Float;
                            ascaleX5 = target3.ascaleX;
                            var var650: Float;
                            var650 = target3.ascaleX - var645;
                            var data11: spine.TransformConstraintData;
                            data11 = this.data;
                            var645 = (var645 + (var650 + this.data.offsetScaleX) * scaleMix3) / var645;
                        }
                        if (var646 != 0.0) {
                            var ascaleY3: Float;
                            ascaleY3 = target3.ascaleY;
                            var var659: Float;
                            var659 = target3.ascaleY - var646;
                            var data12: spine.TransformConstraintData;
                            data12 = this.data;
                            var646 = (var646 + (var659 + this.data.offsetScaleY) * scaleMix3) / var646;
                        }
                    }
                    var ashearY2: Float;
                    ashearY2 = var475.ashearY;
                    if (shearMix3 > 0.0) {
                        var ashearY3: Float;
                        ashearY3 = target3.ashearY;
                        var var669: Float;
                        var669 = target3.ashearY - ashearY2;
                        var data13: spine.TransformConstraintData;
                        data13 = this.data;
                        var var672: Float;
                        var672 = var669 + this.data.offsetShearY;
                        var var682: Float;
                        var682 = (16384 - Std.int(16384.499999999996 - var672 / 360.0)) * 360;
                        var shearY2: Float;
                        shearY2 = var475.shearY;
                        var475.shearY += (var672 - var682) * shearMix3;
                    }
                    var ashearX3: Float;
                    ashearX3 = var475.ashearX;
                    var475.updateWorldTransformWithData(var628, var629, var608, var645, var646, var475.ashearX, ashearY2);
                    var472++;
                }
            }
        } else {
            if (this.data.relative) {
                var rotateMix4: Float;
                rotateMix4 = this.rotateMix;
                var translateMix4: Float;
                translateMix4 = this.translateMix;
                var scaleMix4: Float;
                scaleMix4 = this.scaleMix;
                var shearMix4: Float;
                shearMix4 = this.shearMix;
                var target4: spine.Bone;
                target4 = this.target;
                var a14: Float;
                a14 = target4.a;
                var b14: Float;
                b14 = target4.b;
                var c14: Float;
                c14 = target4.c;
                var d16: Float;
                d16 = target4.d;
                var var705: Float;
                if (a14 * d16 - b14 * c14 > 0.0) {
                    var705 = spine.utils.SpineUtils.degRad;
                } else {
                    var705 = -spine.utils.SpineUtils.degRad;
                }
                var var710: Float;
                var710 = this.data.offsetRotation * var705;
                var var713: Float;
                var713 = this.data.offsetShearY * var705;
                var bones4: Array<spine.Bone>;
                bones4 = cast this.bones;
                var var715: Int;
                var715 = 0;
                var length4: Int;
                length4 = bones4.length;
                while (var715 < length4) {
                    var var718: spine.Bone;
                    var718 = bones4[var715];
                    var var721: Bool;
                    var721 = false;
                    if (rotateMix4 != 0.0) {
                        var a15: Float;
                        a15 = var718.a;
                        var b15: Float;
                        b15 = var718.b;
                        var c15: Float;
                        c15 = var718.c;
                        var d17: Float;
                        d17 = var718.d;
                        var var727: Float;
                        var727 = Math.atan2(c14, a14);
                        var var728: Float;
                        var728 = var727 + var710;
                        if (var727 + var710 > 3.1415927) {
                            var728 -= 6.2831854;
                        } else {
                            if (var728 < -3.1415927) {
                                var728 += 6.2831854;
                            }
                        }
                        var var737: Float;
                        var737 = Math.cos(var728 * rotateMix4);
                        var var738: Float;
                        var738 = Math.sin(var728 * rotateMix4);
                        var718.a = var737 * a15 - var738 * c15;
                        var718.b = var737 * b15 - var738 * d17;
                        var718.c = var738 * a15 + var737 * c15;
                        var718.d = var738 * b15 + var737 * d17;
                        var721 = true;
                    }
                    if (translateMix4 != 0.0) {
                        var temp2: spine.support.math.Vector2;
                        temp2 = this.temp;
                        var data14: spine.TransformConstraintData;
                        data14 = this.data;
                        temp2.x = this.data.offsetX;
                        var data15: spine.TransformConstraintData;
                        data15 = this.data;
                        temp2.y = this.data.offsetY;
                        var x2: Float;
                        x2 = temp2.x;
                        var y2: Float;
                        y2 = temp2.y;
                        var a16: Float;
                        a16 = target4.a;
                        var var759: Float;
                        var759 = x2 * target4.a;
                        var b16: Float;
                        b16 = target4.b;
                        var var762: Float;
                        var762 = var759 + y2 * target4.b;
                        var worldX6: Float;
                        worldX6 = target4.worldX;
                        temp2.x = var762 + target4.worldX;
                        var c16: Float;
                        c16 = target4.c;
                        var var766: Float;
                        var766 = x2 * target4.c;
                        var d18: Float;
                        d18 = target4.d;
                        var var769: Float;
                        var769 = var766 + y2 * target4.d;
                        var worldY6: Float;
                        worldY6 = target4.worldY;
                        temp2.y = var769 + target4.worldY;
                        var worldX7: Float;
                        worldX7 = var718.worldX;
                        var x3: Float;
                        x3 = temp2.x;
                        var718.worldX = worldX7 + temp2.x * translateMix4;
                        var worldY7: Float;
                        worldY7 = var718.worldY;
                        var y3: Float;
                        y3 = temp2.y;
                        var718.worldY = worldY7 + temp2.y * translateMix4;
                        var721 = true;
                    }
                    if (scaleMix4 > 0.0) {
                        var var787: Float;
                        var787 = Math.sqrt(a14 * a14 + c14 * c14) - 1.0;
                        var data16: spine.TransformConstraintData;
                        data16 = this.data;
                        var var793: Float;
                        var793 = (var787 + this.data.offsetScaleX) * scaleMix4 + 1.0;
                        var a17: Float;
                        a17 = var718.a;
                        var718.a *= var793;
                        var c17: Float;
                        c17 = var718.c;
                        var718.c *= var793;
                        var var803: Float;
                        var803 = Math.sqrt(b14 * b14 + d16 * d16) - 1.0;
                        var data17: spine.TransformConstraintData;
                        data17 = this.data;
                        var var810: Float;
                        var810 = (var803 + this.data.offsetScaleY) * scaleMix4 + 1.0;
                        var b17: Float;
                        b17 = var718.b;
                        var718.b *= var810;
                        var d19: Float;
                        d19 = var718.d;
                        var718.d *= var810;
                        var721 = true;
                    }
                    if (shearMix4 > 0.0) {
                        var var817: Float;
                        var817 = Math.atan2(d16, b14);
                        var var818: Float;
                        var818 = Math.atan2(c14, a14);
                        var var819: Float;
                        var819 = var817 - var818;
                        if (var817 - var818 > 3.1415927) {
                            var819 -= 6.2831854;
                        } else {
                            if (var819 < -3.1415927) {
                                var819 += 6.2831854;
                            }
                        }
                        var b18: Float;
                        b18 = var718.b;
                        var d20: Float;
                        d20 = var718.d;
                        var var834: Float;
                        var834 = Math.atan2(d20, b18) + (var819 - 1.57079635 + var713) * shearMix4;
                        var var838: Float;
                        var838 = Math.sqrt(b18 * b18 + d20 * d20);
                        var718.b = Math.cos(var834) * var838;
                        var718.d = Math.sin(var834) * var838;
                        var721 = true;
                    }
                    if (var721) {
                        var718.appliedValid = false;
                    }
                    var715++;
                }
            } else {
                var rotateMix5: Float;
                rotateMix5 = this.rotateMix;
                var translateMix5: Float;
                translateMix5 = this.translateMix;
                var scaleMix5: Float;
                scaleMix5 = this.scaleMix;
                var shearMix5: Float;
                shearMix5 = this.shearMix;
                var target5: spine.Bone;
                target5 = this.target;
                var a18: Float;
                a18 = target5.a;
                var b19: Float;
                b19 = target5.b;
                var c18: Float;
                c18 = target5.c;
                var d21: Float;
                d21 = target5.d;
                var var859: Float;
                if (a18 * d21 - b19 * c18 > 0.0) {
                    var859 = spine.utils.SpineUtils.degRad;
                } else {
                    var859 = -spine.utils.SpineUtils.degRad;
                }
                var var864: Float;
                var864 = this.data.offsetRotation * var859;
                var var867: Float;
                var867 = this.data.offsetShearY * var859;
                var bones5: Array<spine.Bone>;
                bones5 = cast this.bones;
                var var869: Int;
                var869 = 0;
                var length5: Int;
                length5 = bones5.length;
                while (var869 < length5) {
                    var var872: spine.Bone;
                    var872 = bones5[var869];
                    var var875: Bool;
                    var875 = false;
                    if (rotateMix5 != 0.0) {
                        var a19: Float;
                        a19 = var872.a;
                        var b20: Float;
                        b20 = var872.b;
                        var c19: Float;
                        c19 = var872.c;
                        var d22: Float;
                        d22 = var872.d;
                        var var881: Float;
                        var881 = Math.atan2(c18, a18);
                        var var882: Float;
                        var882 = Math.atan2(c19, a19);
                        var var884: Float;
                        var884 = var881 - var882 + var864;
                        if (var881 - var882 + var864 > 3.1415927) {
                            var884 -= 6.2831854;
                        } else {
                            if (var884 < -3.1415927) {
                                var884 += 6.2831854;
                            }
                        }
                        var var893: Float;
                        var893 = Math.cos(var884 * rotateMix5);
                        var var894: Float;
                        var894 = Math.sin(var884 * rotateMix5);
                        var872.a = var893 * a19 - var894 * c19;
                        var872.b = var893 * b20 - var894 * d22;
                        var872.c = var894 * a19 + var893 * c19;
                        var872.d = var894 * b20 + var893 * d22;
                        var875 = true;
                    }
                    if (translateMix5 != 0.0) {
                        var temp3: spine.support.math.Vector2;
                        temp3 = this.temp;
                        var data18: spine.TransformConstraintData;
                        data18 = this.data;
                        temp3.x = this.data.offsetX;
                        var data19: spine.TransformConstraintData;
                        data19 = this.data;
                        temp3.y = this.data.offsetY;
                        var x4: Float;
                        x4 = temp3.x;
                        var y4: Float;
                        y4 = temp3.y;
                        var a20: Float;
                        a20 = target5.a;
                        var var917: Float;
                        var917 = x4 * target5.a;
                        var b21: Float;
                        b21 = target5.b;
                        var var920: Float;
                        var920 = var917 + y4 * target5.b;
                        var worldX8: Float;
                        worldX8 = target5.worldX;
                        temp3.x = var920 + target5.worldX;
                        var c20: Float;
                        c20 = target5.c;
                        var var924: Float;
                        var924 = x4 * target5.c;
                        var d23: Float;
                        d23 = target5.d;
                        var var927: Float;
                        var927 = var924 + y4 * target5.d;
                        var worldY8: Float;
                        worldY8 = target5.worldY;
                        temp3.y = var927 + target5.worldY;
                        var worldX9: Float;
                        worldX9 = var872.worldX;
                        var worldX10: Float;
                        worldX10 = var872.worldX;
                        var var934: Float;
                        var934 = (temp3.x - var872.worldX) * translateMix5;
                        var872.worldX = worldX9 + var934;
                        var worldY9: Float;
                        worldY9 = var872.worldY;
                        var worldY10: Float;
                        worldY10 = var872.worldY;
                        var var940: Float;
                        var940 = (temp3.y - var872.worldY) * translateMix5;
                        var872.worldY = worldY9 + var940;
                        var875 = true;
                    }
                    if (scaleMix5 > 0.0) {
                        var a21: Float;
                        a21 = var872.a;
                        var var946: Float;
                        var946 = var872.a * var872.a;
                        var c21: Float;
                        c21 = var872.c;
                        var var951: Float;
                        var951 = Math.sqrt(var946 + var872.c * var872.c);
                        if (var951 != 0.0) {
                            var var957: Float;
                            var957 = Math.sqrt(a18 * a18 + c18 * c18) - var951;
                            var data20: spine.TransformConstraintData;
                            data20 = this.data;
                            var951 = (var951 + (var957 + this.data.offsetScaleX) * scaleMix5) / var951;
                        }
                        var a22: Float;
                        a22 = var872.a;
                        var872.a *= var951;
                        var c22: Float;
                        c22 = var872.c;
                        var872.c *= var951;
                        var b22: Float;
                        b22 = var872.b;
                        var var970: Float;
                        var970 = var872.b * var872.b;
                        var d24: Float;
                        d24 = var872.d;
                        var var975: Float;
                        var975 = Math.sqrt(var970 + var872.d * var872.d);
                        var var976: Float;
                        var976 = var975;
                        if (var975 != 0.0) {
                            var var981: Float;
                            var981 = Math.sqrt(b19 * b19 + d21 * d21);
                            var data21: spine.TransformConstraintData;
                            data21 = this.data;
                            var976 = (var975 + (var981 - var975 + this.data.offsetScaleY) * scaleMix5) / var976;
                        }
                        var b23: Float;
                        b23 = var872.b;
                        var872.b *= var976;
                        var d25: Float;
                        d25 = var872.d;
                        var872.d *= var976;
                        var875 = true;
                    }
                    if (shearMix5 > 0.0) {
                        var b24: Float;
                        b24 = var872.b;
                        var d26: Float;
                        d26 = var872.d;
                        var var997: Float;
                        var997 = Math.atan2(d26, b24);
                        var var1000: Float;
                        var1000 = Math.atan2(d21, b19) - Math.atan2(c18, a18);
                        var a23: Float;
                        a23 = var872.a;
                        var var1003: Float;
                        var1003 = Math.atan2(var872.c, var872.a);
                        var var1005: Float;
                        var1005 = var1000 - (var997 - var1003);
                        if (var1000 - (var997 - var1003) > 3.1415927) {
                            var1005 -= 6.2831854;
                        } else {
                            if (var1005 < -3.1415927) {
                                var1005 += 6.2831854;
                            }
                        }
                        var var1015: Float;
                        var1015 = var997 + (var1005 + var867) * shearMix5;
                        var var1019: Float;
                        var1019 = Math.sqrt(b24 * b24 + d26 * d26);
                        var872.b = Math.cos(var1015) * var1019;
                        var872.d = Math.sin(var1015) * var1019;
                        var875 = true;
                    }
                    if (var875) {
                        var872.appliedValid = false;
                    }
                    var869++;
                }
            }
        }
    }
}
