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
        if (scale || lengthSpacing) {
            if (scale) {
                var lengths2: Array<Float> = this.lengths;
                var var111: Int = lengths2.length;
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
            var i = 0;
            var n: Int = spacesCount - 1;
            while (i < n) {
                var bone = bones[i];
                var boneData: spine.BoneData = bone.data;
                var setupLength: Float = boneData.length;
                if (setupLength < spine.PathConstraint.epsilon) {
                    if (scale) {
                        lengths[i] = 0.0;
                    }
                    spaces[++i] = 0.0;
                } else {
                    var boneA: Float = bone.a;
                    var x = setupLength * boneA;
                    var boneC: Float = bone.c;
                    var y = setupLength * boneC;
                    var length = Math.sqrt(x * x + y * y);
                    if (scale) {
                        lengths[i] = length;
                    }
                    spaces[++i] = (lengthSpacing ? setupLength + spacing : spacing) * length / setupLength;
                }
            }
        } else {
            var i = 1;
            while (i < spacesCount) {
                spaces[i] = spacing;
                i++;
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
        } var output = positions2; var world2:Array<Float> = null;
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
                var var169: Int = 0;
                while (var169 < spacesCount) {
                    spaces3[var169] *= var164;
                    var169++;
                }
            }
            var localWorld = this.world;
            var var175: Int = localWorld.length;
            if (var175 > 8) {
                (cast localWorld.splice(8, 8 - var175) : Array<Float>);
            } else {
                if (var175 < 8) {
                    while (var175 < 8) {
                        localWorld.push(0.0);
                        var175++;
                    }
                }
            } world2 = localWorld;
            var var186: Int = 0;
            var var187: Int = 0;
            var var57: Int = 0;
            while (var186 < spacesCount) {
                var var188: Float = spaces3[var186];
                var var192: Float = var146 + var188;
                var146 = var192;
                if (closed2) {
                    var var193: Float = var192 % var164;
                    var192 = var193;
                    if (var193 < 0.0) {
                        var192 = var193 + var164;
                    }
                    var57 = 0;
                } else {
                    if (var192 < 0.0) {
                        if (var161 != -2) {
                            var161 = -2;
                            var var202:Int = 4; var202 = (var202 >> 1) * 2;
                            var bone2: spine.Bone = target2.bone;
                            var boneSkeleton: spine.Skeleton = bone2.skeleton;
                            var attachmentVertices2: Array<Float> = target2.attachmentVertices;
                            var var63: Array<Float> = var44.vertices;
                            var bones3: Array<Int> = var44.bones;
                            if (bones3 == null) {
                                if (attachmentVertices2.length > 0) {
                                    var63 = attachmentVertices2;
                                }
                                var bone3: spine.Bone = target2.bone;
                                var worldX2: Float = bone3.worldX;
                                var worldY2: Float = bone3.worldY;
                                var a2: Float = bone3.a;
                                var b2: Float = bone3.b;
                                var c2: Float = bone3.c;
                                var d2: Float = bone3.d;
                                var var209: Int = 2;
                                var var210: Int = 0;
                                while (var210 < var202) {
                                    var var72: Float = var63[var209];
                                    var var73: Float = var63[var209 + 1];
                                    world2[var210] = var72 * a2 + var73 * b2 + worldX2;
                                    world2[var210 + 1] = var72 * c2 + var73 * d2 + worldY2;
                                    var209 += 2;
                                    var210 += 2;
                                }
                            } else {
                                var var239: Int = 0;
                                var var240: Int = 0;
                                var var241: Int = 0;
                                while (var241 < 2) {
                                    var var243: Int = bones3[var239];
                                    var239 += var243 + 1;
                                    var240 += var243;
                                    var241 += 2;
                                }
                                var bones2: Array<spine.Bone> = cast boneSkeleton.getBones();
                                if (attachmentVertices2.length == 0) {
                                    var var253: Int = 0;
                                    var var255: Int = var240 * 3;
                                    while (var253 < var202) {
                                        var var256: Float = 0.0;
                                        var var257: Float = 0.0;
                                        var var265: Int = bones3[var239++] + var239;
                                        while (var239 < var265) {
                                            var var271: spine.Bone = bones2[bones3[var239]];
                                            var var275: Float = var63[var255];
                                            var var282: Float = var63[var255 + 1];
                                            var var289: Float = var63[var255 + 2];
                                            var a3: Float = var271.a;
                                            var var294: Float = var275 * a3;
                                            var b3: Float = var271.b;
                                            var var297: Float = var294 + var282 * b3;
                                            var worldX3: Float = var271.worldX;
                                            var256 += (var297 + worldX3) * var289;
                                            var c3: Float = var271.c;
                                            var var303: Float = var275 * c3;
                                            var d3: Float = var271.d;
                                            var var306: Float = var303 + var282 * d3;
                                            var worldY3: Float = var271.worldY;
                                            var257 += (var306 + worldY3) * var289;
                                            var239++;
                                            var255 += 3;
                                        }
                                        world2[var253] = var256;
                                        world2[var253 + 1] = var257;
                                        var253 += 2;
                                    }
                                } else {
                                    var deform = attachmentVertices2; var var325: Int = 0;
                                    var var327: Int = var240 * 3;
                                    var var329: Int = var240 << 1;
                                    while (var325 < var202) {
                                        var var330: Float = 0.0;
                                        var var331: Float = 0.0;
                                        var var339: Int = bones3[var239++] + var239;
                                        while (var239 < var339) {
                                            var var345: spine.Bone = bones2[bones3[var239]];
                                            var var358: Float = var63[var327] + deform[var329];
                                            var var373: Float = var63[var327 + 1] + deform[var329 + 1];
                                            var var377: Float = var63[var327 + 2];
                                            var a4: Float = var345.a;
                                            var var382: Float = var358 * a4;
                                            var b4: Float = var345.b;
                                            var var385: Float = var382 + var373 * b4;
                                            var worldX4: Float = var345.worldX;
                                            var330 += (var385 + worldX4) * var377;
                                            var c4: Float = var345.c;
                                            var var391: Float = var358 * c4;
                                            var d4: Float = var345.d;
                                            var var394: Float = var391 + var373 * d4;
                                            var worldY4: Float = var345.worldY;
                                            var331 += (var394 + worldY4) * var377;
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
                        var var417: Float = world2[0];
                        var var423: Float = world2[1];
                        var frontDX = world2[2] - var417; var frontDY = world2[3] - var423; var var441 = Math.atan2(frontDY,frontDX);
                        output[var187] = var417 + var192 * ((Math.cos(var441)) : Float);
                        output[var187 + 1] = var423 + var192 * ((Math.sin(var441)) : Float);
                        output[var187 + 2] = var441;
                        var186++;
                        var187 += 3;
                        continue;
                    }
                    if (var164 < var192) {
                        if (var161 != -3) {
                            var161 = -3;
                            var var469: Int = worldVerticesLength2 - 6;
                            var var475:Int = 4; var475 = (var475 >> 1) * 2;
                            var bone4: spine.Bone = target2.bone;
                            var boneSkeleton2: spine.Skeleton = bone4.skeleton;
                            var attachmentVertices3: Array<Float> = target2.attachmentVertices;
                            var var479: Array<Float> = var44.vertices;
                            var bones4: Array<Int> = var44.bones;
                            if (bones4 == null) {
                                if (attachmentVertices3.length > 0) {
                                    var479 = attachmentVertices3;
                                }
                                var bone5: spine.Bone = target2.bone;
                                var worldX5: Float = bone5.worldX;
                                var worldY5: Float = bone5.worldY;
                                var a5: Float = bone5.a;
                                var b5: Float = bone5.b;
                                var c5: Float = bone5.c;
                                var d5: Float = bone5.d;
                                var var490: Int = var469;
                                var var491: Int = 0;
                                while (var491 < var475) {
                                    var var493: Float = var479[var490];
                                    var var500: Float = var479[var490 + 1];
                                    world2[var491] = var493 * a5 + var500 * b5 + worldX5;
                                    world2[var491 + 1] = var493 * c5 + var500 * d5 + worldY5;
                                    var490 += 2;
                                    var491 += 2;
                                }
                            } else {
                                var var526: Int = 0;
                                var var527: Int = 0;
                                var var528: Int = 0;
                                while (var528 < var469) {
                                    var var530: Int = bones4[var526];
                                    var526 += var530 + 1;
                                    var527 += var530;
                                    var528 += 2;
                                }
                                var bones5: Array<spine.Bone> = cast boneSkeleton2.getBones();
                                if (attachmentVertices3.length == 0) {
                                    var var543: Int = 0;
                                    var var545: Int = var527 * 3;
                                    while (var543 < var475) {
                                        var var546: Float = 0.0;
                                        var var547: Float = 0.0;
                                        var var555: Int = bones4[var526++] + var526;
                                        while (var526 < var555) {
                                            var var562: spine.Bone = bones5[bones4[var526]];
                                            var var566: Float = var479[var545];
                                            var var573: Float = var479[var545 + 1];
                                            var var580: Float = var479[var545 + 2];
                                            var a6: Float = var562.a;
                                            var var585: Float = var566 * a6;
                                            var b6: Float = var562.b;
                                            var var588: Float = var585 + var573 * b6;
                                            var worldX6: Float = var562.worldX;
                                            var546 += (var588 + worldX6) * var580;
                                            var c6: Float = var562.c;
                                            var var594: Float = var566 * c6;
                                            var d6: Float = var562.d;
                                            var var597: Float = var594 + var573 * d6;
                                            var worldY6: Float = var562.worldY;
                                            var547 += (var597 + worldY6) * var580;
                                            var526++;
                                            var545 += 3;
                                        }
                                        world2[var543] = var546;
                                        world2[var543 + 1] = var547;
                                        var543 += 2;
                                    }
                                } else {
                                    var deform = attachmentVertices3; var var617: Int = 0;
                                    var var619: Int = var527 * 3;
                                    var var621: Int = var527 << 1;
                                    while (var617 < var475) {
                                        var var622: Float = 0.0;
                                        var var623: Float = 0.0;
                                        var var631: Int = bones4[var526++] + var526;
                                        while (var526 < var631) {
                                            var var637: spine.Bone = bones5[bones4[var526]];
                                            var var650: Float = var479[var619] + deform[var621];
                                            var var665: Float = var479[var619 + 1] + deform[var621 + 1];
                                            var var669: Float = var479[var619 + 2];
                                            var a7: Float = var637.a;
                                            var var674: Float = var650 * a7;
                                            var b7: Float = var637.b;
                                            var var677: Float = var674 + var665 * b7;
                                            var worldX7: Float = var637.worldX;
                                            var622 += (var677 + worldX7) * var669;
                                            var c7: Float = var637.c;
                                            var var683: Float = var650 * c7;
                                            var d7: Float = var637.d;
                                            var var686: Float = var683 + var665 * d7;
                                            var worldY7: Float = var637.worldY;
                                            var623 += (var686 + worldY7) * var669;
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
                        var var707: Float = var192 - var164;
                        var var710: Float = world2[2];
                        var var716: Float = world2[3];
                        var rearDX = var710 - world2[0]; var rearDY = var716 - world2[1]; var var734 = Math.atan2(rearDY,rearDX);
                        output[var187] = var710 + var707 * ((Math.cos(var734)) : Float);
                        output[var187 + 1] = var716 + var707 * ((Math.sin(var734)) : Float);
                        output[var187 + 2] = var734;
                        var186++;
                        var187 += 3;
                        continue;
                    }
                }
                while (true) {
                    var var761: Float = lengths3[var57];
                    if (var761 < var192) {
                        var57++;
                        continue; }
                    if (var57 == 0) {
                        var192 /= var761;
                    } else {
                        var var770: Float = lengths3[var57 - 1];
                        var192 = (var192 - var770) / (var761 - var770);
                    }
                    break;
                }
                if (var57 != var161) {
                    var161 = var57;
                    if (closed2 && var57 == var162) {
                        var var778: Int = worldVerticesLength2 - 4;
                        var var784:Int = 4; var784 = (var784 >> 1) * 2;
                        var bone6: spine.Bone = target2.bone;
                        var boneSkeleton3: spine.Skeleton = bone6.skeleton;
                        var attachmentVertices4: Array<Float> = target2.attachmentVertices;
                        var var788: Array<Float> = var44.vertices;
                        var bones6: Array<Int> = var44.bones;
                        if (bones6 == null) {
                            if (attachmentVertices4.length > 0) {
                                var788 = attachmentVertices4;
                            }
                            var bone7: spine.Bone = target2.bone;
                            var worldX8: Float = bone7.worldX;
                            var worldY8: Float = bone7.worldY;
                            var a8: Float = bone7.a;
                            var b8: Float = bone7.b;
                            var c8: Float = bone7.c;
                            var d8: Float = bone7.d;
                            var var799: Int = var778;
                            var var800: Int = 0;
                            while (var800 < var784) {
                                var var802: Float = var788[var799];
                                var var809: Float = var788[var799 + 1];
                                world2[var800] = var802 * a8 + var809 * b8 + worldX8;
                                world2[var800 + 1] = var802 * c8 + var809 * d8 + worldY8;
                                var799 += 2;
                                var800 += 2;
                            }
                        } else {
                            var var835: Int = 0;
                            var var836: Int = 0;
                            var var837: Int = 0;
                            while (var837 < var778) {
                                var var839: Int = bones6[var835];
                                var835 += var839 + 1;
                                var836 += var839;
                                var837 += 2;
                            }
                            var bones7: Array<spine.Bone> = cast boneSkeleton3.getBones();
                            if (attachmentVertices4.length == 0) {
                                var var852: Int = 0;
                                var var854: Int = var836 * 3;
                                while (var852 < var784) {
                                    var var855: Float = 0.0;
                                    var var856: Float = 0.0;
                                    var var864: Int = bones6[var835++] + var835;
                                    while (var835 < var864) {
                                        var var871: spine.Bone = bones7[bones6[var835]];
                                        var var875: Float = var788[var854];
                                        var var882: Float = var788[var854 + 1];
                                        var var889: Float = var788[var854 + 2];
                                        var a9: Float = var871.a;
                                        var var894: Float = var875 * a9;
                                        var b9: Float = var871.b;
                                        var var897: Float = var894 + var882 * b9;
                                        var worldX9: Float = var871.worldX;
                                        var855 += (var897 + worldX9) * var889;
                                        var c9: Float = var871.c;
                                        var var903: Float = var875 * c9;
                                        var d9: Float = var871.d;
                                        var var906: Float = var903 + var882 * d9;
                                        var worldY9: Float = var871.worldY;
                                        var856 += (var906 + worldY9) * var889;
                                        var835++;
                                        var854 += 3;
                                    }
                                    world2[var852] = var855;
                                    world2[var852 + 1] = var856;
                                    var852 += 2;
                                }
                            } else {
                                var deform = attachmentVertices4; var var926: Int = 0;
                                var var928: Int = var836 * 3;
                                var var930: Int = var836 << 1;
                                while (var926 < var784) {
                                    var var931: Float = 0.0;
                                    var var932: Float = 0.0;
                                    var var940: Int = bones6[var835++] + var835;
                                    while (var835 < var940) {
                                        var var947: spine.Bone = bones7[bones6[var835]];
                                        var var960: Float = var788[var928] + deform[var930];
                                        var var975: Float = var788[var928 + 1] + deform[var930 + 1];
                                        var var979: Float = var788[var928 + 2];
                                        var a10: Float = var947.a;
                                        var var984: Float = var960 * a10;
                                        var b10: Float = var947.b;
                                        var var987: Float = var984 + var975 * b10;
                                        var worldX10: Float = var947.worldX;
                                        var931 += (var987 + worldX10) * var979;
                                        var c10: Float = var947.c;
                                        var var993: Float = var960 * c10;
                                        var d10: Float = var947.d;
                                        var var996: Float = var993 + var975 * d10;
                                        var worldY10: Float = var947.worldY;
                                        var932 += (var996 + worldY10) * var979;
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
                        var var1024:Int = 4; var1024 = 4 + (var1024 >> 1) * 2;
                        var bone8: spine.Bone = target2.bone;
                        var boneSkeleton4: spine.Skeleton = bone8.skeleton;
                        var attachmentVertices5: Array<Float> = target2.attachmentVertices;
                        var var1028: Array<Float> = var44.vertices;
                        var bones8: Array<Int> = var44.bones;
                        if (bones8 == null) {
                            if (attachmentVertices5.length > 0) {
                                var1028 = attachmentVertices5;
                            }
                            var bone9: spine.Bone = target2.bone;
                            var worldX11: Float = bone9.worldX;
                            var worldY11: Float = bone9.worldY;
                            var a11: Float = bone9.a;
                            var b11: Float = bone9.b;
                            var c11: Float = bone9.c;
                            var d11: Float = bone9.d;
                            var var1039: Int = 0;
                            var var1040: Int = 4;
                            while (var1040 < var1024) {
                                var var1042: Float = var1028[var1039];
                                var var1049: Float = var1028[var1039 + 1];
                                world2[var1040] = var1042 * a11 + var1049 * b11 + worldX11;
                                world2[var1040 + 1] = var1042 * c11 + var1049 * d11 + worldY11;
                                var1039 += 2;
                                var1040 += 2;
                            }
                        } else {
                            var var1075: Int = 0;
                            var var1076: Int = 0;
                            var var1077: Int = 0;
                            while (var1077 < 0) {
                                var var1080: Int = bones8[var1075];
                                var1075 += var1080 + 1;
                                var1076 += var1080;
                                var1077 += 2;
                            }
                            var bones9: Array<spine.Bone> = cast boneSkeleton4.getBones();
                            if (attachmentVertices5.length == 0) {
                                var var1093: Int = 4;
                                var var1095: Int = var1076 * 3;
                                while (var1093 < var1024) {
                                    var var1096: Float = 0.0;
                                    var var1097: Float = 0.0;
                                    var var1105: Int = bones8[var1075++] + var1075;
                                    while (var1075 < var1105) {
                                        var var1112: spine.Bone = bones9[bones8[var1075]];
                                        var var1116: Float = var1028[var1095];
                                        var var1123: Float = var1028[var1095 + 1];
                                        var var1130: Float = var1028[var1095 + 2];
                                        var a12: Float = var1112.a;
                                        var var1135: Float = var1116 * a12;
                                        var b12: Float = var1112.b;
                                        var var1138: Float = var1135 + var1123 * b12;
                                        var worldX12: Float = var1112.worldX;
                                        var1096 += (var1138 + worldX12) * var1130;
                                        var c12: Float = var1112.c;
                                        var var1144: Float = var1116 * c12;
                                        var d12: Float = var1112.d;
                                        var var1147: Float = var1144 + var1123 * d12;
                                        var worldY12: Float = var1112.worldY;
                                        var1097 += (var1147 + worldY12) * var1130;
                                        var1075++;
                                        var1095 += 3;
                                    }
                                    world2[var1093] = var1096;
                                    world2[var1093 + 1] = var1097;
                                    var1093 += 2;
                                }
                            } else {
                                var deform = attachmentVertices5; var var1167: Int = 4;
                                var var1169: Int = var1076 * 3;
                                var var1171: Int = var1076 << 1;
                                while (var1167 < var1024) {
                                    var var1172: Float = 0.0;
                                    var var1173: Float = 0.0;
                                    var var1181: Int = bones8[var1075++] + var1075;
                                    while (var1075 < var1181) {
                                        var var1188: spine.Bone = bones9[bones8[var1075]];
                                        var var1201: Float = var1028[var1169] + deform[var1171];
                                        var var1216: Float = var1028[var1169 + 1] + deform[var1171 + 1];
                                        var var1220: Float = var1028[var1169 + 2];
                                        var a13: Float = var1188.a;
                                        var var1225: Float = var1201 * a13;
                                        var b13: Float = var1188.b;
                                        var var1228: Float = var1225 + var1216 * b13;
                                        var worldX13: Float = var1188.worldX;
                                        var1172 += (var1228 + worldX13) * var1220;
                                        var c13: Float = var1188.c;
                                        var var1234: Float = var1201 * c13;
                                        var d13: Float = var1188.d;
                                        var var1237: Float = var1234 + var1216 * d13;
                                        var worldY13: Float = var1188.worldY;
                                        var1173 += (var1237 + worldY13) * var1220;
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
                        var var1261: Int = var57 * 6 + 2;
                        var var1267:Int = 8; var1267 = (var1267 >> 1) * 2;
                        var bone10: spine.Bone = target2.bone;
                        var boneSkeleton5: spine.Skeleton = bone10.skeleton;
                        var attachmentVertices6: Array<Float> = target2.attachmentVertices;
                        var var1271: Array<Float> = var44.vertices;
                        var bones10: Array<Int> = var44.bones;
                        if (bones10 == null) {
                            if (attachmentVertices6.length > 0) {
                                var1271 = attachmentVertices6;
                            }
                            var bone11: spine.Bone = target2.bone;
                            var worldX14: Float = bone11.worldX;
                            var worldY14: Float = bone11.worldY;
                            var a14: Float = bone11.a;
                            var b14: Float = bone11.b;
                            var c14: Float = bone11.c;
                            var d14: Float = bone11.d;
                            var var1282: Int = var1261;
                            var var1283: Int = 0;
                            while (var1283 < var1267) {
                                var var1285: Float = var1271[var1282];
                                var var1292: Float = var1271[var1282 + 1];
                                world2[var1283] = var1285 * a14 + var1292 * b14 + worldX14;
                                world2[var1283 + 1] = var1285 * c14 + var1292 * d14 + worldY14;
                                var1282 += 2;
                                var1283 += 2;
                            }
                        } else {
                            var var1318: Int = 0;
                            var var1319: Int = 0;
                            var var1320: Int = 0;
                            while (var1320 < var1261) {
                                var var1322: Int = bones10[var1318];
                                var1318 += var1322 + 1;
                                var1319 += var1322;
                                var1320 += 2;
                            }
                            var bones11: Array<spine.Bone> = cast boneSkeleton5.getBones();
                            if (attachmentVertices6.length == 0) {
                                var var1335: Int = 0;
                                var var1337: Int = var1319 * 3;
                                while (var1335 < var1267) {
                                    var var1338: Float = 0.0;
                                    var var1339: Float = 0.0;
                                    var var1347: Int = bones10[var1318++] + var1318;
                                    while (var1318 < var1347) {
                                        var var1354: spine.Bone = bones11[bones10[var1318]];
                                        var var1358: Float = var1271[var1337];
                                        var var1365: Float = var1271[var1337 + 1];
                                        var var1372: Float = var1271[var1337 + 2];
                                        var a15: Float = var1354.a;
                                        var var1377: Float = var1358 * a15;
                                        var b15: Float = var1354.b;
                                        var var1380: Float = var1377 + var1365 * b15;
                                        var worldX15: Float = var1354.worldX;
                                        var1338 += (var1380 + worldX15) * var1372;
                                        var c15: Float = var1354.c;
                                        var var1386: Float = var1358 * c15;
                                        var d15: Float = var1354.d;
                                        var var1389: Float = var1386 + var1365 * d15;
                                        var worldY15: Float = var1354.worldY;
                                        var1339 += (var1389 + worldY15) * var1372;
                                        var1318++;
                                        var1337 += 3;
                                    }
                                    world2[var1335] = var1338;
                                    world2[var1335 + 1] = var1339;
                                    var1335 += 2;
                                }
                            } else {
                                var deform = attachmentVertices6; var var1409: Int = 0;
                                var var1411: Int = var1319 * 3;
                                var var1413: Int = var1319 << 1;
                                while (var1409 < var1267) {
                                    var var1414: Float = 0.0;
                                    var var1415: Float = 0.0;
                                    var var1423: Int = bones10[var1318++] + var1318;
                                    while (var1318 < var1423) {
                                        var var1430: spine.Bone = bones11[bones10[var1318]];
                                        var var1443: Float = var1271[var1411] + deform[var1413];
                                        var var1458: Float = var1271[var1411 + 1] + deform[var1413 + 1];
                                        var var1462: Float = var1271[var1411 + 2];
                                        var a16: Float = var1430.a;
                                        var var1467: Float = var1443 * a16;
                                        var b16: Float = var1430.b;
                                        var var1470: Float = var1467 + var1458 * b16;
                                        var worldX16: Float = var1430.worldX;
                                        var1414 += (var1470 + worldX16) * var1462;
                                        var c16: Float = var1430.c;
                                        var var1476: Float = var1443 * c16;
                                        var d16: Float = var1430.d;
                                        var var1479: Float = var1476 + var1458 * d16;
                                        var worldY16: Float = var1430.worldY;
                                        var1415 += (var1479 + worldY16) * var1462;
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
                var var1500: Float = var192;
                var var1503: Float = world2[0];
                var var1509: Float = world2[1];
                var var1515: Float = world2[2];
                var var1521: Float = world2[3];
                var var1527: Float = world2[4];
                var var1533: Float = world2[5];
                var var1540: Bool = tangents || var186 > 0 && var188 < spine.PathConstraint.epsilon;
                if (var192 < spine.PathConstraint.epsilon || Math.isNaN(var192)) {
                    var1500 = spine.PathConstraint.epsilon;
                }
                var var1545: Float = var1500 * var1500;
                var var1546 = var1545 * var1500;
                var var1548: Float = 1.0 - var1500;
                var var76 = var1548 * var1548;
                var var84 = var76 * var1548;
                var var85: Float = var1548 * var1500;
                var var86 = var85 * 3.0;
                var var1549: Float = var1548 * var86;
                var var88: Float = var86 * var1500;
                var var1560: Float = var1503 * var84 + var1515 * var1549 + var1527 * var88 + world2[6] * var1546;
                var var1572: Float = var1509 * var84 + var1521 * var1549 + var1533 * var88 + world2[7] * var1546;
                output[var187] = var1560;
                output[var187 + 1] = var1572;
                if (var1540) {
                    output[var187 + 2] = ((Math.atan2(var1572 - (var1509 * var76 + var1521 * var85 * 2.0 + var1533 * var1545), var1560 - (var1503 * var76 + var1515 * var85 * 2.0 + var1527 * var1545))) : Float);
                }
                var186++;
                var187 += 3;
            }
            positions = output;
        } else {
            var var1606: Int;
            var var1614: Array<Float>;
            if (closed2) {
                var1606 = worldVerticesLength2 + 2;
                var world3: Array<Float> = this.world;
                var var1608: Int = world3.length;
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
                var var1621:Int = var1606 - 4; var1621 = (var1621 >> 1) * 2;
                var boneSkeleton6: spine.Skeleton = target2.bone.skeleton;
                var attachmentVertices7: Array<Float> = target2.attachmentVertices;
                var var1625: Array<Float> = var44.vertices;
                var bones12: Array<Int> = var44.bones;
                if (bones12 == null) {
                    if (attachmentVertices7.length > 0) {
                        var1625 = attachmentVertices7;
                    }
                    var bone12: spine.Bone = target2.bone;
                    var worldX17: Float = bone12.worldX;
                    var worldY17: Float = bone12.worldY;
                    var a17: Float = bone12.a;
                    var b17: Float = bone12.b;
                    var c17: Float = bone12.c;
                    var d17: Float = bone12.d;
                    var var1636: Int = 2;
                    var var1637: Int = 0;
                    while (var1637 < var1621) {
                        var var1639: Float = var1625[var1636];
                        var var1646: Float = var1625[var1636 + 1];
                        world3[var1637] = var1639 * a17 + var1646 * b17 + worldX17;
                        world3[var1637 + 1] = var1639 * c17 + var1646 * d17 + worldY17;
                        var1636 += 2;
                        var1637 += 2;
                    }
                } else {
                    var var1672: Int = 0;
                    var var1673: Int = 0;
                    var var1674: Int = 0;
                    while (var1674 < 2) {
                        var var1677: Int = bones12[var1672];
                        var1672 += var1677 + 1;
                        var1673 += var1677;
                        var1674 += 2;
                    }
                    var bones13: Array<spine.Bone> = cast boneSkeleton6.getBones();
                    if (attachmentVertices7.length == 0) {
                        var var1690: Int = 0;
                        var var1692: Int = var1673 * 3;
                        while (var1690 < var1621) {
                            var var1693: Float = 0.0;
                            var var1694: Float = 0.0;
                            var var1702: Int = bones12[var1672++] + var1672;
                            while (var1672 < var1702) {
                                var var1709: spine.Bone = bones13[bones12[var1672]];
                                var var1713: Float = var1625[var1692];
                                var var1720: Float = var1625[var1692 + 1];
                                var var1727: Float = var1625[var1692 + 2];
                                var a18: Float = var1709.a;
                                var var1732: Float = var1713 * a18;
                                var b18: Float = var1709.b;
                                var var1735: Float = var1732 + var1720 * b18;
                                var worldX18: Float = var1709.worldX;
                                var1693 += (var1735 + worldX18) * var1727;
                                var c18: Float = var1709.c;
                                var var1741: Float = var1713 * c18;
                                var d18: Float = var1709.d;
                                var var1744: Float = var1741 + var1720 * d18;
                                var worldY18: Float = var1709.worldY;
                                var1694 += (var1744 + worldY18) * var1727;
                                var1672++;
                                var1692 += 3;
                            }
                            world3[var1690] = var1693;
                            world3[var1690 + 1] = var1694;
                            var1690 += 2;
                        }
                    } else {
                        var deform = attachmentVertices7; var var1764: Int = 0;
                        var var1766: Int = var1673 * 3;
                        var var1768: Int = var1673 << 1;
                        while (var1764 < var1621) {
                            var var1769: Float = 0.0;
                            var var1770: Float = 0.0;
                            var var1778: Int = bones12[var1672++] + var1672;
                            while (var1672 < var1778) {
                                var var1785: spine.Bone = bones13[bones12[var1672]];
                                var var1798: Float = var1625[var1766] + deform[var1768];
                                var var1813: Float = var1625[var1766 + 1] + deform[var1768 + 1];
                                var var1817: Float = var1625[var1766 + 2];
                                var a19: Float = var1785.a;
                                var var1822: Float = var1798 * a19;
                                var b19: Float = var1785.b;
                                var var1825: Float = var1822 + var1813 * b19;
                                var worldX19: Float = var1785.worldX;
                                var1769 += (var1825 + worldX19) * var1817;
                                var c19: Float = var1785.c;
                                var var1831: Float = var1798 * c19;
                                var d19: Float = var1785.d;
                                var var1834: Float = var1831 + var1813 * d19;
                                var worldY19: Float = var1785.worldY;
                                var1770 += (var1834 + worldY19) * var1817;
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
                var var1863:Int = 2;
                var var1857 = var1606 - 4; var1863 = var1857 + (var1863 >> 1) * 2;
                var boneSkeleton7: spine.Skeleton = target2.bone.skeleton;
                var attachmentVertices8: Array<Float> = target2.attachmentVertices;
                var var1867: Array<Float> = var44.vertices;
                var bones14: Array<Int> = var44.bones;
                if (bones14 == null) {
                    if (attachmentVertices8.length > 0) {
                        var1867 = attachmentVertices8;
                    }
                    var bone13: spine.Bone = target2.bone;
                    var worldX20: Float = bone13.worldX;
                    var worldY20: Float = bone13.worldY;
                    var a20: Float = bone13.a;
                    var b20: Float = bone13.b;
                    var c20: Float = bone13.c;
                    var d20: Float = bone13.d;
                    var var1878: Int = 0;
                    var var1879: Int = var1857;
                    while (var1879 < var1863) {
                        var var1881: Float = var1867[var1878];
                        var var1888: Float = var1867[var1878 + 1];
                        world3[var1879] = var1881 * a20 + var1888 * b20 + worldX20;
                        world3[var1879 + 1] = var1881 * c20 + var1888 * d20 + worldY20;
                        var1878 += 2;
                        var1879 += 2;
                    }
                } else {
                    var var1914: Int = 0;
                    var var1915: Int = 0;
                    var var1916: Int = 0;
                    while (var1916 < 0) {
                        var var1919: Int = bones14[var1914];
                        var1914 += var1919 + 1;
                        var1915 += var1919;
                        var1916 += 2;
                    }
                    var bones15: Array<spine.Bone> = cast boneSkeleton7.getBones();
                    if (attachmentVertices8.length == 0) {
                        var var1932: Int = var1857;
                        var var1934: Int = var1915 * 3;
                        while (var1932 < var1863) {
                            var var1935: Float = 0.0;
                            var var1936: Float = 0.0;
                            var var1944: Int = bones14[var1914++] + var1914;
                            while (var1914 < var1944) {
                                var var1951: spine.Bone = bones15[bones14[var1914]];
                                var var1955: Float = var1867[var1934];
                                var var1962: Float = var1867[var1934 + 1];
                                var var1969: Float = var1867[var1934 + 2];
                                var a21: Float = var1951.a;
                                var var1974: Float = var1955 * a21;
                                var b21: Float = var1951.b;
                                var var1977: Float = var1974 + var1962 * b21;
                                var worldX21: Float = var1951.worldX;
                                var1935 += (var1977 + worldX21) * var1969;
                                var c21: Float = var1951.c;
                                var var1983: Float = var1955 * c21;
                                var d21: Float = var1951.d;
                                var var1986: Float = var1983 + var1962 * d21;
                                var worldY21: Float = var1951.worldY;
                                var1936 += (var1986 + worldY21) * var1969;
                                var1914++;
                                var1934 += 3;
                            }
                            world3[var1932] = var1935;
                            world3[var1932 + 1] = var1936;
                            var1932 += 2;
                        }
                    } else {
                        var var2006: Int = var1857;
                        var deform = attachmentVertices8; var var2008: Int = var1915 * 3;
                        var var2010: Int = var1915 << 1;
                        while (var2006 < var1863) {
                            var var2011: Float = 0.0;
                            var var2012: Float = 0.0;
                            var var2020: Int = bones14[var1914++] + var1914;
                            while (var1914 < var2020) {
                                var var2027: spine.Bone = bones15[bones14[var1914]];
                                var var2040: Float = var1867[var2008] + deform[var2010];
                                var var2055: Float = var1867[var2008 + 1] + deform[var2010 + 1];
                                var var2059: Float = var1867[var2008 + 2];
                                var a22: Float = var2027.a;
                                var var2064: Float = var2040 * a22;
                                var b22: Float = var2027.b;
                                var var2067: Float = var2064 + var2055 * b22;
                                var worldX22: Float = var2027.worldX;
                                var2011 += (var2067 + worldX22) * var2059;
                                var c22: Float = var2027.c;
                                var var2073: Float = var2040 * c22;
                                var d22: Float = var2027.d;
                                var var2076: Float = var2073 + var2055 * d22;
                                var worldY22: Float = var2027.worldY;
                                var2012 += (var2076 + worldY22) * var2059;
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
                var world4: Array<Float> = this.world;
                var var2124: Int = world4.length;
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
                var var2134:Int = var1606; var2134 = (var2134 >> 1) * 2;
                var boneSkeleton8: spine.Skeleton = target2.bone.skeleton;
                var attachmentVertices9: Array<Float> = target2.attachmentVertices;
                var var2138: Array<Float> = var44.vertices;
                var bones16: Array<Int> = var44.bones;
                if (bones16 == null) {
                    if (attachmentVertices9.length > 0) {
                        var2138 = attachmentVertices9;
                    }
                    var bone14: spine.Bone = target2.bone;
                    var worldX23: Float = bone14.worldX;
                    var worldY23: Float = bone14.worldY;
                    var a23: Float = bone14.a;
                    var b23: Float = bone14.b;
                    var c23: Float = bone14.c;
                    var d23: Float = bone14.d;
                    var var2149: Int = 2;
                    var var2150: Int = 0;
                    while (var2150 < var2134) {
                        var var2152: Float = var2138[var2149];
                        var var2159: Float = var2138[var2149 + 1];
                        world4[var2150] = var2152 * a23 + var2159 * b23 + worldX23;
                        world4[var2150 + 1] = var2152 * c23 + var2159 * d23 + worldY23;
                        var2149 += 2;
                        var2150 += 2;
                    }
                } else {
                    var var2185: Int = 0;
                    var var2186: Int = 0;
                    var var2187: Int = 0;
                    while (var2187 < 2) {
                        var var2190: Int = bones16[var2185];
                        var2185 += var2190 + 1;
                        var2186 += var2190;
                        var2187 += 2;
                    }
                    var bones17: Array<spine.Bone> = cast boneSkeleton8.getBones();
                    if (attachmentVertices9.length == 0) {
                        var var2203: Int = 0;
                        var var2205: Int = var2186 * 3;
                        while (var2203 < var2134) {
                            var var2206: Float = 0.0;
                            var var2207: Float = 0.0;
                            var var2215: Int = bones16[var2185++] + var2185;
                            while (var2185 < var2215) {
                                var var2222: spine.Bone = bones17[bones16[var2185]];
                                var var2226: Float = var2138[var2205];
                                var var2233: Float = var2138[var2205 + 1];
                                var var2240: Float = var2138[var2205 + 2];
                                var a24: Float = var2222.a;
                                var var2245: Float = var2226 * a24;
                                var b24: Float = var2222.b;
                                var var2248: Float = var2245 + var2233 * b24;
                                var worldX24: Float = var2222.worldX;
                                var2206 += (var2248 + worldX24) * var2240;
                                var c24: Float = var2222.c;
                                var var2254: Float = var2226 * c24;
                                var d24: Float = var2222.d;
                                var var2257: Float = var2254 + var2233 * d24;
                                var worldY24: Float = var2222.worldY;
                                var2207 += (var2257 + worldY24) * var2240;
                                var2185++;
                                var2205 += 3;
                            }
                            world4[var2203] = var2206;
                            world4[var2203 + 1] = var2207;
                            var2203 += 2;
                        }
                    } else {
                        var deform = attachmentVertices9; var var2277: Int = 0;
                        var var2279: Int = var2186 * 3;
                        var var2281: Int = var2186 << 1;
                        while (var2277 < var2134) {
                            var var2282: Float = 0.0;
                            var var2283: Float = 0.0;
                            var var2291: Int = bones16[var2185++] + var2185;
                            while (var2185 < var2291) {
                                var var2298: spine.Bone = bones17[bones16[var2185]];
                                var var2311: Float = var2138[var2279] + deform[var2281];
                                var var2326: Float = var2138[var2279 + 1] + deform[var2281 + 1];
                                var var2330: Float = var2138[var2279 + 2];
                                var a25: Float = var2298.a;
                                var var2335: Float = var2311 * a25;
                                var b25: Float = var2298.b;
                                var var2338: Float = var2335 + var2326 * b25;
                                var worldX25: Float = var2298.worldX;
                                var2282 += (var2338 + worldX25) * var2330;
                                var c25: Float = var2298.c;
                                var var2344: Float = var2311 * c25;
                                var d25: Float = var2298.d;
                                var var2347: Float = var2344 + var2326 * d25;
                                var worldY25: Float = var2298.worldY;
                                var2283 += (var2347 + worldY25) * var2330;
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
            var var2394: Float = 0.0; var accX:Float = 0.0; var accY:Float = 0.0; var jerkX:Float = 0.0; var jerkY:Float = 0.0; var ddx:Float = 0.0; var ddy:Float = 0.0; var stepX:Float = 0.0; var stepY:Float = 0.0;
            var var2403: Int = 0;
            var var2404: Int = 2;
            while (var2403 < var160) {
                var2389 = var1614[var2404];
                var2390 = var1614[var2404 + 1];
                var2391 = var1614[var2404 + 2];
                var2392 = var1614[var2404 + 3];
                var2393 = var1614[var2404 + 4];
                var2394 = var1614[var2404 + 5];
                accX = (var2379 - var2389 * 2.0 + var2391) * 0.1875;
                accY = (var2385 - var2390 * 2.0 + var2392) * 0.1875;
                jerkX = ((var2389 - var2391) * 3.0 - var2379 + var2393) * 0.09375;
                jerkY = ((var2390 - var2392) * 3.0 - var2385 + var2394) * 0.09375;
                ddx = accX * 2.0 + jerkX;
                ddy = accY * 2.0 + jerkY;
                stepX = (var2389 - var2379) * 0.75 + accX + jerkX * 0.16666667;
                stepY = (var2390 - var2385) * 0.75 + accY + jerkY * 0.16666667;
                var2376 += Math.sqrt(stepX * stepX + stepY * stepY);
                stepX += ddx; stepY += ddy; ddx += jerkX; ddy += jerkY;
                var2376 += Math.sqrt(stepX * stepX + stepY * stepY);
                stepX += ddx; stepY += ddy;
                var2376 += Math.sqrt(stepX * stepX + stepY * stepY);
                stepX += ddx + jerkX; stepY += ddy + jerkY;
                var2376 += Math.sqrt(stepX * stepX + stepY * stepY);
                curves2[var2403] = var2376;
                var2379 = var2393;
                var2385 = var2394;
                var2403++;
                var2404 += 6;
            }
            if (var21) {
                var146 *= var2376;
            }
            if (var45) {
                var var2547: Int = 0;
                while (var2547 < spacesCount) {
                    spaces3[var2547] *= var2376;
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
                var var2561: Float = spaces3[var2556];
                var var2565: Float = var146 + var2561;
                var146 = var2565;
                if (closed2) {
                    var var2566: Float = var2565 % var2376;
                    var2565 = var2566;
                    if (var2566 < 0.0) {
                        var2565 = var2566 + var2376;
                    }
                    var2558 = 0;
                } else {
                    if (var2565 < 0.0) {
                        var var2573: Float = var1614[0];
                        var var2579: Float = var1614[1];
                        var startDX = var1614[2] - var2573; var startDY = var1614[3] - var2579; var var2597 = Math.atan2(startDY,startDX);
                        output[var2557] = var2573 + var2565 * ((Math.cos(var2597)) : Float);
                        output[var2557 + 1] = var2579 + var2565 * ((Math.sin(var2597)) : Float);
                        output[var2557 + 2] = var2597;
                        var2556++;
                        var2557 += 3;
                        continue;
                    }
                    if (var2376 < var2565) {
                        var var2620: Float = var2565 - var2376;
                        var var2622: Int = var1606 - 4;
                        var var2626 = var1614[var2622 + 2];
                        var var2633: Float = var1614[var2622 + 3];
                        var tailDX = var2626 - var1614[var2622]; var tailDY = var2633 - var1614[var2622 + 1]; var var2651 = Math.atan2(tailDY, tailDX);
                        output[var2557] = var2626 + var2620 * ((Math.cos(var2651)) : Float);
                        output[var2557 + 1] = var2633 + var2620 * ((Math.sin(var2651)) : Float);
                        output[var2557 + 2] = var2651;
                        var2556++;
                        var2557 += 3;
                        continue;
                    }
                }
                while (true) {
                    var var2677: Float = curves2[var2558];
                    if (var2677 < var2565) {
                        var2558++;
                        continue; }
                    if (var2558 == 0) {
                        var2565 /= var2677;
                    } else {
                        var var2686: Float = curves2[var2558 - 1];
                        var2565 = (var2565 - var2686) / (var2677 - var2686);
                    }
                    break;
                }
                if (var2558 != var161) {
                    var161 = var2558;
                    var var2694: Int = var2558 * 6;
                    var2379 = var1614[var2694];
                    var2385 = var1614[var2694 + 1];
                    var2389 = var1614[var2694 + 2];
                    var2390 = var1614[var2694 + 3];
                    var2391 = var1614[var2694 + 4];
                    var2392 = var1614[var2694 + 5];
                    var2393 = var1614[var2694 + 6];
                    var var2745: Float = var1614[var2694 + 7];
                    var2394 = var2745;
                    accX = (var2379 - var2389 * 2.0 + var2391) * 0.03;
                    accY = (var2385 - var2390 * 2.0 + var2392) * 0.03;
                    jerkX = ((var2389 - var2391) * 3.0 - var2379 + var2393) * 0.006;
                    jerkY = ((var2390 - var2392) * 3.0 - var2385 + var2394) * 0.006;
                    ddx = accX * 2.0 + jerkX;
                    ddy = accY * 2.0 + jerkY;
                    stepX = (var2389 - var2379) * 0.3 + accX + jerkX * 0.16666667;
                    stepY = (var2390 - var2385) * 0.3 + accY + jerkY * 0.16666667;
                    var2555 = Math.sqrt(stepX * stepX + stepY * stepY);
                    segments2[0] = var2555;
                    var segmentIndex = 1;
                    while (segmentIndex < 8) {
                        stepX += ddx; stepY += ddy;
                        ddx += jerkX; ddy += jerkY;
                        var2555 += Math.sqrt(stepX * stepX + stepY * stepY);
                        segments2[segmentIndex] = var2555;
                        segmentIndex++;
                    }
                    stepX += ddx; stepY += ddy;
                    var2555 += Math.sqrt(stepX * stepX + stepY * stepY);
                    segments2[8] = var2555;
                    stepX += ddx + jerkX; stepY += ddy + jerkY;
                    var2555 += Math.sqrt(stepX * stepX + stepY * stepY);
                    segments2[9] = var2555;
                    var2559 = 0;
                }
                var2565 *= var2555;
                while (true) {
                    var var2865: Float = segments2[var2559];
                    if (var2865 < var2565) {
                        var2559++;
                        continue; }
                    if (var2559 == 0) {
                        var2565 /= var2865;
                    } else {
                        var var2874: Float = segments2[var2559 - 1];
                        var2565 = var2559 + (var2565 - var2874) / (var2865 - var2874);
                    }
                    break;
                }
                var var2884: Float = var2565 * 0.1;
                var var2888: Bool = tangents || var2556 > 0 && var2561 < spine.PathConstraint.epsilon;
                if (var2884 < spine.PathConstraint.epsilon || Math.isNaN(var2884)) {
                    var2884 = spine.PathConstraint.epsilon;
                }
                var var2894: Float = var2884 * var2884;
                var var2895 = var2894 * var2884;
                var var2897: Float = 1.0 - var2884;
                var var2898 = var2897 * var2897;
                var var2899 = var2898 * var2897;
                var var2900: Float = var2897 * var2884;
                var var2902 = var2900 * 3.0;
                var var2903: Float = var2897 * var2902; var weighted = var2902 * var2884;
                var var2908: Float = var2379 * var2899 + var2389 * var2903 + var2391 * weighted + var2393 * var2895;
                var var2914: Float = var2385 * var2899 + var2390 * var2903 + var2392 * weighted + var2394 * var2895;
                output[var2557] = var2908;
                output[var2557 + 1] = var2914;
                if (var2888) {
                    output[var2557 + 2] = ((Math.atan2(var2914 - (var2385 * var2898 + var2390 * var2900 * 2.0 + var2392 * var2894), var2908 - (var2379 * var2898 + var2389 * var2900 * 2.0 + var2391 * var2894))) : Float);
                }
                var2556++;
                var2557 += 3;
            }
            positions = output;
        }
        var boneX = positions[0];
        var boneY = positions[1];
        var offsetRotation: Float = data.offsetRotation;
        var tip = false;
        if (offsetRotation == 0.0) {
            tip = rotateMode == 1;
        } else {
            tip = false;
            var p1: spine.Bone = this.target.bone;
            offsetRotation *= (((p1.a * p1.d - p1.b * p1.c > 0.0 ? spine.utils.SpineUtils.degRad : -spine.utils.SpineUtils.degRad)) : Float);
        }
        var i = 0;
        var p: Int = 3;
        while (i < boneCount) {
            var bone = bones[i];
            var boneWorldX: Float = bone.worldX;
            var boneWorldX2: Float = bone.worldX;
            bone.worldX = boneWorldX + (((boneX - boneWorldX) * translateMix) : Float);
            var boneWorldY: Float = bone.worldY;
            var boneWorldY2: Float = bone.worldY;
            bone.worldY = boneWorldY + (((boneY - boneWorldY) * translateMix) : Float);
            var x = positions[p];
            var y = positions[p + 1];
            var dx: Float = x - boneX;
            var dy: Float = y - boneY;
            if (scale) {
                var length = lengths[i];
                if (length >= spine.PathConstraint.epsilon) {
                    var s: Float = (((Math.sqrt(dx * dx + dy * dy)) : Float) / length - 1.0) * rotateMix + 1.0;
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
                var cos: Float = 0.0;
                var sin: Float = 0.0;
                var r: Float = 0.0;
                if (tangents) {
                    r = positions[p - 1];
                } else {
                    if (spaces[i + 1] < spine.PathConstraint.epsilon) {
                        r = positions[p + 2];
                    } else {
                        r = Math.atan2(dy, dx);
                    }
                }
                r -= ((Math.atan2(c, a)) : Float);
                if (tip) {
                    cos = ((Math.cos(r)) : Float);
                    sin = ((Math.sin(r)) : Float);
                    var length = bone.data.length;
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
                r *= rotateMix;
                cos = ((Math.cos(r)) : Float);
                sin = ((Math.sin(r)) : Float);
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
