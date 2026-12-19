// This file has been completely decompiled.
package spine;

class Skeleton {
    public var data: spine.SkeletonData;
    public var bones: Array<spine.Bone>;
    public var slots: Array<spine.Slot>;
    public var drawOrder: Array<spine.Slot>;
    public var ikConstraints: Array<spine.IkConstraint>;
    public var transformConstraints: Array<spine.TransformConstraint>;
    public var pathConstraints: Array<spine.PathConstraint>;
    public var cache: Array<spine.Updatable>;
    public var cacheReset: Array<spine.Bone>;
    public var skin: spine.Skin;
    public var color: spine.support.graphics.Color;
    public var time: Float;
    public var flipX: Bool;
    public var flipY: Bool;
    public var x: Float;
    public var y: Float;

    public function new(data: spine.SkeletonData) {
        this.y = 0.0;
        this.x = 0.0;
        this.flipY = false;
        this.flipX = false;
        this.time = 0.0;
        this.cacheReset = ([] : Array<spine.Bone>);
        this.cache = ([] : Array<spine.Updatable>);
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        this.data = data;
        var bonesLength: Int = data.bones.length;
        this.bones = ([] : Array<spine.Bone>);
        var bone: spine.Bone;
        var parent: spine.Bone;
        for (boneData in data.bones) {
            bone = null;
            if (boneData.parent == null) {
                bone = new spine.Bone(boneData, this, null);
            } else {
                parent = this.bones[boneData.parent.index];
                bone = new spine.Bone(boneData, this, parent);
                parent.children.push(bone);
            }
            this.bones.push(bone);
        }
        var slotsLength: Int = data.slots.length;
        this.slots = ([] : Array<spine.Slot>);
        var slotsLength2: Int = data.slots.length;
        this.drawOrder = ([] : Array<spine.Slot>);
        for (slotData in data.slots) {
            bone = this.bones[slotData.boneData.index];
            var slot: spine.Slot;
            slot = new spine.Slot(slotData, bone);
            this.slots.push(slot);
            this.drawOrder.push(slot);
        }
        var ikConstraintsLength: Int = data.ikConstraints.length;
        this.ikConstraints = ([] : Array<spine.IkConstraint>);
        for (ikConstraintData in data.ikConstraints) {
            this.ikConstraints.push(new spine.IkConstraint(ikConstraintData, this));
        }
        var transformConstraintsLength: Int = data.transformConstraints.length;
        this.transformConstraints = ([] : Array<spine.TransformConstraint>);
        for (transformConstraintData in data.transformConstraints) {
            this.transformConstraints.push(new spine.TransformConstraint(transformConstraintData, this));
        }
        var pathConstraintsLength: Int = data.pathConstraints.length;
        this.pathConstraints = ([] : Array<spine.PathConstraint>);
        for (pathConstraintData in data.pathConstraints) {
            this.pathConstraints.push(new spine.PathConstraint(pathConstraintData, this));
        }
        this.color = new spine.support.graphics.Color(cast 1, cast 1, cast 1, cast 1);
        var cache2: Array<spine.Updatable> = this.cache;
        cache2.splice(0, cache2.length);
        var cacheReset2: Array<spine.Bone> = cast this.cacheReset;
        cacheReset2.splice(0, cacheReset2.length);
        var bones3: Array<spine.Bone> = cast this.bones;
        var var182: Int = 0;
        var length3: Int = bones3.length;
        while (var182 < length3) {
            var var19: spine.Bone = bones3[var182];
            var19.sorted = false;
            var182++;
        }
        var ikConstraints2: Array<spine.IkConstraint> = cast this.ikConstraints;
        var transformConstraints2: Array<spine.TransformConstraint> = cast this.transformConstraints;
        var pathConstraints2: Array<spine.PathConstraint> = cast this.pathConstraints;
        var length4: Int = ikConstraints2.length;
        var length5: Int = transformConstraints2.length;
        var length2: Int = pathConstraints2.length;
        var var190: Int = length4 + length5 + length2;
        while (true) {
            var var58: Int;
            var58 = 0;
            var var192: Int = 0;
            while (var192 < var190) {
                var var60: Int = 0;
                while (var60 < length4) {
                    var var193: spine.IkConstraint;
                    var193 = ikConstraints2[var60];
                    if (var193.data.order == var192) {
                        var target3: spine.Bone = var193.target;
                        if (!target3.sorted) {
                            var parent3: spine.Bone;
                            parent3 = target3.parent;
                            if (parent3 != null && !parent3.sorted) {
                                var parent4: spine.Bone;
                                parent4 = parent3.parent;
                                if (parent4 != null) {
                                    this.sortBone(parent4);
                                }
                                parent3.sorted = true;
                                this.cache.push(parent3);
                            }
                            target3.sorted = true;
                            this.cache.push(target3);
                        }
                        var bones4: Array<spine.Bone> = cast var193.bones;
                        var var211: spine.Bone;
                        if (bones4.length > 0) {
                            var211 = bones4[0];
                        } else {
                            var211 = null;
                        }
                        if (!var211.sorted) {
                            var parent5: spine.Bone;
                            parent5 = var211.parent;
                            if (parent5 != null && !parent5.sorted) {
                                var parent2: spine.Bone;
                                parent2 = parent5.parent;
                                if (parent2 != null) {
                                    this.sortBone(parent2);
                                }
                                parent5.sorted = true;
                                this.cache.push(parent5);
                            }
                            var211.sorted = true;
                            this.cache.push(var211);
                        }
                        if (bones4.length > 1) {
                            var var226: spine.Bone;
                            if (bones4.length == 0) {
                                var226 = null;
                            } else {
                                var226 = bones4[bones4.length - 1];
                            }
                            if (this.cache.indexOf(var226, null) == -1) {
                                this.cacheReset.push(var226);
                            }
                        }
                        this.cache.push(var193);
                        var children3: Array<spine.Bone> = cast var211.children;
                        var var241: Int = 0;
                        var length6: Int = children3.length;
                        while (var241 < length6) {
                            var var243: spine.Bone;
                            var243 = children3[var241];
                            if (var243.sorted) {
                                var children2: Array<spine.Bone>;
                                children2 = cast var243.children;
                                var var66: Int;
                                var66 = 0;
                                var length7: Int;
                                length7 = children2.length;
                                while (var66 < length7) {
                                    var var248: spine.Bone;
                                    var248 = children2[var66];
                                    if (var248.sorted) {
                                        this.sortReset(var248.children);
                                    }
                                    var248.sorted = false;
                                    var66++;
                                }
                            }
                            var243.sorted = false;
                            var241++;
                        }
                        var var256: spine.Bone;
                        if (bones4.length == 0) {
                            var256 = null;
                        } else {
                            var256 = bones4[bones4.length - 1];
                        }
                        var256.sorted = true;
                        var58 = 2;
                        break;
                    }
                    var60++;
                }
                if (var58 == 2) {
                    var58 = 0;
                    var192++;
                } else {
                    if (var58 >= 1) {
                        break;
                    }
                    var var269: Int = 0;
                    while (var269 < length5) {
                        var var271: spine.TransformConstraint;
                        var271 = transformConstraints2[var269];
                        if (var271.data.order == var192) {
                            var target4: spine.Bone;
                            target4 = var271.target;
                            if (!target4.sorted) {
                                var parent6: spine.Bone;
                                parent6 = target4.parent;
                                if (parent6 != null && !parent6.sorted) {
                                    var parent7: spine.Bone;
                                    parent7 = parent6.parent;
                                    if (parent7 != null) {
                                        this.sortBone(parent7);
                                    }
                                    parent6.sorted = true;
                                    this.cache.push(parent6);
                                }
                                target4.sorted = true;
                                this.cache.push(target4);
                            }
                            var bones5: Array<spine.Bone>;
                            bones5 = cast var271.bones;
                            var length8: Int;
                            length8 = bones5.length;
                            if (var271.data.local) {
                                var var290: Int;
                                var290 = 0;
                                while (var290 < length8) {
                                    var var291: spine.Bone;
                                    var291 = bones5[var290];
                                    var parent8: spine.Bone;
                                    parent8 = var291.parent;
                                    if (!parent8.sorted) {
                                        var parent9: spine.Bone;
                                        parent9 = parent8.parent;
                                        if (parent9 != null && !parent9.sorted) {
                                            var parent10: spine.Bone;
                                            parent10 = parent9.parent;
                                            if (parent10 != null) {
                                                this.sortBone(parent10);
                                            }
                                            parent9.sorted = true;
                                            this.cache.push(parent9);
                                        }
                                        parent8.sorted = true;
                                        this.cache.push(parent8);
                                    }
                                    if (this.cache.indexOf(var291, null) == -1) {
                                        this.cacheReset.push(var291);
                                    }
                                    var290++;
                                }
                            } else {
                                var var311: Int;
                                var311 = 0;
                                while (var311 < length8) {
                                    var var313: spine.Bone;
                                    var313 = bones5[var311];
                                    if (!var313.sorted) {
                                        var parent11: spine.Bone;
                                        parent11 = var313.parent;
                                        if (parent11 != null && !parent11.sorted) {
                                            var parent12: spine.Bone;
                                            parent12 = parent11.parent;
                                            if (parent12 != null) {
                                                this.sortBone(parent12);
                                            }
                                            parent11.sorted = true;
                                            this.cache.push(parent11);
                                        }
                                        var313.sorted = true;
                                        this.cache.push(var313);
                                    }
                                    var311++;
                                }
                            }
                            this.cache.push(var271);
                            var var328: Int;
                            var328 = 0;
                            while (var328 < length8) {
                                var children4: Array<spine.Bone>;
                                children4 = cast bones5[var328].children;
                                var var334: Int;
                                var334 = 0;
                                var length9: Int;
                                length9 = children4.length;
                                while (var334 < length9) {
                                    var var336: spine.Bone;
                                    var336 = children4[var334];
                                    if (var336.sorted) {
                                        var children5: Array<spine.Bone>;
                                        children5 = cast var336.children;
                                        var var341: Int;
                                        var341 = 0;
                                        var length10: Int;
                                        length10 = children5.length;
                                        while (var341 < length10) {
                                            var var343: spine.Bone;
                                            var343 = children5[var341];
                                            if (var343.sorted) {
                                                this.sortReset(var343.children);
                                            }
                                            var343.sorted = false;
                                            var341++;
                                        }
                                    }
                                    var336.sorted = false;
                                    var334++;
                                }
                                var328++;
                            }
                            var var350: Int;
                            var350 = 0;
                            while (var350 < length8) {
                                var var352: spine.Bone;
                                var352 = bones5[var350];
                                var352.sorted = true;
                                var350++;
                            }
                            var58 = 2;
                            break;
                        }
                        var269++;
                    }
                    if (var58 == 2) {
                        var58 = 0;
                        var192++;
                    } else {
                        if (var58 >= 1) {
                            break;
                        }
                        var var361: Int;
                        var361 = 0;
                        while (var361 < length2) {
                            var var363: spine.PathConstraint;
                            var363 = pathConstraints2[var361];
                            if (var363.data.order == var192) {
                                var target2: spine.Slot;
                                target2 = var363.target;
                                var dataIndex: Int;
                                dataIndex = target2.data.index;
                                var bone2: spine.Bone;
                                bone2 = target2.bone;
                                if (this.skin != null) {
                                    for (var76 in (this.skin.attachments : spine.support.utils.AttachmentMap.AttachmentMap).entries()) {
                                        if ((var76.key : spine.Skin.Key).slotIndex == dataIndex) {
                                            var value2: spine.attachments.Attachment;
                                            value2 = var76.value;
                                            if (Std.is(value2, spine.attachments.PathAttachment)) {
                                                var bones2: Array<Int>;
                                                bones2 = (cast value2 : spine.attachments.PathAttachment).bones;
                                                if (bones2 == null) {
                                                    if (!bone2.sorted) {
                                                        var parent13: spine.Bone;
                                                        parent13 = bone2.parent;
                                                        if (parent13 != null && !parent13.sorted) {
                                                            var parent14: spine.Bone;
                                                            parent14 = parent13.parent;
                                                            if (parent14 != null) {
                                                                this.sortBone(parent14);
                                                            }
                                                            parent13.sorted = true;
                                                            this.cache.push(parent13);
                                                        }
                                                        bone2.sorted = true;
                                                        this.cache.push(bone2);
                                                    }
                                                } else {
                                                    var bones6: Array<spine.Bone>;
                                                    bones6 = cast this.bones;
                                                    var var391: Int;
                                                    var391 = 0;
                                                    var length11: Int;
                                                    length11 = bones2.length;
                                                    while (var391 < length11) {
                                                        var var393: Int;
                                                        var393 = var391;
                                                        var391++;
                                                        var var398: Int;
                                                        var398 = bones2[var393] + var391;
                                                        for (var399 in var391...var398) {
                                                            var var406: spine.Bone;
                                                            var406 = bones6[bones2[var399]];
                                                            if (!var406.sorted) {
                                                                var parent15: spine.Bone;
                                                                parent15 = var406.parent;
                                                                if (parent15 != null && !parent15.sorted) {
                                                                    var parent16: spine.Bone;
                                                                    parent16 = parent15.parent;
                                                                    if (parent16 != null) {
                                                                        this.sortBone(parent16);
                                                                    }
                                                                    parent15.sorted = true;
                                                                    this.cache.push(parent15);
                                                                }
                                                                var406.sorted = true;
                                                                this.cache.push(var406);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                if (this.data.defaultSkin != null && this.data.defaultSkin != this.skin) {
                                    for (var429 in (this.data.defaultSkin.attachments : spine.support.utils.AttachmentMap.AttachmentMap).entries()) {
                                        if ((var429.key : spine.Skin.Key).slotIndex == dataIndex) {
                                            var value3: spine.attachments.Attachment;
                                            value3 = var429.value;
                                            if (Std.is(value3, spine.attachments.PathAttachment)) {
                                                var bones7: Array<Int>;
                                                bones7 = (cast value3 : spine.attachments.PathAttachment).bones;
                                                if (bones7 == null) {
                                                    if (!bone2.sorted) {
                                                        var parent17: spine.Bone;
                                                        parent17 = bone2.parent;
                                                        if (parent17 != null && !parent17.sorted) {
                                                            var parent18: spine.Bone;
                                                            parent18 = parent17.parent;
                                                            if (parent18 != null) {
                                                                this.sortBone(parent18);
                                                            }
                                                            parent17.sorted = true;
                                                            this.cache.push(parent17);
                                                        }
                                                        bone2.sorted = true;
                                                        this.cache.push(bone2);
                                                    }
                                                } else {
                                                    var bones8: Array<spine.Bone>;
                                                    bones8 = cast this.bones;
                                                    var var452: Int;
                                                    var452 = 0;
                                                    var length12: Int;
                                                    length12 = bones7.length;
                                                    while (var452 < length12) {
                                                        var var454: Int;
                                                        var454 = var452;
                                                        var452++;
                                                        var var461: Int;
                                                        var461 = bones7[var454] + var452;
                                                        for (var462 in var452...var461) {
                                                            var var469: spine.Bone;
                                                            var469 = bones8[bones7[var462]];
                                                            if (!var469.sorted) {
                                                                var parent19: spine.Bone;
                                                                parent19 = var469.parent;
                                                                if (parent19 != null && !parent19.sorted) {
                                                                    var parent20: spine.Bone;
                                                                    parent20 = parent19.parent;
                                                                    if (parent20 != null) {
                                                                        this.sortBone(parent20);
                                                                    }
                                                                    parent19.sorted = true;
                                                                    this.cache.push(parent19);
                                                                }
                                                                var469.sorted = true;
                                                                this.cache.push(var469);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                var var482: Int;
                                var482 = 0;
                                var skinsLength: Int;
                                skinsLength = this.data.skins.length;
                                while (var482 < skinsLength) {
                                    var var490: spine.Skin;
                                    var490 = this.data.skins[var482];
                                    for (var497 in (var490.attachments : spine.support.utils.AttachmentMap.AttachmentMap).entries()) {
                                        if ((var497.key : spine.Skin.Key).slotIndex == dataIndex) {
                                            var value4: spine.attachments.Attachment;
                                            value4 = var497.value;
                                            if (Std.is(value4, spine.attachments.PathAttachment)) {
                                                var bones9: Array<Int>;
                                                bones9 = (cast value4 : spine.attachments.PathAttachment).bones;
                                                if (bones9 == null) {
                                                    if (!bone2.sorted) {
                                                        var parent21: spine.Bone;
                                                        parent21 = bone2.parent;
                                                        if (parent21 != null && !parent21.sorted) {
                                                            var parent22: spine.Bone;
                                                            parent22 = parent21.parent;
                                                            if (parent22 != null) {
                                                                this.sortBone(parent22);
                                                            }
                                                            parent21.sorted = true;
                                                            this.cache.push(parent21);
                                                        }
                                                        bone2.sorted = true;
                                                        this.cache.push(bone2);
                                                    }
                                                } else {
                                                    var bones10: Array<spine.Bone>;
                                                    bones10 = cast this.bones;
                                                    var var520: Int;
                                                    var520 = 0;
                                                    var length13: Int;
                                                    length13 = bones9.length;
                                                    while (var520 < length13) {
                                                        var var522: Int;
                                                        var522 = var520;
                                                        var520++;
                                                        var var528: Int;
                                                        var528 = bones9[var522] + var520;
                                                        for (var529 in var520...var528) {
                                                            var var535: spine.Bone;
                                                            var535 = bones10[bones9[var529]];
                                                            if (!var535.sorted) {
                                                                var parent23: spine.Bone;
                                                                parent23 = var535.parent;
                                                                if (parent23 != null && !parent23.sorted) {
                                                                    var parent24: spine.Bone;
                                                                    parent24 = parent23.parent;
                                                                    if (parent24 != null) {
                                                                        this.sortBone(parent24);
                                                                    }
                                                                    parent23.sorted = true;
                                                                    this.cache.push(parent23);
                                                                }
                                                                var535.sorted = true;
                                                                this.cache.push(var535);
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    var482++;
                                }
                                var attachment2: spine.attachments.Attachment;
                                attachment2 = target2.attachment;
                                if (Std.is(attachment2, spine.attachments.PathAttachment) && Std.is(attachment2, spine.attachments.PathAttachment)) {
                                    var bones11: Array<Int>;
                                    bones11 = (cast attachment2 : spine.attachments.PathAttachment).bones;
                                    if (bones11 == null) {
                                        if (!bone2.sorted) {
                                            var parent25: spine.Bone;
                                            parent25 = bone2.parent;
                                            if (parent25 != null && !parent25.sorted) {
                                                var parent26: spine.Bone;
                                                parent26 = parent25.parent;
                                                if (parent26 != null) {
                                                    this.sortBone(parent26);
                                                }
                                                parent25.sorted = true;
                                                this.cache.push(parent25);
                                            }
                                            bone2.sorted = true;
                                            this.cache.push(bone2);
                                        }
                                    } else {
                                        var bones12: Array<spine.Bone>;
                                        bones12 = cast this.bones;
                                        var var566: Int;
                                        var566 = 0;
                                        var length14: Int;
                                        length14 = bones11.length;
                                        while (var566 < length14) {
                                            var var568: Int;
                                            var568 = var566;
                                            var566++;
                                            var var575: Int;
                                            var575 = bones11[var568] + var566;
                                            for (var576 in var566...var575) {
                                                var var583: spine.Bone;
                                                var583 = bones12[bones11[var576]];
                                                if (!var583.sorted) {
                                                    var parent27: spine.Bone;
                                                    parent27 = var583.parent;
                                                    if (parent27 != null && !parent27.sorted) {
                                                        var parent28: spine.Bone;
                                                        parent28 = parent27.parent;
                                                        if (parent28 != null) {
                                                            this.sortBone(parent28);
                                                        }
                                                        parent27.sorted = true;
                                                        this.cache.push(parent27);
                                                    }
                                                    var583.sorted = true;
                                                    this.cache.push(var583);
                                                }
                                            }
                                        }
                                    }
                                }
                                var bones13: Array<spine.Bone>;
                                bones13 = cast var363.bones;
                                var length15: Int;
                                length15 = bones13.length;
                                var var598: Int;
                                var598 = 0;
                                while (var598 < length15) {
                                    var var600: spine.Bone;
                                    var600 = bones13[var598];
                                    if (!var600.sorted) {
                                        var parent29: spine.Bone;
                                        parent29 = var600.parent;
                                        if (parent29 != null && !parent29.sorted) {
                                            var parent30: spine.Bone;
                                            parent30 = parent29.parent;
                                            if (parent30 != null) {
                                                this.sortBone(parent30);
                                            }
                                            parent29.sorted = true;
                                            this.cache.push(parent29);
                                        }
                                        var600.sorted = true;
                                        this.cache.push(var600);
                                    }
                                    var598++;
                                }
                                this.cache.push(var363);
                                var var615: Int;
                                var615 = 0;
                                while (var615 < length15) {
                                    var children6: Array<spine.Bone>;
                                    children6 = cast bones13[var615].children;
                                    var var621: Int;
                                    var621 = 0;
                                    var length16: Int;
                                    length16 = children6.length;
                                    while (var621 < length16) {
                                        var var623: spine.Bone;
                                        var623 = children6[var621];
                                        if (var623.sorted) {
                                            var children7: Array<spine.Bone>;
                                            children7 = cast var623.children;
                                            var var628: Int;
                                            var628 = 0;
                                            var length17: Int;
                                            length17 = children7.length;
                                            while (var628 < length17) {
                                                var var630: spine.Bone;
                                                var630 = children7[var628];
                                                if (var630.sorted) {
                                                    this.sortReset(var630.children);
                                                }
                                                var630.sorted = false;
                                                var628++;
                                            }
                                        }
                                        var623.sorted = false;
                                        var621++;
                                    }
                                    var615++;
                                }
                                var var637: Int;
                                var637 = 0;
                                while (var637 < length15) {
                                    var var639: spine.Bone;
                                    var639 = bones13[var637];
                                    var639.sorted = true;
                                    var637++;
                                }
                                var58 = 2;
                                break;
                            }
                            var361++;
                        }
                        if (var58 == 2) {
                            var58 = 0;
                            var192++;
                        } else {
                            if (var58 >= 1) {
                                break;
                            }
                            var192++;
                        }
                    }
                }
            }
            if (var58 == 0) {
                break;
            }
        }
        var var649: Int = 0;
        var length18: Int = bones3.length;
        while (var649 < length18) {
            var var652: spine.Bone;
            var652 = bones3[var649];
            if (!var652.sorted) {
                var parent31: spine.Bone = var652.parent;
                if (parent31 != null && !parent31.sorted) {
                    var parent32: spine.Bone;
                    parent32 = parent31.parent;
                    if (parent32 != null) {
                        this.sortBone(parent32);
                    }
                    parent31.sorted = true;
                    this.cache.push(parent31);
                }
                var652.sorted = true;
                this.cache.push(var652);
            }
            var649++;
        }
    }

    public function sortBone(bone: spine.Bone): Void {
        if (bone.sorted) {
            return;
        }
        var parent: spine.Bone = bone.parent;
        if (parent != null) {
            this.sortBone(parent);
        }
        bone.sorted = true;
        this.cache.push(bone);
    }

    public function sortReset(bones: Array<spine.Bone>): Void {
        var i: Int = 0;
        var n: Int = bones.length;
        while (i < n) {
            var bone: spine.Bone = bones[i];
            if (bone.sorted) {
                this.sortReset(bone.children);
            }
            bone.sorted = false;
            i++;
        }
    }

    public function getBones(): Array<spine.Bone> {
        return this.bones;
    }

    public function findBone(boneName: String): spine.Bone {
        if (boneName == null) {
            throw new spine.support.error.IllegalArgumentException("boneName cannot be null.");
        }
        var bones: Array<spine.Bone> = cast this.bones;
        var i: Int = 0;
        var n: Int = bones.length;
        while (i < n) {
            var bone: spine.Bone;
            bone = bones[i];
            if (bone.data.name == boneName) {
                return bone;
            }
            i++;
        }
        return null;
    }

    public function findSlot(slotName: String): spine.Slot {
        if (slotName == null) {
            throw new spine.support.error.IllegalArgumentException("slotName cannot be null.");
        }
        var slots: Array<spine.Slot> = cast this.slots;
        var i: Int = 0;
        var n: Int = slots.length;
        while (i < n) {
            var slot: spine.Slot;
            slot = slots[i];
            if (slot.data.name == slotName) {
                return slot;
            }
            i++;
        }
        return null;
    }

    public function getAttachment(slotIndex: Int, attachmentName: String): spine.attachments.Attachment {
        var var22: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var key2: spine.Skin.Key;
        var var26: Bool;
        var var24: spine.Skin.Key;
        var dataDefaultSkin: spine.Skin;
        var var94: spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>;
        var key3: spine.Skin.Key;
        var var99: Bool;
        var var100: spine.Skin.Key;
        if (attachmentName == null) {
            throw new spine.support.error.IllegalArgumentException("attachmentName cannot be null.");
        }
        if (this.skin != null) {
            var skin2: spine.Skin = this.skin;
            if (slotIndex < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
            var lookup2: spine.Skin.Key = skin2.lookup;
            if (attachmentName == null) {
                throw new spine.support.error.IllegalArgumentException("name cannot be null.");
            }
            lookup2.slotIndex = slotIndex;
            lookup2.name = attachmentName;
            var var8: Int = 0;
            for (var14 in 0...attachmentName.length) {
                var8 = (var8 << 5) - var8 + cast(attachmentName.charCodeAt(var14), Int);
            }
            lookup2.hashCode = Std.int(31 * (31 + var8) + slotIndex);
            var lookup3: spine.Skin.Key = skin2.lookup;
            var get2: Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = cast skin2.attachments.get(lookup3.hashCode);
            var attachment: spine.attachments.Attachment = null;
            if (get2 != null) {
                for (var22 in get2) {
                    key2 = var22.key;
                    if (lookup3 == null) {
                        var26 = false;
                    } else {
                        var24 = lookup3;
                        if (key2.slotIndex != var24.slotIndex) {
                            var26 = false;
                        } else {
                            var26 = key2.name == var24.name;
                        }
                    }
                    if (var26) {
                        attachment = var22.value;
                        break;
                    }
                }
            }
            if (attachment != null) {
                return attachment;
            }
        }
        if (this.data.defaultSkin != null) {
            dataDefaultSkin = this.data.defaultSkin;
            if (slotIndex < 0) {
                throw new spine.support.error.IllegalArgumentException("slotIndex must be >= 0.");
            }
        } else {
            return null;
        }
        var lookup4: spine.Skin.Key = dataDefaultSkin.lookup;
        if (attachmentName == null) {
            throw new spine.support.error.IllegalArgumentException("name cannot be null.");
        }
        lookup4.slotIndex = slotIndex;
        lookup4.name = attachmentName;
        var var66: Int = 0;
        for (var71 in 0...attachmentName.length) {
            var66 = (var66 << 5) - var66 + cast(attachmentName.charCodeAt(var71), Int);
        }
        lookup4.hashCode = Std.int(31 * (31 + var66) + slotIndex);
        var lookup5: spine.Skin.Key = dataDefaultSkin.lookup;
        var get3: Array<spine.support.utils.AttachmentMap.Entry<spine.Skin.Key, spine.attachments.Attachment>> = cast dataDefaultSkin.attachments.get(lookup5.hashCode);
        var var21: spine.attachments.Attachment = null;
        if (get3 != null) {
            for (var94 in get3) {
                key3 = var94.key;
                if (lookup5 == null) {
                    var99 = false;
                } else {
                    var100 = lookup5;
                    if (key3.slotIndex != var100.slotIndex) {
                        var99 = false;
                    } else {
                        var99 = key3.name == var100.name;
                    }
                }
                if (var99) {
                    var21 = var94.value;
                    break;
                }
            }
        }
        return var21;
    }
}
