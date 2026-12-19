// This file has been completely decompiled.
package spine;

class PathConstraint implements spine.Constraint {
    public static var epsilon: Float = 1e-05;

    public var data: spine.PathConstraintData;
    public var bones: Array<spine.Bone>;
    public var target: spine.Slot;
    public var position: Float;
    public var spacing: Float;
    public var rotateMix: Float;
    public var translateMix: Float;
    public var spaces: Array<Float>;
    public var positions: Array<Float>;
    public var world: Array<Float>;
    public var curves: Array<Float>;
    public var lengths: Array<Float>;
    public var segments: Array<Float>;

    public function new(data: spine.PathConstraintData, skeleton: spine.Skeleton) {
        var var5: Array<Float> = ([] : Array<Float>);
        var var28: Int = var5.length;
        if (var28 > 10) {
            (cast var5.splice(10, 10 - var28) : Array<Float>);
        } else {
            if (var28 < 10) {
                while (var28 < 10) {
                    var5.push(0.0);
                    var28++;
                }
            }
        }
        this.segments = var5;
        this.lengths = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.curves = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.world = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.positions = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.spaces = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.translateMix = 0.0;
        this.rotateMix = 0.0;
        this.spacing = 0.0;
        this.position = 0.0;
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        this.data = data;
        var bonesLength: Int = data.bones.length;
        this.bones = ([] : Array<spine.Bone>);
        for (boneData in data.bones) {
            this.bones.push(skeleton.findBone(boneData.name));
        }
        var targetName: String = data.target.name;
        this.target = skeleton.findSlot(targetName);
        this.position = data.position;
        this.spacing = data.spacing;
        this.rotateMix = data.rotateMix;
        this.translateMix = data.translateMix;
    }

    @SuppressWarnings("null") public function update(): Void {
        var attachment: spine.attachments.Attachment = this.target.attachment;
        if (!Std.is(attachment, spine.attachments.PathAttachment)) {
            return;
        }
        var rotateMix: Float = this.rotateMix;
        var translateMix: Float = this.translateMix;
        var translate: Bool = translateMix > 0.0;
        var rotate: Bool = rotateMix > 0.0;
        if (!translate && !rotate) {
            return;
        }
        var data: spine.PathConstraintData = this.data;
        var spacingMode: Int = data.spacingMode;
        var lengthSpacing: Bool = spacingMode == 0;
        var rotateMode: Int = data.rotateMode;
        var tangents: Bool = rotateMode == 0;
        var scale: Bool = rotateMode == 2;
        var length: Float;
        var boneCount: Int = this.bones.length;
        var spacesCount: Int = (tangents ? boneCount : boneCount + 1);
        var bones: Array<spine.Bone> = cast this.bones;
        var spaces2: Array<Float> = this.spaces;
        var var110: Int = spaces2.length;
        if (spacesCount < var110) {
            (cast spaces2.splice(spacesCount, spacesCount - var110) : Array<Float>);
        } else {
            if (var110 < spacesCount) {
                while (var110 < spacesCount) {
                    spaces2.push(0.0);
                    var110++;
                }
            }
        }
        var spaces: Array<Float> = spaces2;
        var lengths: Array<Float> = null;
        var spacing: Float = this.spacing;
        var i: Int;
        var bone: spine.Bone;
        var x: Float;
        var y: Float;
        if (!scale && !lengthSpacing) {
            i = 1;
            while (i < spacesCount) {
                spaces[i] = spacing;
                i++;
            }
        } else {
            if (scale) {
                var lengths2: Array<Float>;
                lengths2 = this.lengths;
                var var111: Int;
                var111 = lengths2.length;
                if (boneCount < var111) {
                    (cast lengths2.splice(boneCount, boneCount - var111) : Array<Float>);
                } else {
                    if (var111 < boneCount) {
                        while (var111 < boneCount) {
                            lengths2.push(0.0);
                            var111++;
                        }
                    }
                }
                lengths = lengths2;
            }
            i = 0;
            var n: Int = spacesCount - 1;
            while (i < n) {
                bone = bones[i];
                var boneData: spine.BoneData;
                boneData = bone.data;
                var setupLength: Float;
                setupLength = bone.data.length;
                if (setupLength < spine.PathConstraint.epsilon) {
                    if (scale) {
                        lengths[i] = 0.0;
                    }
                    i++;
                    spaces[i] = 0.0;
                } else {
                    var boneA: Float;
                    boneA = bone.a;
                    x = setupLength * bone.a;
                    var boneC: Float;
                    boneC = bone.c;
                    y = setupLength * bone.c;
                    length = Math.sqrt(x * x + y * y);
                    if (scale) {
                        lengths[i] = length;
                    }
                    i++;
                    spaces[i] = (lengthSpacing ? setupLength + spacing : spacing) * length / setupLength;
                }
            }
        }
        var var44: spine.attachments.PathAttachment = (cast attachment : spine.attachments.PathAttachment);
        var var21: Bool = data.positionMode == 1;
        var var45: Bool = spacingMode == 2;
        var target2: spine.Slot = this.target;
        var var146: Float = this.position;
        var spaces3: Array<Float> = this.spaces;
        var positions: Array<Float>;
        var positions2: Array<Float> = this.positions;
        var var152: Int = spacesCount * 3 + 2;
        var var153: Int = positions2.length;
        if (var152 < var153) {
            (cast positions2.splice(var152, var152 - var153) : Array<Float>);
        } else {
            if (var153 < var152) {
                while (var153 < var152) {
                    positions2.push(0.0);
                    var153++;
                }
            }
        }
        var closed2: Bool = var44.closed;
        var worldVerticesLength2: Int = var44.worldVerticesLength;
        var var160: Int = Std.int(worldVerticesLength2 / 6);
        var var161: Int = -1;
        if (!var44.constantSpeed) {
            var lengths3: Array<Float> = var44.lengths;
            var var52: Int = var160 - (closed2 ? 1 : 2);
            var var162: Int = var52;
            var var164: Float = lengths3[var52];
            if (var21) {
                var146 *= var164;
            }
            if (var45) {
                var var169: Int;
                var169 = 0;
                while (var169 < spacesCount) {
                    var var173: Float;
                    var173 = spaces3[var169];
                    spaces3[var169] = spaces3[var169] * var164;
                    var169++;
                }
            }
            var world2: Array<Float> = this.world;
            var var175: Int = world2.length;
            if (var175 > 8) {
                (cast world2.splice(8, 8 - var175) : Array<Float>);
            } else {
                if (var175 < 8) {
                    while (var175 < 8) {
                        world2.push(0.0);
                        var175++;
                    }
                }
            }
            var var186: Int = 0;
            var var187: Int = 0;
            var var57: Int = 0;
            while (var186 < spacesCount) {
                var var188: Float;
                var188 = spaces3[var186];
                var var192: Float;
                var192 = var146 + var188;
                var146 = var192;
                if (closed2) {
                    var var193: Float;
                    var193 = var192 % var164;
                    var192 = var193;
                    if (var193 < 0.0) {
                        var192 = var193 + var164;
                    }
                    var57 = 0;
                } else {
                    if (var192 < 0.0) {
                        if (var161 != -2) {
                            var161 = -2;
                            var var202: Int;
                            var202 = (4 >> 1) * 2;
                            var bone2: spine.Bone;
                            bone2 = target2.bone;
                            var boneSkeleton: spine.Skeleton;
                            boneSkeleton = target2.bone.skeleton;
                            var attachmentVertices2: Array<Float>;
                            attachmentVertices2 = target2.attachmentVertices;
                            var var63: Array<Float>;
                            var63 = var44.vertices;
                            var bones3: Array<Int>;
                            bones3 = var44.bones;
                            if (bones3 == null) {
                                if (attachmentVertices2.length > 0) {
                                    var63 = attachmentVertices2;
                                }
                                var bone3: spine.Bone;
                                bone3 = target2.bone;
                                var worldX2: Float;
                                worldX2 = bone3.worldX;
                                var worldY2: Float;
                                worldY2 = bone3.worldY;
                                var a2: Float;
                                a2 = bone3.a;
                                var b2: Float;
                                b2 = bone3.b;
                                var c2: Float;
                                c2 = bone3.c;
                                var d2: Float;
                                d2 = bone3.d;
                                var var209: Int;
                                var209 = 2;
                                var var210: Int;
                                var210 = 0;
                                while (var210 < var202) {
                                    var var72: Float;
                                    var72 = var63[var209];
                                    var var73: Float;
                                    var73 = var63[var209 + 1];
                                    world2[var210] = var72 * a2 + var73 * b2 + worldX2;
                                    world2[var210 + 1] = var72 * c2 + var73 * d2 + worldY2;
                                    var209 += 2;
                                    var210 += 2;
                                }
                            } else {
                                var var239: Int;
                                var239 = 0;
                                var var240: Int;
                                var240 = 0;
                                var var241: Int;
                                var241 = 0;
                                while (var241 < 2) {
                                    var var243: Int;
                                    var243 = bones3[var239];
                                    var239 += var243 + 1;
                                    var240 += var243;
                                    var241 += 2;
                                }
                                var bones2: Array<spine.Bone>;
                                bones2 = cast boneSkeleton.getBones();
                                if (attachmentVertices2.length == 0) {
                                    var var253: Int;
                                    var253 = 0;
                                    var var255: Int;
                                    var255 = var240 * 3;
                                    while (var253 < var202) {
                                        var var256: Float;
                                        var256 = 0.0;
                                        var var257: Float;
                                        var257 = 0.0;
                                        var var258: Int;
                                        var258 = var239;
                                        var239++;
                                        var var265: Int;
                                        var265 = bones3[var258] + var239;
                                        while (var239 < var265) {
                                            var var271: spine.Bone;
                                            var271 = bones2[bones3[var239]];
                                            var var275: Float;
                                            var275 = var63[var255];
                                            var var282: Float;
                                            var282 = var63[var255 + 1];
                                            var var289: Float;
                                            var289 = var63[var255 + 2];
                                            var a3: Float;
                                            a3 = var271.a;
                                            var var294: Float;
                                            var294 = var275 * var271.a;
                                            var b3: Float;
                                            b3 = var271.b;
                                            var var297: Float;
                                            var297 = var294 + var282 * var271.b;
                                            var worldX3: Float;
                                            worldX3 = var271.worldX;
                                            var256 += (var297 + var271.worldX) * var289;
                                            var c3: Float;
                                            c3 = var271.c;
                                            var var303: Float;
                                            var303 = var275 * var271.c;
                                            var d3: Float;
                                            d3 = var271.d;
                                            var var306: Float;
                                            var306 = var303 + var282 * var271.d;
                                            var worldY3: Float;
                                            worldY3 = var271.worldY;
                                            var257 += (var306 + var271.worldY) * var289;
                                            var239++;
                                            var255 += 3;
                                        }
                                        world2[var253] = var256;
                                        world2[var253 + 1] = var257;
                                        var253 += 2;
                                    }
                                } else {
                                    var var325: Int;
                                    var325 = 0;
                                    var var327: Int;
                                    var327 = var240 * 3;
                                    var var329: Int;
                                    var329 = var240 << 1;
                                    while (var325 < var202) {
                                        var var330: Float;
                                        var330 = 0.0;
                                        var var331: Float;
                                        var331 = 0.0;
                                        var var332: Int;
                                        var332 = var239;
                                        var239++;
                                        var var339: Int;
                                        var339 = bones3[var332] + var239;
                                        while (var239 < var339) {
                                            var var345: spine.Bone;
                                            var345 = bones2[bones3[var239]];
                                            var var358: Float;
                                            var358 = var63[var327] + attachmentVertices2[var329];
                                            var var373: Float;
                                            var373 = var63[var327 + 1] + attachmentVertices2[var329 + 1];
                                            var var377: Float;
                                            var377 = var63[var327 + 2];
                                            var a4: Float;
                                            a4 = var345.a;
                                            var var382: Float;
                                            var382 = var358 * var345.a;
                                            var b4: Float;
                                            b4 = var345.b;
                                            var var385: Float;
                                            var385 = var382 + var373 * var345.b;
                                            var worldX4: Float;
                                            worldX4 = var345.worldX;
                                            var330 += (var385 + var345.worldX) * var377;
                                            var c4: Float;
                                            c4 = var345.c;
                                            var var391: Float;
                                            var391 = var358 * var345.c;
                                            var d4: Float;
                                            d4 = var345.d;
                                            var var394: Float;
                                            var394 = var391 + var373 * var345.d;
                                            var worldY4: Float;
                                            worldY4 = var345.worldY;
                                            var331 += (var394 + var345.worldY) * var377;
                                            var239++;
                                            var327 += 3;
                                            var329 += 2;
                                        }
                                        world2[var325] = var330;
                                        world2[var325 + 1] = var331;
                                        var325 += 2;
                                    }
                                }
                            }
                        }
                        var var417: Float;
                        var417 = world2[0];
                        var var423: Float;
                        var423 = world2[1];
                        var var441: Float;
                        var441 = Math.atan2(world2[3] - var423, world2[2] - var417);
                        var var442: Float;
                        var442 = Math.cos(var441);
                        positions2[var187] = var417 + var192 * var442;
                        var var451: Float;
                        var451 = Math.sin(var441);
                        positions2[var187 + 1] = var423 + var192 * var451;
                        positions2[var187 + 2] = var441;
                        var186++;
                        var187 += 3;
                        continue;
                    }
                    if (var164 < var192) {
                        if (var161 != -3) {
                            var161 = -3;
                            var var469: Int;
                            var469 = worldVerticesLength2 - 6;
                            var var475: Int;
                            var475 = (4 >> 1) * 2;
                            var bone4: spine.Bone;
                            bone4 = target2.bone;
                            var boneSkeleton2: spine.Skeleton;
                            boneSkeleton2 = target2.bone.skeleton;
                            var attachmentVertices3: Array<Float>;
                            attachmentVertices3 = target2.attachmentVertices;
                            var var479: Array<Float>;
                            var479 = var44.vertices;
                            var bones4: Array<Int>;
                            bones4 = var44.bones;
                            if (bones4 == null) {
                                if (attachmentVertices3.length > 0) {
                                    var479 = attachmentVertices3;
                                }
                                var bone5: spine.Bone;
                                bone5 = target2.bone;
                                var worldX5: Float;
                                worldX5 = bone5.worldX;
                                var worldY5: Float;
                                worldY5 = bone5.worldY;
                                var a5: Float;
                                a5 = bone5.a;
                                var b5: Float;
                                b5 = bone5.b;
                                var c5: Float;
                                c5 = bone5.c;
                                var d5: Float;
                                d5 = bone5.d;
                                var var490: Int;
                                var490 = var469;
                                var var491: Int;
                                var491 = 0;
                                while (var491 < var475) {
                                    var var493: Float;
                                    var493 = var479[var490];
                                    var var500: Float;
                                    var500 = var479[var490 + 1];
                                    world2[var491] = var493 * a5 + var500 * b5 + worldX5;
                                    world2[var491 + 1] = var493 * c5 + var500 * d5 + worldY5;
                                    var490 += 2;
                                    var491 += 2;
                                }
                            } else {
                                var var526: Int;
                                var526 = 0;
                                var var527: Int;
                                var527 = 0;
                                var var528: Int;
                                var528 = 0;
                                while (var528 < var469) {
                                    var var530: Int;
                                    var530 = bones4[var526];
                                    var526 += var530 + 1;
                                    var527 += var530;
                                    var528 += 2;
                                }
                                var bones5: Array<spine.Bone>;
                                bones5 = cast boneSkeleton2.getBones();
                                if (attachmentVertices3.length == 0) {
                                    var var543: Int;
                                    var543 = 0;
                                    var var545: Int;
                                    var545 = var527 * 3;
                                    while (var543 < var475) {
                                        var var546: Float;
                                        var546 = 0.0;
                                        var var547: Float;
                                        var547 = 0.0;
                                        var var548: Int;
                                        var548 = var526;
                                        var526++;
                                        var var555: Int;
                                        var555 = bones4[var548] + var526;
                                        while (var526 < var555) {
                                            var var562: spine.Bone;
                                            var562 = bones5[bones4[var526]];
                                            var var566: Float;
                                            var566 = var479[var545];
                                            var var573: Float;
                                            var573 = var479[var545 + 1];
                                            var var580: Float;
                                            var580 = var479[var545 + 2];
                                            var a6: Float;
                                            a6 = var562.a;
                                            var var585: Float;
                                            var585 = var566 * var562.a;
                                            var b6: Float;
                                            b6 = var562.b;
                                            var var588: Float;
                                            var588 = var585 + var573 * var562.b;
                                            var worldX6: Float;
                                            worldX6 = var562.worldX;
                                            var546 += (var588 + var562.worldX) * var580;
                                            var c6: Float;
                                            c6 = var562.c;
                                            var var594: Float;
                                            var594 = var566 * var562.c;
                                            var d6: Float;
                                            d6 = var562.d;
                                            var var597: Float;
                                            var597 = var594 + var573 * var562.d;
                                            var worldY6: Float;
                                            worldY6 = var562.worldY;
                                            var547 += (var597 + var562.worldY) * var580;
                                            var526++;
                                            var545 += 3;
                                        }
                                        world2[var543] = var546;
                                        world2[var543 + 1] = var547;
                                        var543 += 2;
                                    }
                                } else {
                                    var var617: Int;
                                    var617 = 0;
                                    var var619: Int;
                                    var619 = var527 * 3;
                                    var var621: Int;
                                    var621 = var527 << 1;
                                    while (var617 < var475) {
                                        var var622: Float;
                                        var622 = 0.0;
                                        var var623: Float;
                                        var623 = 0.0;
                                        var var624: Int;
                                        var624 = var526;
                                        var526++;
                                        var var631: Int;
                                        var631 = bones4[var624] + var526;
                                        while (var526 < var631) {
                                            var var637: spine.Bone;
                                            var637 = bones5[bones4[var526]];
                                            var var650: Float;
                                            var650 = var479[var619] + attachmentVertices3[var621];
                                            var var665: Float;
                                            var665 = var479[var619 + 1] + attachmentVertices3[var621 + 1];
                                            var var669: Float;
                                            var669 = var479[var619 + 2];
                                            var a7: Float;
                                            a7 = var637.a;
                                            var var674: Float;
                                            var674 = var650 * var637.a;
                                            var b7: Float;
                                            b7 = var637.b;
                                            var var677: Float;
                                            var677 = var674 + var665 * var637.b;
                                            var worldX7: Float;
                                            worldX7 = var637.worldX;
                                            var622 += (var677 + var637.worldX) * var669;
                                            var c7: Float;
                                            c7 = var637.c;
                                            var var683: Float;
                                            var683 = var650 * var637.c;
                                            var d7: Float;
                                            d7 = var637.d;
                                            var var686: Float;
                                            var686 = var683 + var665 * var637.d;
                                            var worldY7: Float;
                                            worldY7 = var637.worldY;
                                            var623 += (var686 + var637.worldY) * var669;
                                            var526++;
                                            var619 += 3;
                                            var621 += 2;
                                        }
                                        world2[var617] = var622;
                                        world2[var617 + 1] = var623;
                                        var617 += 2;
                                    }
                                }
                            }
                        }
                        var var707: Float;
                        var707 = var192 - var164;
                        var var710: Float;
                        var710 = world2[2];
                        var var716: Float;
                        var716 = world2[3];
                        var var734: Float;
                        var734 = Math.atan2(var716 - world2[1], var710 - world2[0]);
                        var var735: Float;
                        var735 = Math.cos(var734);
                        positions2[var187] = var710 + var707 * var735;
                        var var744: Float;
                        var744 = Math.sin(var734);
                        positions2[var187 + 1] = var716 + var707 * var744;
                        positions2[var187 + 2] = var734;
                        var186++;
                        var187 += 3;
                        continue;
                    }
                }
                while (true) {
                    var var761: Float;
                    var761 = lengths3[var57];
                    if (var761 < var192) {
                        var57++;
                    } else {
                        if (var57 == 0) {
                            var192 /= var761;
                        } else {
                            var var770: Float;
                            var770 = lengths3[var57 - 1];
                            var192 = (var192 - var770) / (var761 - var770);
                        }
                        break;
                    }
                }
                if (var57 != var161) {
                    var161 = var57;
                    if (closed2 && var57 == var162) {
                        var var778: Int;
                        var778 = worldVerticesLength2 - 4;
                        var var784: Int;
                        var784 = (4 >> 1) * 2;
                        var bone6: spine.Bone;
                        bone6 = target2.bone;
                        var boneSkeleton3: spine.Skeleton;
                        boneSkeleton3 = target2.bone.skeleton;
                        var attachmentVertices4: Array<Float>;
                        attachmentVertices4 = target2.attachmentVertices;
                        var var788: Array<Float>;
                        var788 = var44.vertices;
                        var bones6: Array<Int>;
                        bones6 = var44.bones;
                        if (bones6 == null) {
                            if (attachmentVertices4.length > 0) {
                                var788 = attachmentVertices4;
                            }
                            var bone7: spine.Bone;
                            bone7 = target2.bone;
                            var worldX8: Float;
                            worldX8 = bone7.worldX;
                            var worldY8: Float;
                            worldY8 = bone7.worldY;
                            var a8: Float;
                            a8 = bone7.a;
                            var b8: Float;
                            b8 = bone7.b;
                            var c8: Float;
                            c8 = bone7.c;
                            var d8: Float;
                            d8 = bone7.d;
                            var var799: Int;
                            var799 = var778;
                            var var800: Int;
                            var800 = 0;
                            while (var800 < var784) {
                                var var802: Float;
                                var802 = var788[var799];
                                var var809: Float;
                                var809 = var788[var799 + 1];
                                world2[var800] = var802 * a8 + var809 * b8 + worldX8;
                                world2[var800 + 1] = var802 * c8 + var809 * d8 + worldY8;
                                var799 += 2;
                                var800 += 2;
                            }
                        } else {
                            var var835: Int;
                            var835 = 0;
                            var var836: Int;
                            var836 = 0;
                            var var837: Int;
                            var837 = 0;
                            while (var837 < var778) {
                                var var839: Int;
                                var839 = bones6[var835];
                                var835 += var839 + 1;
                                var836 += var839;
                                var837 += 2;
                            }
                            var bones7: Array<spine.Bone>;
                            bones7 = cast boneSkeleton3.getBones();
                            if (attachmentVertices4.length == 0) {
                                var var852: Int;
                                var852 = 0;
                                var var854: Int;
                                var854 = var836 * 3;
                                while (var852 < var784) {
                                    var var855: Float;
                                    var855 = 0.0;
                                    var var856: Float;
                                    var856 = 0.0;
                                    var var857: Int;
                                    var857 = var835;
                                    var835++;
                                    var var864: Int;
                                    var864 = bones6[var857] + var835;
                                    while (var835 < var864) {
                                        var var871: spine.Bone;
                                        var871 = bones7[bones6[var835]];
                                        var var875: Float;
                                        var875 = var788[var854];
                                        var var882: Float;
                                        var882 = var788[var854 + 1];
                                        var var889: Float;
                                        var889 = var788[var854 + 2];
                                        var a9: Float;
                                        a9 = var871.a;
                                        var var894: Float;
                                        var894 = var875 * var871.a;
                                        var b9: Float;
                                        b9 = var871.b;
                                        var var897: Float;
                                        var897 = var894 + var882 * var871.b;
                                        var worldX9: Float;
                                        worldX9 = var871.worldX;
                                        var855 += (var897 + var871.worldX) * var889;
                                        var c9: Float;
                                        c9 = var871.c;
                                        var var903: Float;
                                        var903 = var875 * var871.c;
                                        var d9: Float;
                                        d9 = var871.d;
                                        var var906: Float;
                                        var906 = var903 + var882 * var871.d;
                                        var worldY9: Float;
                                        worldY9 = var871.worldY;
                                        var856 += (var906 + var871.worldY) * var889;
                                        var835++;
                                        var854 += 3;
                                    }
                                    world2[var852] = var855;
                                    world2[var852 + 1] = var856;
                                    var852 += 2;
                                }
                            } else {
                                var var926: Int;
                                var926 = 0;
                                var var928: Int;
                                var928 = var836 * 3;
                                var var930: Int;
                                var930 = var836 << 1;
                                while (var926 < var784) {
                                    var var931: Float;
                                    var931 = 0.0;
                                    var var932: Float;
                                    var932 = 0.0;
                                    var var933: Int;
                                    var933 = var835;
                                    var835++;
                                    var var940: Int;
                                    var940 = bones6[var933] + var835;
                                    while (var835 < var940) {
                                        var var947: spine.Bone;
                                        var947 = bones7[bones6[var835]];
                                        var var960: Float;
                                        var960 = var788[var928] + attachmentVertices4[var930];
                                        var var975: Float;
                                        var975 = var788[var928 + 1] + attachmentVertices4[var930 + 1];
                                        var var979: Float;
                                        var979 = var788[var928 + 2];
                                        var a10: Float;
                                        a10 = var947.a;
                                        var var984: Float;
                                        var984 = var960 * var947.a;
                                        var b10: Float;
                                        b10 = var947.b;
                                        var var987: Float;
                                        var987 = var984 + var975 * var947.b;
                                        var worldX10: Float;
                                        worldX10 = var947.worldX;
                                        var931 += (var987 + var947.worldX) * var979;
                                        var c10: Float;
                                        c10 = var947.c;
                                        var var993: Float;
                                        var993 = var960 * var947.c;
                                        var d10: Float;
                                        d10 = var947.d;
                                        var var996: Float;
                                        var996 = var993 + var975 * var947.d;
                                        var worldY10: Float;
                                        worldY10 = var947.worldY;
                                        var932 += (var996 + var947.worldY) * var979;
                                        var835++;
                                        var928 += 3;
                                        var930 += 2;
                                    }
                                    world2[var926] = var931;
                                    world2[var926 + 1] = var932;
                                    var926 += 2;
                                }
                            }
                        }
                        var var1024: Int;
                        var1024 = 4 + (4 >> 1) * 2;
                        var bone8: spine.Bone;
                        bone8 = target2.bone;
                        var boneSkeleton4: spine.Skeleton;
                        boneSkeleton4 = target2.bone.skeleton;
                        var attachmentVertices5: Array<Float>;
                        attachmentVertices5 = target2.attachmentVertices;
                        var var1028: Array<Float>;
                        var1028 = var44.vertices;
                        var bones8: Array<Int>;
                        bones8 = var44.bones;
                        if (bones8 == null) {
                            if (attachmentVertices5.length > 0) {
                                var1028 = attachmentVertices5;
                            }
                            var bone9: spine.Bone;
                            bone9 = target2.bone;
                            var worldX11: Float;
                            worldX11 = bone9.worldX;
                            var worldY11: Float;
                            worldY11 = bone9.worldY;
                            var a11: Float;
                            a11 = bone9.a;
                            var b11: Float;
                            b11 = bone9.b;
                            var c11: Float;
                            c11 = bone9.c;
                            var d11: Float;
                            d11 = bone9.d;
                            var var1039: Int;
                            var1039 = 0;
                            var var1040: Int;
                            var1040 = 4;
                            while (var1040 < var1024) {
                                var var1042: Float;
                                var1042 = var1028[var1039];
                                var var1049: Float;
                                var1049 = var1028[var1039 + 1];
                                world2[var1040] = var1042 * a11 + var1049 * b11 + worldX11;
                                world2[var1040 + 1] = var1042 * c11 + var1049 * d11 + worldY11;
                                var1039 += 2;
                                var1040 += 2;
                            }
                        } else {
                            var var1075: Int;
                            var1075 = 0;
                            var var1076: Int;
                            var1076 = 0;
                            var var1077: Int;
                            var1077 = 0;
                            while (var1077 < 0) {
                                var var1080: Int;
                                var1080 = bones8[var1075];
                                var1075 += var1080 + 1;
                                var1076 += var1080;
                                var1077 += 2;
                            }
                            var bones9: Array<spine.Bone>;
                            bones9 = cast boneSkeleton4.getBones();
                            if (attachmentVertices5.length == 0) {
                                var var1093: Int;
                                var1093 = 4;
                                var var1095: Int;
                                var1095 = var1076 * 3;
                                while (var1093 < var1024) {
                                    var var1096: Float;
                                    var1096 = 0.0;
                                    var var1097: Float;
                                    var1097 = 0.0;
                                    var var1098: Int;
                                    var1098 = var1075;
                                    var1075++;
                                    var var1105: Int;
                                    var1105 = bones8[var1098] + var1075;
                                    while (var1075 < var1105) {
                                        var var1112: spine.Bone;
                                        var1112 = bones9[bones8[var1075]];
                                        var var1116: Float;
                                        var1116 = var1028[var1095];
                                        var var1123: Float;
                                        var1123 = var1028[var1095 + 1];
                                        var var1130: Float;
                                        var1130 = var1028[var1095 + 2];
                                        var a12: Float;
                                        a12 = var1112.a;
                                        var var1135: Float;
                                        var1135 = var1116 * var1112.a;
                                        var b12: Float;
                                        b12 = var1112.b;
                                        var var1138: Float;
                                        var1138 = var1135 + var1123 * var1112.b;
                                        var worldX12: Float;
                                        worldX12 = var1112.worldX;
                                        var1096 += (var1138 + var1112.worldX) * var1130;
                                        var c12: Float;
                                        c12 = var1112.c;
                                        var var1144: Float;
                                        var1144 = var1116 * var1112.c;
                                        var d12: Float;
                                        d12 = var1112.d;
                                        var var1147: Float;
                                        var1147 = var1144 + var1123 * var1112.d;
                                        var worldY12: Float;
                                        worldY12 = var1112.worldY;
                                        var1097 += (var1147 + var1112.worldY) * var1130;
                                        var1075++;
                                        var1095 += 3;
                                    }
                                    world2[var1093] = var1096;
                                    world2[var1093 + 1] = var1097;
                                    var1093 += 2;
                                }
                            } else {
                                var var1167: Int;
                                var1167 = 4;
                                var var1169: Int;
                                var1169 = var1076 * 3;
                                var var1171: Int;
                                var1171 = var1076 << 1;
                                while (var1167 < var1024) {
                                    var var1172: Float;
                                    var1172 = 0.0;
                                    var var1173: Float;
                                    var1173 = 0.0;
                                    var var1174: Int;
                                    var1174 = var1075;
                                    var1075++;
                                    var var1181: Int;
                                    var1181 = bones8[var1174] + var1075;
                                    while (var1075 < var1181) {
                                        var var1188: spine.Bone;
                                        var1188 = bones9[bones8[var1075]];
                                        var var1201: Float;
                                        var1201 = var1028[var1169] + attachmentVertices5[var1171];
                                        var var1216: Float;
                                        var1216 = var1028[var1169 + 1] + attachmentVertices5[var1171 + 1];
                                        var var1220: Float;
                                        var1220 = var1028[var1169 + 2];
                                        var a13: Float;
                                        a13 = var1188.a;
                                        var var1225: Float;
                                        var1225 = var1201 * var1188.a;
                                        var b13: Float;
                                        b13 = var1188.b;
                                        var var1228: Float;
                                        var1228 = var1225 + var1216 * var1188.b;
                                        var worldX13: Float;
                                        worldX13 = var1188.worldX;
                                        var1172 += (var1228 + var1188.worldX) * var1220;
                                        var c13: Float;
                                        c13 = var1188.c;
                                        var var1234: Float;
                                        var1234 = var1201 * var1188.c;
                                        var d13: Float;
                                        d13 = var1188.d;
                                        var var1237: Float;
                                        var1237 = var1234 + var1216 * var1188.d;
                                        var worldY13: Float;
                                        worldY13 = var1188.worldY;
                                        var1173 += (var1237 + var1188.worldY) * var1220;
                                        var1075++;
                                        var1169 += 3;
                                        var1171 += 2;
                                    }
                                    world2[var1167] = var1172;
                                    world2[var1167 + 1] = var1173;
                                    var1167 += 2;
                                }
                            }
                        }
                    } else {
                        var var1261: Int;
                        var1261 = var57 * 6 + 2;
                        var var1267: Int;
                        var1267 = (8 >> 1) * 2;
                        var bone10: spine.Bone;
                        bone10 = target2.bone;
                        var boneSkeleton5: spine.Skeleton;
                        boneSkeleton5 = target2.bone.skeleton;
                        var attachmentVertices6: Array<Float>;
                        attachmentVertices6 = target2.attachmentVertices;
                        var var1271: Array<Float>;
                        var1271 = var44.vertices;
                        var bones10: Array<Int>;
                        bones10 = var44.bones;
                        if (bones10 == null) {
                            if (attachmentVertices6.length > 0) {
                                var1271 = attachmentVertices6;
                            }
                            var bone11: spine.Bone;
                            bone11 = target2.bone;
                            var worldX14: Float;
                            worldX14 = bone11.worldX;
                            var worldY14: Float;
                            worldY14 = bone11.worldY;
                            var a14: Float;
                            a14 = bone11.a;
                            var b14: Float;
                            b14 = bone11.b;
                            var c14: Float;
                            c14 = bone11.c;
                            var d14: Float;
                            d14 = bone11.d;
                            var var1282: Int;
                            var1282 = var1261;
                            var var1283: Int;
                            var1283 = 0;
                            while (var1283 < var1267) {
                                var var1285: Float;
                                var1285 = var1271[var1282];
                                var var1292: Float;
                                var1292 = var1271[var1282 + 1];
                                world2[var1283] = var1285 * a14 + var1292 * b14 + worldX14;
                                world2[var1283 + 1] = var1285 * c14 + var1292 * d14 + worldY14;
                                var1282 += 2;
                                var1283 += 2;
                            }
                        } else {
                            var var1318: Int;
                            var1318 = 0;
                            var var1319: Int;
                            var1319 = 0;
                            var var1320: Int;
                            var1320 = 0;
                            while (var1320 < var1261) {
                                var var1322: Int;
                                var1322 = bones10[var1318];
                                var1318 += var1322 + 1;
                                var1319 += var1322;
                                var1320 += 2;
                            }
                            var bones11: Array<spine.Bone>;
                            bones11 = cast boneSkeleton5.getBones();
                            if (attachmentVertices6.length == 0) {
                                var var1335: Int;
                                var1335 = 0;
                                var var1337: Int;
                                var1337 = var1319 * 3;
                                while (var1335 < var1267) {
                                    var var1338: Float;
                                    var1338 = 0.0;
                                    var var1339: Float;
                                    var1339 = 0.0;
                                    var var1340: Int;
                                    var1340 = var1318;
                                    var1318++;
                                    var var1347: Int;
                                    var1347 = bones10[var1340] + var1318;
                                    while (var1318 < var1347) {
                                        var var1354: spine.Bone;
                                        var1354 = bones11[bones10[var1318]];
                                        var var1358: Float;
                                        var1358 = var1271[var1337];
                                        var var1365: Float;
                                        var1365 = var1271[var1337 + 1];
                                        var var1372: Float;
                                        var1372 = var1271[var1337 + 2];
                                        var a15: Float;
                                        a15 = var1354.a;
                                        var var1377: Float;
                                        var1377 = var1358 * var1354.a;
                                        var b15: Float;
                                        b15 = var1354.b;
                                        var var1380: Float;
                                        var1380 = var1377 + var1365 * var1354.b;
                                        var worldX15: Float;
                                        worldX15 = var1354.worldX;
                                        var1338 += (var1380 + var1354.worldX) * var1372;
                                        var c15: Float;
                                        c15 = var1354.c;
                                        var var1386: Float;
                                        var1386 = var1358 * var1354.c;
                                        var d15: Float;
                                        d15 = var1354.d;
                                        var var1389: Float;
                                        var1389 = var1386 + var1365 * var1354.d;
                                        var worldY15: Float;
                                        worldY15 = var1354.worldY;
                                        var1339 += (var1389 + var1354.worldY) * var1372;
                                        var1318++;
                                        var1337 += 3;
                                    }
                                    world2[var1335] = var1338;
                                    world2[var1335 + 1] = var1339;
                                    var1335 += 2;
                                }
                            } else {
                                var var1409: Int;
                                var1409 = 0;
                                var var1411: Int;
                                var1411 = var1319 * 3;
                                var var1413: Int;
                                var1413 = var1319 << 1;
                                while (var1409 < var1267) {
                                    var var1414: Float;
                                    var1414 = 0.0;
                                    var var1415: Float;
                                    var1415 = 0.0;
                                    var var1416: Int;
                                    var1416 = var1318;
                                    var1318++;
                                    var var1423: Int;
                                    var1423 = bones10[var1416] + var1318;
                                    while (var1318 < var1423) {
                                        var var1430: spine.Bone;
                                        var1430 = bones11[bones10[var1318]];
                                        var var1443: Float;
                                        var1443 = var1271[var1411] + attachmentVertices6[var1413];
                                        var var1458: Float;
                                        var1458 = var1271[var1411 + 1] + attachmentVertices6[var1413 + 1];
                                        var var1462: Float;
                                        var1462 = var1271[var1411 + 2];
                                        var a16: Float;
                                        a16 = var1430.a;
                                        var var1467: Float;
                                        var1467 = var1443 * var1430.a;
                                        var b16: Float;
                                        b16 = var1430.b;
                                        var var1470: Float;
                                        var1470 = var1467 + var1458 * var1430.b;
                                        var worldX16: Float;
                                        worldX16 = var1430.worldX;
                                        var1414 += (var1470 + var1430.worldX) * var1462;
                                        var c16: Float;
                                        c16 = var1430.c;
                                        var var1476: Float;
                                        var1476 = var1443 * var1430.c;
                                        var d16: Float;
                                        d16 = var1430.d;
                                        var var1479: Float;
                                        var1479 = var1476 + var1458 * var1430.d;
                                        var worldY16: Float;
                                        worldY16 = var1430.worldY;
                                        var1415 += (var1479 + var1430.worldY) * var1462;
                                        var1318++;
                                        var1411 += 3;
                                        var1413 += 2;
                                    }
                                    world2[var1409] = var1414;
                                    world2[var1409 + 1] = var1415;
                                    var1409 += 2;
                                }
                            }
                        }
                    }
                }
                var var1500: Float;
                var1500 = var192;
                var var1503: Float;
                var1503 = world2[0];
                var var1509: Float;
                var1509 = world2[1];
                var var1515: Float;
                var1515 = world2[2];
                var var1521: Float;
                var1521 = world2[3];
                var var1527: Float;
                var1527 = world2[4];
                var var1533: Float;
                var1533 = world2[5];
                var var1540: Bool;
                var1540 = tangents || var186 > 0 && var188 < spine.PathConstraint.epsilon;
                if (var192 < spine.PathConstraint.epsilon || Math.isNaN(var192)) {
                    var1500 = spine.PathConstraint.epsilon;
                }
                var var1545: Float;
                var1545 = var1500 * var1500;
                var var1546: Float;
                var1546 = var1500 * var1500 * var1500;
                var var1548: Float;
                var1548 = 1.0 - var1500;
                var var76: Float;
                var76 = (1.0 - var1500) * (1.0 - var1500);
                var var84: Float;
                var84 = (1.0 - var1500) * (1.0 - var1500) * var1548;
                var var85: Float;
                var85 = var1548 * var1500;
                var var86: Float;
                var86 = var1548 * var1500 * 3.0;
                var var1549: Float;
                var1549 = var1548 * var86;
                var var88: Float;
                var88 = var86 * var1500;
                var var1560: Float;
                var1560 = var1503 * var84 + var1515 * var1549 + var1527 * var88 + world2[6] * var1546;
                var var1572: Float;
                var1572 = var1509 * var84 + var1521 * var1549 + var1533 * var88 + world2[7] * var1546;
                positions2[var187] = var1560;
                positions2[var187 + 1] = var1572;
                if (var1540) {
                    var var1597: Float;
                    var1597 = Math.atan2(var1572 - (var1509 * var76 + var1521 * var85 * 2.0 + var1533 * var1545), var1560 - (var1503 * var76 + var1515 * var85 * 2.0 + var1527 * var1545));
                    positions2[var187 + 2] = var1597;
                }
                var186++;
                var187 += 3;
            }
            positions = positions2;
        } else {
            var var1606: Int;
            var var1614: Array<Float>;
            if (closed2) {
                var1606 = worldVerticesLength2 + 2;
                var world3: Array<Float>;
                world3 = this.world;
                var var1608: Int;
                var1608 = world3.length;
                if (var1606 < var1608) {
                    (cast world3.splice(var1606, var1606 - var1608) : Array<Float>);
                } else {
                    if (var1608 < var1606) {
                        while (var1608 < var1606) {
                            world3.push(0.0);
                            var1608++;
                        }
                    }
                }
                var1614 = world3;
                var var1621: Int;
                var1621 = (var1606 - 4 >> 1) * 2;
                var boneSkeleton6: spine.Skeleton;
                boneSkeleton6 = target2.bone.skeleton;
                var attachmentVertices7: Array<Float>;
                attachmentVertices7 = target2.attachmentVertices;
                var var1625: Array<Float>;
                var1625 = var44.vertices;
                var bones12: Array<Int>;
                bones12 = var44.bones;
                if (bones12 == null) {
                    if (attachmentVertices7.length > 0) {
                        var1625 = attachmentVertices7;
                    }
                    var bone12: spine.Bone;
                    bone12 = target2.bone;
                    var worldX17: Float;
                    worldX17 = bone12.worldX;
                    var worldY17: Float;
                    worldY17 = bone12.worldY;
                    var a17: Float;
                    a17 = bone12.a;
                    var b17: Float;
                    b17 = bone12.b;
                    var c17: Float;
                    c17 = bone12.c;
                    var d17: Float;
                    d17 = bone12.d;
                    var var1636: Int;
                    var1636 = 2;
                    var var1637: Int;
                    var1637 = 0;
                    while (var1637 < var1621) {
                        var var1639: Float;
                        var1639 = var1625[var1636];
                        var var1646: Float;
                        var1646 = var1625[var1636 + 1];
                        world3[var1637] = var1639 * a17 + var1646 * b17 + worldX17;
                        world3[var1637 + 1] = var1639 * c17 + var1646 * d17 + worldY17;
                        var1636 += 2;
                        var1637 += 2;
                    }
                } else {
                    var var1672: Int;
                    var1672 = 0;
                    var var1673: Int;
                    var1673 = 0;
                    var var1674: Int;
                    var1674 = 0;
                    while (var1674 < 2) {
                        var var1677: Int;
                        var1677 = bones12[var1672];
                        var1672 += var1677 + 1;
                        var1673 += var1677;
                        var1674 += 2;
                    }
                    var bones13: Array<spine.Bone>;
                    bones13 = cast boneSkeleton6.getBones();
                    if (attachmentVertices7.length == 0) {
                        var var1690: Int;
                        var1690 = 0;
                        var var1692: Int;
                        var1692 = var1673 * 3;
                        while (var1690 < var1621) {
                            var var1693: Float;
                            var1693 = 0.0;
                            var var1694: Float;
                            var1694 = 0.0;
                            var var1695: Int;
                            var1695 = var1672;
                            var1672++;
                            var var1702: Int;
                            var1702 = bones12[var1695] + var1672;
                            while (var1672 < var1702) {
                                var var1709: spine.Bone;
                                var1709 = bones13[bones12[var1672]];
                                var var1713: Float;
                                var1713 = var1625[var1692];
                                var var1720: Float;
                                var1720 = var1625[var1692 + 1];
                                var var1727: Float;
                                var1727 = var1625[var1692 + 2];
                                var a18: Float;
                                a18 = var1709.a;
                                var var1732: Float;
                                var1732 = var1713 * var1709.a;
                                var b18: Float;
                                b18 = var1709.b;
                                var var1735: Float;
                                var1735 = var1732 + var1720 * var1709.b;
                                var worldX18: Float;
                                worldX18 = var1709.worldX;
                                var1693 += (var1735 + var1709.worldX) * var1727;
                                var c18: Float;
                                c18 = var1709.c;
                                var var1741: Float;
                                var1741 = var1713 * var1709.c;
                                var d18: Float;
                                d18 = var1709.d;
                                var var1744: Float;
                                var1744 = var1741 + var1720 * var1709.d;
                                var worldY18: Float;
                                worldY18 = var1709.worldY;
                                var1694 += (var1744 + var1709.worldY) * var1727;
                                var1672++;
                                var1692 += 3;
                            }
                            world3[var1690] = var1693;
                            world3[var1690 + 1] = var1694;
                            var1690 += 2;
                        }
                    } else {
                        var var1764: Int;
                        var1764 = 0;
                        var var1766: Int;
                        var1766 = var1673 * 3;
                        var var1768: Int;
                        var1768 = var1673 << 1;
                        while (var1764 < var1621) {
                            var var1769: Float;
                            var1769 = 0.0;
                            var var1770: Float;
                            var1770 = 0.0;
                            var var1771: Int;
                            var1771 = var1672;
                            var1672++;
                            var var1778: Int;
                            var1778 = bones12[var1771] + var1672;
                            while (var1672 < var1778) {
                                var var1785: spine.Bone;
                                var1785 = bones13[bones12[var1672]];
                                var var1798: Float;
                                var1798 = var1625[var1766] + attachmentVertices7[var1768];
                                var var1813: Float;
                                var1813 = var1625[var1766 + 1] + attachmentVertices7[var1768 + 1];
                                var var1817: Float;
                                var1817 = var1625[var1766 + 2];
                                var a19: Float;
                                a19 = var1785.a;
                                var var1822: Float;
                                var1822 = var1798 * var1785.a;
                                var b19: Float;
                                b19 = var1785.b;
                                var var1825: Float;
                                var1825 = var1822 + var1813 * var1785.b;
                                var worldX19: Float;
                                worldX19 = var1785.worldX;
                                var1769 += (var1825 + var1785.worldX) * var1817;
                                var c19: Float;
                                c19 = var1785.c;
                                var var1831: Float;
                                var1831 = var1798 * var1785.c;
                                var d19: Float;
                                d19 = var1785.d;
                                var var1834: Float;
                                var1834 = var1831 + var1813 * var1785.d;
                                var worldY19: Float;
                                worldY19 = var1785.worldY;
                                var1770 += (var1834 + var1785.worldY) * var1817;
                                var1672++;
                                var1766 += 3;
                                var1768 += 2;
                            }
                            world3[var1764] = var1769;
                            world3[var1764 + 1] = var1770;
                            var1764 += 2;
                        }
                    }
                }
                var var1857: Int;
                var1857 = var1606 - 4;
                var var1863: Int;
                var1863 = var1606 - 4 + (2 >> 1) * 2;
                var boneSkeleton7: spine.Skeleton;
                boneSkeleton7 = target2.bone.skeleton;
                var attachmentVertices8: Array<Float>;
                attachmentVertices8 = target2.attachmentVertices;
                var var1867: Array<Float>;
                var1867 = var44.vertices;
                var bones14: Array<Int>;
                bones14 = var44.bones;
                if (bones14 == null) {
                    if (attachmentVertices8.length > 0) {
                        var1867 = attachmentVertices8;
                    }
                    var bone13: spine.Bone;
                    bone13 = target2.bone;
                    var worldX20: Float;
                    worldX20 = bone13.worldX;
                    var worldY20: Float;
                    worldY20 = bone13.worldY;
                    var a20: Float;
                    a20 = bone13.a;
                    var b20: Float;
                    b20 = bone13.b;
                    var c20: Float;
                    c20 = bone13.c;
                    var d20: Float;
                    d20 = bone13.d;
                    var var1878: Int;
                    var1878 = 0;
                    var var1879: Int;
                    var1879 = var1857;
                    while (var1879 < var1863) {
                        var var1881: Float;
                        var1881 = var1867[var1878];
                        var var1888: Float;
                        var1888 = var1867[var1878 + 1];
                        world3[var1879] = var1881 * a20 + var1888 * b20 + worldX20;
                        world3[var1879 + 1] = var1881 * c20 + var1888 * d20 + worldY20;
                        var1878 += 2;
                        var1879 += 2;
                    }
                } else {
                    var var1914: Int;
                    var1914 = 0;
                    var var1915: Int;
                    var1915 = 0;
                    var var1916: Int;
                    var1916 = 0;
                    while (var1916 < 0) {
                        var var1919: Int;
                        var1919 = bones14[var1914];
                        var1914 += var1919 + 1;
                        var1915 += var1919;
                        var1916 += 2;
                    }
                    var bones15: Array<spine.Bone>;
                    bones15 = cast boneSkeleton7.getBones();
                    if (attachmentVertices8.length == 0) {
                        var var1932: Int;
                        var1932 = var1857;
                        var var1934: Int;
                        var1934 = var1915 * 3;
                        while (var1932 < var1863) {
                            var var1935: Float;
                            var1935 = 0.0;
                            var var1936: Float;
                            var1936 = 0.0;
                            var var1937: Int;
                            var1937 = var1914;
                            var1914++;
                            var var1944: Int;
                            var1944 = bones14[var1937] + var1914;
                            while (var1914 < var1944) {
                                var var1951: spine.Bone;
                                var1951 = bones15[bones14[var1914]];
                                var var1955: Float;
                                var1955 = var1867[var1934];
                                var var1962: Float;
                                var1962 = var1867[var1934 + 1];
                                var var1969: Float;
                                var1969 = var1867[var1934 + 2];
                                var a21: Float;
                                a21 = var1951.a;
                                var var1974: Float;
                                var1974 = var1955 * var1951.a;
                                var b21: Float;
                                b21 = var1951.b;
                                var var1977: Float;
                                var1977 = var1974 + var1962 * var1951.b;
                                var worldX21: Float;
                                worldX21 = var1951.worldX;
                                var1935 += (var1977 + var1951.worldX) * var1969;
                                var c21: Float;
                                c21 = var1951.c;
                                var var1983: Float;
                                var1983 = var1955 * var1951.c;
                                var d21: Float;
                                d21 = var1951.d;
                                var var1986: Float;
                                var1986 = var1983 + var1962 * var1951.d;
                                var worldY21: Float;
                                worldY21 = var1951.worldY;
                                var1936 += (var1986 + var1951.worldY) * var1969;
                                var1914++;
                                var1934 += 3;
                            }
                            world3[var1932] = var1935;
                            world3[var1932 + 1] = var1936;
                            var1932 += 2;
                        }
                    } else {
                        var var2006: Int;
                        var2006 = var1857;
                        var var2008: Int;
                        var2008 = var1915 * 3;
                        var var2010: Int;
                        var2010 = var1915 << 1;
                        while (var2006 < var1863) {
                            var var2011: Float;
                            var2011 = 0.0;
                            var var2012: Float;
                            var2012 = 0.0;
                            var var2013: Int;
                            var2013 = var1914;
                            var1914++;
                            var var2020: Int;
                            var2020 = bones14[var2013] + var1914;
                            while (var1914 < var2020) {
                                var var2027: spine.Bone;
                                var2027 = bones15[bones14[var1914]];
                                var var2040: Float;
                                var2040 = var1867[var2008] + attachmentVertices8[var2010];
                                var var2055: Float;
                                var2055 = var1867[var2008 + 1] + attachmentVertices8[var2010 + 1];
                                var var2059: Float;
                                var2059 = var1867[var2008 + 2];
                                var a22: Float;
                                a22 = var2027.a;
                                var var2064: Float;
                                var2064 = var2040 * var2027.a;
                                var b22: Float;
                                b22 = var2027.b;
                                var var2067: Float;
                                var2067 = var2064 + var2055 * var2027.b;
                                var worldX22: Float;
                                worldX22 = var2027.worldX;
                                var2011 += (var2067 + var2027.worldX) * var2059;
                                var c22: Float;
                                c22 = var2027.c;
                                var var2073: Float;
                                var2073 = var2040 * var2027.c;
                                var d22: Float;
                                d22 = var2027.d;
                                var var2076: Float;
                                var2076 = var2073 + var2055 * var2027.d;
                                var worldY22: Float;
                                worldY22 = var2027.worldY;
                                var2012 += (var2076 + var2027.worldY) * var2059;
                                var1914++;
                                var2008 += 3;
                                var2010 += 2;
                            }
                            world3[var2006] = var2011;
                            world3[var2006 + 1] = var2012;
                            var2006 += 2;
                        }
                    }
                }
                world3[var1606 - 2] = world3[0];
                world3[var1606 - 1] = world3[1];
            } else {
                var160--;
                var1606 = worldVerticesLength2 - 4;
                var world4: Array<Float>;
                world4 = this.world;
                var var2124: Int;
                var2124 = world4.length;
                if (var1606 < var2124) {
                    (cast world4.splice(var1606, var1606 - var2124) : Array<Float>);
                } else {
                    if (var2124 < var1606) {
                        while (var2124 < var1606) {
                            world4.push(0.0);
                            var2124++;
                        }
                    }
                }
                var1614 = world4;
                var var2134: Int;
                var2134 = (var1606 >> 1) * 2;
                var boneSkeleton8: spine.Skeleton;
                boneSkeleton8 = target2.bone.skeleton;
                var attachmentVertices9: Array<Float>;
                attachmentVertices9 = target2.attachmentVertices;
                var var2138: Array<Float>;
                var2138 = var44.vertices;
                var bones16: Array<Int>;
                bones16 = var44.bones;
                if (bones16 == null) {
                    if (attachmentVertices9.length > 0) {
                        var2138 = attachmentVertices9;
                    }
                    var bone14: spine.Bone;
                    bone14 = target2.bone;
                    var worldX23: Float;
                    worldX23 = bone14.worldX;
                    var worldY23: Float;
                    worldY23 = bone14.worldY;
                    var a23: Float;
                    a23 = bone14.a;
                    var b23: Float;
                    b23 = bone14.b;
                    var c23: Float;
                    c23 = bone14.c;
                    var d23: Float;
                    d23 = bone14.d;
                    var var2149: Int;
                    var2149 = 2;
                    var var2150: Int;
                    var2150 = 0;
                    while (var2150 < var2134) {
                        var var2152: Float;
                        var2152 = var2138[var2149];
                        var var2159: Float;
                        var2159 = var2138[var2149 + 1];
                        world4[var2150] = var2152 * a23 + var2159 * b23 + worldX23;
                        world4[var2150 + 1] = var2152 * c23 + var2159 * d23 + worldY23;
                        var2149 += 2;
                        var2150 += 2;
                    }
                } else {
                    var var2185: Int;
                    var2185 = 0;
                    var var2186: Int;
                    var2186 = 0;
                    var var2187: Int;
                    var2187 = 0;
                    while (var2187 < 2) {
                        var var2190: Int;
                        var2190 = bones16[var2185];
                        var2185 += var2190 + 1;
                        var2186 += var2190;
                        var2187 += 2;
                    }
                    var bones17: Array<spine.Bone>;
                    bones17 = cast boneSkeleton8.getBones();
                    if (attachmentVertices9.length == 0) {
                        var var2203: Int;
                        var2203 = 0;
                        var var2205: Int;
                        var2205 = var2186 * 3;
                        while (var2203 < var2134) {
                            var var2206: Float;
                            var2206 = 0.0;
                            var var2207: Float;
                            var2207 = 0.0;
                            var var2208: Int;
                            var2208 = var2185;
                            var2185++;
                            var var2215: Int;
                            var2215 = bones16[var2208] + var2185;
                            while (var2185 < var2215) {
                                var var2222: spine.Bone;
                                var2222 = bones17[bones16[var2185]];
                                var var2226: Float;
                                var2226 = var2138[var2205];
                                var var2233: Float;
                                var2233 = var2138[var2205 + 1];
                                var var2240: Float;
                                var2240 = var2138[var2205 + 2];
                                var a24: Float;
                                a24 = var2222.a;
                                var var2245: Float;
                                var2245 = var2226 * var2222.a;
                                var b24: Float;
                                b24 = var2222.b;
                                var var2248: Float;
                                var2248 = var2245 + var2233 * var2222.b;
                                var worldX24: Float;
                                worldX24 = var2222.worldX;
                                var2206 += (var2248 + var2222.worldX) * var2240;
                                var c24: Float;
                                c24 = var2222.c;
                                var var2254: Float;
                                var2254 = var2226 * var2222.c;
                                var d24: Float;
                                d24 = var2222.d;
                                var var2257: Float;
                                var2257 = var2254 + var2233 * var2222.d;
                                var worldY24: Float;
                                worldY24 = var2222.worldY;
                                var2207 += (var2257 + var2222.worldY) * var2240;
                                var2185++;
                                var2205 += 3;
                            }
                            world4[var2203] = var2206;
                            world4[var2203 + 1] = var2207;
                            var2203 += 2;
                        }
                    } else {
                        var var2277: Int;
                        var2277 = 0;
                        var var2279: Int;
                        var2279 = var2186 * 3;
                        var var2281: Int;
                        var2281 = var2186 << 1;
                        while (var2277 < var2134) {
                            var var2282: Float;
                            var2282 = 0.0;
                            var var2283: Float;
                            var2283 = 0.0;
                            var var2284: Int;
                            var2284 = var2185;
                            var2185++;
                            var var2291: Int;
                            var2291 = bones16[var2284] + var2185;
                            while (var2185 < var2291) {
                                var var2298: spine.Bone;
                                var2298 = bones17[bones16[var2185]];
                                var var2311: Float;
                                var2311 = var2138[var2279] + attachmentVertices9[var2281];
                                var var2326: Float;
                                var2326 = var2138[var2279 + 1] + attachmentVertices9[var2281 + 1];
                                var var2330: Float;
                                var2330 = var2138[var2279 + 2];
                                var a25: Float;
                                a25 = var2298.a;
                                var var2335: Float;
                                var2335 = var2311 * var2298.a;
                                var b25: Float;
                                b25 = var2298.b;
                                var var2338: Float;
                                var2338 = var2335 + var2326 * var2298.b;
                                var worldX25: Float;
                                worldX25 = var2298.worldX;
                                var2282 += (var2338 + var2298.worldX) * var2330;
                                var c25: Float;
                                c25 = var2298.c;
                                var var2344: Float;
                                var2344 = var2311 * var2298.c;
                                var d25: Float;
                                d25 = var2298.d;
                                var var2347: Float;
                                var2347 = var2344 + var2326 * var2298.d;
                                var worldY25: Float;
                                worldY25 = var2298.worldY;
                                var2283 += (var2347 + var2298.worldY) * var2330;
                                var2185++;
                                var2279 += 3;
                                var2281 += 2;
                            }
                            world4[var2277] = var2282;
                            world4[var2277 + 1] = var2283;
                            var2277 += 2;
                        }
                    }
                }
            }
            var curves2: Array<Float> = this.curves;
            var var2369: Int = curves2.length;
            if (var160 < var2369) {
                (cast curves2.splice(var160, var160 - var2369) : Array<Float>);
            } else {
                if (var2369 < var160) {
                    while (var2369 < var160) {
                        curves2.push(0.0);
                        var2369++;
                    }
                }
            }
            var var2376: Float = 0.0;
            var var2379: Float = var1614[0];
            var var2385: Float = var1614[1];
            var var2389: Float = 0.0;
            var var2390: Float = 0.0;
            var var2391: Float = 0.0;
            var var2392: Float = 0.0;
            var var2393: Float = 0.0;
            var var2394: Float = 0.0;
            var var2403: Int = 0;
            var var2404: Int = 2;
            while (var2403 < var160) {
                var2389 = var1614[var2404];
                var2390 = var1614[var2404 + 1];
                var2391 = var1614[var2404 + 2];
                var2392 = var1614[var2404 + 3];
                var2393 = var1614[var2404 + 4];
                var2394 = var1614[var2404 + 5];
                var var2451: Float;
                var2451 = (var2379 - var2389 * 2.0 + var2391) * 0.1875;
                var var2458: Float;
                var2458 = (var2385 - var2390 * 2.0 + var2392) * 0.1875;
                var var2466: Float;
                var2466 = ((var2389 - var2391) * 3.0 - var2379 + var2393) * 0.09375;
                var var2474: Float;
                var2474 = ((var2390 - var2392) * 3.0 - var2385 + var2394) * 0.09375;
                var var2478: Float;
                var2478 = var2451 * 2.0 + var2466;
                var var2482: Float;
                var2482 = var2458 * 2.0 + var2474;
                var var2490: Float;
                var2490 = (var2389 - var2379) * 0.75 + var2451 + var2466 * 0.16666667;
                var var2498: Float;
                var2498 = (var2390 - var2385) * 0.75 + var2458 + var2474 * 0.16666667;
                var var2502: Float;
                var2502 = Math.sqrt(var2490 * var2490 + ((var2390 - var2385) * 0.75 + var2458 + var2474 * 0.16666667) * ((var2390 - var2385) * 0.75 + var2458 + var2474 * 0.16666667));
                var var2504: Float;
                var2504 = var2376 + var2502;
                var var2506: Float;
                var2506 = var2490 + var2478;
                var var2508: Float;
                var2508 = var2498 + var2482;
                var var2510: Float;
                var2510 = var2478 + var2466;
                var var2512: Float;
                var2512 = var2482 + var2474;
                var var2516: Float;
                var2516 = Math.sqrt(var2506 * var2506 + var2508 * var2508);
                var var2518: Float;
                var2518 = var2504 + var2516;
                var var2520: Float;
                var2520 = var2506 + var2510;
                var var2522: Float;
                var2522 = var2508 + var2512;
                var var2526: Float;
                var2526 = Math.sqrt(var2520 * var2520 + var2522 * var2522);
                var var2528: Float;
                var2528 = var2518 + var2526;
                var var2531: Float;
                var2531 = var2520 + (var2510 + var2466);
                var var2538: Float;
                var2538 = Math.sqrt(var2531 * var2531 + (var2522 + (var2512 + var2474)) * (var2522 + (var2512 + var2474)));
                var var2539: Float;
                var2539 = var2528 + var2538;
                var2376 = var2539;
                curves2[var2403] = var2539;
                var2379 = var2393;
                var2385 = var2394;
                var2403++;
                var2404 += 6;
            }
            if (var21) {
                var146 *= var2376;
            }
            if (var45) {
                var var2547: Int;
                var2547 = 0;
                while (var2547 < spacesCount) {
                    var var2552: Float;
                    var2552 = spaces3[var2547];
                    spaces3[var2547] = spaces3[var2547] * var2376;
                    var2547++;
                }
            }
            var segments2: Array<Float> = this.segments;
            var var2555: Float = 0.0;
            var var2556: Int = 0;
            var var2557: Int = 0;
            var var2558: Int = 0;
            var var2559: Int = 0;
            while (var2556 < spacesCount) {
                var var2561: Float;
                var2561 = spaces3[var2556];
                var var2565: Float;
                var2565 = var146 + var2561;
                var146 = var2565;
                if (closed2) {
                    var var2566: Float;
                    var2566 = var2565 % var2376;
                    var2565 = var2566;
                    if (var2566 < 0.0) {
                        var2565 = var2566 + var2376;
                    }
                    var2558 = 0;
                } else {
                    if (var2565 < 0.0) {
                        var var2573: Float;
                        var2573 = var1614[0];
                        var var2579: Float;
                        var2579 = var1614[1];
                        var var2597: Float;
                        var2597 = Math.atan2(var1614[3] - var2579, var1614[2] - var2573);
                        var var97: Float;
                        var97 = Math.cos(var2597);
                        positions2[var2557] = var2573 + var2565 * var97;
                        var var2605: Float;
                        var2605 = Math.sin(var2597);
                        positions2[var2557 + 1] = var2579 + var2565 * var2605;
                        positions2[var2557 + 2] = var2597;
                        var2556++;
                        var2557 += 3;
                        continue;
                    }
                    if (var2376 < var2565) {
                        var var2620: Float;
                        var2620 = var2565 - var2376;
                        var var2622: Int;
                        var2622 = var1606 - 4;
                        var var2626: Float;
                        var2626 = var1614[var1606 - 4 + 2];
                        var var2633: Float;
                        var2633 = var1614[var2622 + 3];
                        var var2651: Float;
                        var2651 = Math.atan2(var2633 - var1614[var2622 + 1], var2626 - var1614[var2622]);
                        var var98: Float;
                        var98 = Math.cos(var2651);
                        positions2[var2557] = var2626 + var2620 * var98;
                        var var2660: Float;
                        var2660 = Math.sin(var2651);
                        positions2[var2557 + 1] = var2633 + var2620 * var2660;
                        positions2[var2557 + 2] = var2651;
                        var2556++;
                        var2557 += 3;
                        continue;
                    }
                }
                while (true) {
                    var var2677: Float;
                    var2677 = curves2[var2558];
                    if (var2677 < var2565) {
                        var2558++;
                    } else {
                        if (var2558 == 0) {
                            var2565 /= var2677;
                        } else {
                            var var2686: Float;
                            var2686 = curves2[var2558 - 1];
                            var2565 = (var2565 - var2686) / (var2677 - var2686);
                        }
                        break;
                    }
                }
                if (var2558 != var161) {
                    var161 = var2558;
                    var var2694: Int;
                    var2694 = var2558 * 6;
                    var2379 = var1614[var2694];
                    var2385 = var1614[var2694 + 1];
                    var2389 = var1614[var2694 + 2];
                    var2390 = var1614[var2694 + 3];
                    var2391 = var1614[var2694 + 4];
                    var2392 = var1614[var2694 + 5];
                    var2393 = var1614[var2694 + 6];
                    var var2745: Float;
                    var2745 = var1614[var2694 + 7];
                    var2394 = var2745;
                    var var2755: Float;
                    var2755 = (var2379 - var2389 * 2.0 + var2391) * 0.03;
                    var var2762: Float;
                    var2762 = (var2385 - var2390 * 2.0 + var2392) * 0.03;
                    var var2770: Float;
                    var2770 = ((var2389 - var2391) * 3.0 - var2379 + var2393) * 0.006;
                    var var2778: Float;
                    var2778 = ((var2390 - var2392) * 3.0 - var2385 + var2745) * 0.006;
                    var var2782: Float;
                    var2782 = var2755 * 2.0 + var2770;
                    var var2786: Float;
                    var2786 = var2762 * 2.0 + var2778;
                    var var2794: Float;
                    var2794 = (var2389 - var2379) * 0.3 + var2755 + var2770 * 0.16666667;
                    var var2802: Float;
                    var2802 = (var2390 - var2385) * 0.3 + var2762 + var2778 * 0.16666667;
                    var var2806: Float;
                    var2806 = Math.sqrt(var2794 * var2794 + ((var2390 - var2385) * 0.3 + var2762 + var2778 * 0.16666667) * ((var2390 - var2385) * 0.3 + var2762 + var2778 * 0.16666667));
                    var var2807: Float;
                    var2807 = var2806;
                    segments2[0] = var2806;
                    var var2814: Int;
                    var2814 = 1;
                    while (var2814 < 8) {
                        var2794 += var2782;
                        var2802 += var2786;
                        var2782 += var2770;
                        var2786 += var2778;
                        var var2823: Float;
                        var2823 = Math.sqrt(var2794 * var2794 + var2802 * var2802);
                        var var2824: Float;
                        var2824 = var2807 + var2823;
                        var2807 = var2824;
                        segments2[var2814] = var2824;
                        var2814++;
                    }
                    var var2830: Float;
                    var2830 = var2794 + var2782;
                    var var2832: Float;
                    var2832 = var2802 + var2786;
                    var var2836: Float;
                    var2836 = Math.sqrt(var2830 * var2830 + var2832 * var2832);
                    var var2837: Float;
                    var2837 = var2807 + var2836;
                    var var2838: Float;
                    var2838 = var2837;
                    segments2[8] = var2837;
                    var var2846: Float;
                    var2846 = var2830 + (var2782 + var2770);
                    var var2853: Float;
                    var2853 = Math.sqrt(var2846 * var2846 + (var2832 + (var2786 + var2778)) * (var2832 + (var2786 + var2778)));
                    var var2854: Float;
                    var2854 = var2838 + var2853;
                    var2555 = var2854;
                    segments2[9] = var2854;
                    var2559 = 0;
                }
                var var2862: Float;
                var2862 = var2565 * var2555;
                while (true) {
                    var var2865: Float;
                    var2865 = segments2[var2559];
                    if (var2865 < var2862) {
                        var2559++;
                    } else {
                        if (var2559 == 0) {
                            var2862 /= var2865;
                        } else {
                            var var2874: Float;
                            var2874 = segments2[var2559 - 1];
                            var2862 = var2559 + (var2862 - var2874) / (var2865 - var2874);
                        }
                        break;
                    }
                }
                var var2884: Float;
                var2884 = var2862 * 0.1;
                var var2888: Bool;
                var2888 = tangents || var2556 > 0 && var2561 < spine.PathConstraint.epsilon;
                if (var2884 < spine.PathConstraint.epsilon || Math.isNaN(var2884)) {
                    var2884 = spine.PathConstraint.epsilon;
                }
                var var2894: Float;
                var2894 = var2884 * var2884;
                var var2895: Float;
                var2895 = var2884 * var2884 * var2884;
                var var2897: Float;
                var2897 = 1.0 - var2884;
                var var2898: Float;
                var2898 = (1.0 - var2884) * (1.0 - var2884);
                var var2899: Float;
                var2899 = (1.0 - var2884) * (1.0 - var2884) * var2897;
                var var2900: Float;
                var2900 = var2897 * var2884;
                var var2902: Float;
                var2902 = var2897 * var2884 * 3.0;
                var var2903: Float;
                var2903 = var2897 * var2902;
                var var2908: Float;
                var2908 = var2379 * var2899 + var2389 * var2903 + var2391 * (var2902 * var2884) + var2393 * var2895;
                var var2914: Float;
                var2914 = var2385 * var2899 + var2390 * var2903 + var2392 * (var2902 * var2884) + var2394 * var2895;
                positions2[var2557] = var2908;
                positions2[var2557 + 1] = var2914;
                if (var2888) {
                    var var2939: Float;
                    var2939 = Math.atan2(var2914 - (var2385 * var2898 + var2390 * var2900 * 2.0 + var2392 * var2894), var2908 - (var2379 * var2898 + var2389 * var2900 * 2.0 + var2391 * var2894));
                    positions2[var2557 + 2] = var2939;
                }
                var2556++;
                var2557 += 3;
            }
            positions = positions2;
        }
        var boneX: Float;
        if ((0 : UInt) >= (positions.length : UInt)) {
            boneX = 0.0;
        } else {
            boneX = positions2[0];
        }
        var boneY: Float;
        if ((1 : UInt) >= (positions.length : UInt)) {
            boneY = 0.0;
        } else {
            boneY = positions2[1];
        }
        var offsetRotation: Float = data.offsetRotation;
        var tip: Bool = false;
        if (offsetRotation == 0.0) {
            tip = rotateMode == 1;
        } else {
            tip = false;
            var p1: spine.Bone = this.target.bone;
            var var2968: Float;
            if (p1.a * p1.d - p1.b * p1.c > 0.0) {
                var2968 = spine.utils.SpineUtils.degRad;
            } else {
                var2968 = -spine.utils.SpineUtils.degRad;
            }
            offsetRotation *= var2968;
        }
        i = 0;
        var p: Int = 3;
        while (i < boneCount) {
            bone = bones[i];
            var boneWorldX: Float = bone.worldX;
            var boneWorldX2: Float = bone.worldX;
            var var2978: Float = (boneX - bone.worldX) * translateMix;
            bone.worldX = boneWorldX + var2978;
            var boneWorldY: Float = bone.worldY;
            var boneWorldY2: Float = bone.worldY;
            var var2983: Float = (boneY - bone.worldY) * translateMix;
            bone.worldY = boneWorldY + var2983;
            x = positions[p];
            y = positions[p + 1];
            var dx: Float = x - boneX;
            var dy: Float = y - boneY;
            if (scale) {
                length = lengths[i];
                if (length >= spine.PathConstraint.epsilon) {
                    var var3004: Float;
                    var3004 = Math.sqrt(dx * dx + dy * dy);
                    var s: Float;
                    s = (var3004 / length - 1.0) * rotateMix + 1.0;
                    var boneA2: Float;
                    boneA2 = bone.a;
                    bone.a *= s;
                    bone.c *= s;
                }
            }
            boneX = x;
            boneY = y;
            if (rotate) {
                var a: Float = bone.a;
                var b: Float = bone.b;
                var c: Float = bone.c;
                var d: Float = bone.d;
                var r: Float = 0.0;
                var cos: Float = 0.0;
                var sin: Float = 0.0;
                if (tangents) {
                    r = positions[p - 1];
                } else {
                    if (spaces[i + 1] < spine.PathConstraint.epsilon) {
                        r = positions[p + 2];
                    } else {
                        r = Math.atan2(dy, dx);
                    }
                }
                var var3035: Float = Math.atan2(c, a);
                r -= var3035;
                if (tip) {
                    var var3036: Float;
                    var3036 = Math.cos(r);
                    cos = var3036;
                    var var3037: Float;
                    var3037 = Math.sin(r);
                    sin = var3037;
                    var boneData2: spine.BoneData;
                    boneData2 = bone.data;
                    length = bone.data.length;
                    boneX = x + (length * (cos * a - sin * c) - dx) * rotateMix;
                    boneY = y + (length * (sin * a + cos * c) - dy) * rotateMix;
                } else {
                    r += offsetRotation;
                }
                if (r > 3.1415927) {
                    r -= 6.2831854;
                } else {
                    if (r < -3.1415927) {
                        r += 6.2831854;
                    }
                }
                var var3059: Float = r * rotateMix;
                r = var3059;
                var var3060: Float = Math.cos(var3059);
                cos = var3060;
                var var3061: Float = Math.sin(r);
                sin = var3061;
                bone.a = cos * a - sin * c;
                bone.b = cos * b - sin * d;
                bone.c = sin * a + cos * c;
                bone.d = sin * b + cos * d;
            }
            bone.appliedValid = false;
            i++;
            p += 3;
        }
    }
}
