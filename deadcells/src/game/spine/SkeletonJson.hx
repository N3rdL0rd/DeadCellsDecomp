// This file has been completely decompiled.
package spine;

class SkeletonJson {
    public var attachmentLoader: spine.attachments.AttachmentLoader;
    public var scale: Float;
    public var linkedMeshes: Array<spine.SkeletonJson.LinkedMesh>;

    public function new(attachmentLoader: spine.attachments.AttachmentLoader) {
        this.linkedMeshes = ([] : Array<spine.SkeletonJson.LinkedMesh>);
        this.scale = 1.0;
        if (attachmentLoader == null) {
            throw new spine.support.error.IllegalArgumentException("attachmentLoader cannot be null.");
        }
        this.attachmentLoader = attachmentLoader;
    }

    public function readAttachment(map: CrashlinkStructs.Rec14778, skin: spine.Skin, slotIndex: Int, name: String, skeletonData: spine.SkeletonData): spine.attachments.Attachment {
        var scale: Float = this.scale;
        name = map.getString("name", name);
        var region: spine.attachments.RegionAttachment;
        var type: String = map.getString("type", "region");
        var _continueAfterSwitch0: Bool = false;
        if (true) {
            var mesh: spine.attachments.MeshAttachment;
            var path: spine.attachments.PathAttachment;
            var point: spine.attachments.PointAttachment;
            var _switchCond0: Int = switch (type) {
                case "boundingbox": 1;
                case "clipping": 6;
                case "linkedmesh": 3;
                case "mesh": 2;
                case "path": 4;
                case "point": 5;
                case "region": 0;
                default: 0;
            }
            var path1: String;
            var color: String;
            var var30: Float;
            var var31: Float;
            var var34: Float;
            var var35: Float;
            var var36: Float;
            var var37: Float;
            var var41: Float;
            if (_switchCond0 == 0) {
                path1 = map.getString("path", name);
                region = this.attachmentLoader.newRegionAttachment(skin, name, path1);
                if (region == null) {
                    return null;
                }
                region.path = path1;
                region.x = map.getFloat("x", cast 0) * scale;
                region.y = map.getFloat("y", cast 0) * scale;
                region.scaleX = map.getFloat("scaleX", cast 1);
                region.scaleY = map.getFloat("scaleY", cast 1);
                region.rotation = map.getFloat("rotation", cast 0);
                region.width = map.getFloat("width") * scale;
                region.height = map.getFloat("height") * scale;
                color = map.getString("color", null);
                if (color != null) {
                    var regionColor: spine.support.graphics.Color;
                    regionColor = region.color;
                    var valueOf2: spine.support.graphics.Color;
                    valueOf2 = spine.support.graphics.Color.valueOf(color);
                    regionColor.r = valueOf2.r;
                    regionColor.g = valueOf2.g;
                    regionColor.b = valueOf2.b;
                    regionColor.a = valueOf2.a;
                }
                var30 = region.width;
                var31 = region.height;
                var34 = var30 / 2.0;
                var35 = var31 / 2.0;
                var36 = -var34;
                var37 = -var35;
                if (Std.is(region.region, spine.support.graphics.TextureAtlas.AtlasRegion)) {
                    var regionRegion: spine.support.graphics.TextureAtlas.AtlasRegion;
                    regionRegion = (cast region.region : spine.support.graphics.TextureAtlas.AtlasRegion);
                    if (regionRegion.rotate) {
                        var36 += regionRegion.offsetX / regionRegion.originalWidth * var30;
                        var37 += regionRegion.offsetY / regionRegion.originalHeight * var31;
                        var34 -= (regionRegion.originalWidth - regionRegion.offsetX - regionRegion.packedHeight) / regionRegion.originalWidth * var30;
                        var35 -= (regionRegion.originalHeight - regionRegion.offsetY - regionRegion.packedWidth) / regionRegion.originalHeight * var31;
                    } else {
                        var36 += regionRegion.offsetX / regionRegion.originalWidth * var30;
                        var37 += regionRegion.offsetY / regionRegion.originalHeight * var31;
                        var34 -= (regionRegion.originalWidth - regionRegion.offsetX - regionRegion.packedWidth) / regionRegion.originalWidth * var30;
                        var35 -= (regionRegion.originalHeight - regionRegion.offsetY - regionRegion.packedHeight) / regionRegion.originalHeight * var31;
                    }
                }
                var41 = region.scaleX;
                var regionScaleY: Float;
                regionScaleY = region.scaleY;
                var36 *= var41;
                var37 *= regionScaleY;
                var34 *= var41;
                var35 *= regionScaleY;
                var regionRotation: Float;
                regionRotation = region.rotation;
                var var218: Float;
                var218 = Math.cos(spine.support.math.MathUtils.degRad * regionRotation);
                var var221: Float;
                var221 = Math.sin(spine.support.math.MathUtils.degRad * regionRotation);
                var regionX: Float;
                regionX = region.x;
                var regionY: Float;
                regionY = region.y;
                var var222: Float;
                var222 = var36 * var218 + regionX;
                var var50: Float;
                var50 = var36 * var221;
                var var223: Float;
                var223 = var37 * var218 + regionY;
                var var52: Float;
                var52 = var37 * var221;
                var var224: Float;
                var224 = var34 * var218 + regionX;
                var var54: Float;
                var54 = var34 * var221;
                var var225: Float;
                var225 = var35 * var218 + regionY;
                var var56: Float;
                var56 = var35 * var221;
                var regionOffset: Array<Float>;
                regionOffset = region.offset;
                regionOffset[0] = var222 - var52;
                regionOffset[1] = var223 + var50;
                regionOffset[2] = var222 - var56;
                regionOffset[3] = var225 + var50;
                regionOffset[4] = var224 - var56;
                regionOffset[5] = var225 + var54;
                regionOffset[6] = var224 - var52;
                regionOffset[7] = var223 + var54;
                return region;
            }
            var vertexCount: Int;
            if (_switchCond0 == 1) {
                var box: spine.attachments.BoundingBoxAttachment;
                box = this.attachmentLoader.newBoundingBoxAttachment(skin, name);
                if (box == null) {
                    return null;
                }
                var var279: Int;
                var279 = map.getInt("vertexCount") << 1;
                box.worldVerticesLength = var279;
                var asFloatArray2: Array<Float>;
                asFloatArray2 = map.require("vertices").asFloatArray();
                if (var279 == asFloatArray2.length) {
                    var30 = this.scale;
                    if (var30 != 1.0) {
                        var var282: Int;
                        var282 = 0;
                        var length2: Int;
                        length2 = asFloatArray2.length;
                        while (var282 < length2) {
                            var30 = asFloatArray2[var282];
                            var30 *= this.scale;
                            asFloatArray2[var282] = var30;
                            var282++;
                        }
                    }
                    box.vertices = asFloatArray2;
                } else {
                    var var65: Array<Float>;
                    var65 = ([] : Array<Float>);
                    var var67: Array<Int>;
                    var67 = ([] : Array<Int>);
                    var var295: Int;
                    var295 = 0;
                    var length3: Int;
                    length3 = asFloatArray2.length;
                    while (var295 < length3) {
                        var var63: Int;
                        var63 = var295;
                        var295++;
                        var30 = asFloatArray2[var63];
                        var var301: Int;
                        var301 = Std.int(var30);
                        var67.push(var301);
                        var var303: Int;
                        var303 = var295 + var301 * 4;
                        while (var295 < var303) {
                            var31 = asFloatArray2[var295];
                            var67.push(Std.int(var31));
                            var31 = asFloatArray2[var295 + 1];
                            var31 *= this.scale;
                            var65.push(var31);
                            var31 = asFloatArray2[var295 + 2];
                            var31 *= this.scale;
                            var65.push(var31);
                            var31 = asFloatArray2[var295 + 3];
                            var65.push(var31);
                            var295 += 4;
                        }
                    }
                    box.bones = var67;
                    box.vertices = var65;
                }
                color = map.getString("color", null);
                if (color != null) {
                    var boxColor: spine.support.graphics.Color;
                    boxColor = box.color;
                    var valueOf3: spine.support.graphics.Color;
                    valueOf3 = spine.support.graphics.Color.valueOf(color);
                    boxColor.r = valueOf3.r;
                    boxColor.g = valueOf3.g;
                    boxColor.b = valueOf3.b;
                    boxColor.a = valueOf3.a;
                }
                return box;
            }
            var parent: String;
            var uvs: Array<Float>;
            if (_switchCond0 == 2) {
                path1 = map.getString("path", name);
                mesh = this.attachmentLoader.newMeshAttachment(skin, name, path1);
                if (mesh == null) {
                    return null;
                }
                mesh.path = path1;
                color = map.getString("color", null);
                if (color != null) {
                    var meshColor: spine.support.graphics.Color;
                    meshColor = mesh.color;
                    var valueOf4: spine.support.graphics.Color;
                    valueOf4 = spine.support.graphics.Color.valueOf(color);
                    meshColor.r = valueOf4.r;
                    meshColor.g = valueOf4.g;
                    meshColor.b = valueOf4.b;
                    meshColor.a = valueOf4.a;
                }
                mesh.width = map.getFloat("width", cast 0) * scale;
                mesh.height = map.getFloat("height", cast 0) * scale;
                parent = map.getString("parent", null);
                if (parent != null) {
                    mesh.inheritDeform = map.getBoolean("deform", true);
                    this.linkedMeshes.push(new spine.SkeletonJson.LinkedMesh(mesh, map.getString("skin", null), slotIndex, parent));
                    return mesh;
                }
                uvs = map.require("uvs").asFloatArray();
                var uvsLength: Int;
                uvsLength = uvs.length;
                mesh.worldVerticesLength = uvsLength;
                var asFloatArray3: Array<Float>;
                asFloatArray3 = map.require("vertices").asFloatArray();
                if (uvsLength == asFloatArray3.length) {
                    var34 = this.scale;
                    var35 = 1.0;
                    if (var34 != 1.0) {
                        var var363: Int;
                        var363 = 0;
                        var length4: Int;
                        length4 = asFloatArray3.length;
                        while (var363 < length4) {
                            var34 = asFloatArray3[var363];
                            var34 *= this.scale;
                            asFloatArray3[var363] = var34;
                            var363++;
                        }
                    }
                    mesh.vertices = asFloatArray3;
                } else {
                    var var68: Array<Float>;
                    var68 = ([] : Array<Float>);
                    var var379: Array<Int>;
                    var379 = ([] : Array<Int>);
                    var var380: Int;
                    var380 = 0;
                    var length5: Int;
                    length5 = asFloatArray3.length;
                    while (var380 < length5) {
                        var var382: Int;
                        var382 = var380;
                        var380++;
                        var34 = asFloatArray3[var382];
                        var var387: Int;
                        var387 = Std.int(var34);
                        var379.push(var387);
                        var var391: Int;
                        var391 = var380 + var387 * 4;
                        while (var380 < var391) {
                            var35 = asFloatArray3[var380];
                            var379.push(Std.int(var35));
                            var35 = asFloatArray3[var380 + 1];
                            var35 *= this.scale;
                            var68.push(var35);
                            var35 = asFloatArray3[var380 + 2];
                            var35 *= this.scale;
                            var68.push(var35);
                            var35 = asFloatArray3[var380 + 3];
                            var68.push(var35);
                            var380 += 4;
                        }
                    }
                    mesh.bones = var379;
                    mesh.vertices = var68;
                }
                mesh.triangles = map.require("triangles").asShortArray();
                mesh.regionUVs = uvs;
                if (mesh.region == null) {
                    var35 = 0.0;
                    var34 = 0.0;
                    var37 = 1.0;
                    var36 = 1.0;
                } else {
                    var34 = mesh.region.u;
                    var35 = mesh.region.v;
                    var36 = mesh.region.u2 - var34;
                    var37 = mesh.region.v2 - var35;
                }
                var meshRegionUVs: Array<Float>;
                meshRegionUVs = mesh.regionUVs;
                if (mesh.uvs == null || mesh.uvs.length != meshRegionUVs.length) {
                    var41 = meshRegionUVs.length;
                    var var435: Int;
                    var435 = Std.int(var41);
                    var var440: Array<Float>;
                    var440 = ([] : Array<Float>);
                    if (var41 > 0.0) {
                        var var443: Int;
                        var443 = var440.length;
                        if (var435 < var443) {
                            (cast var440.splice(var435, var435 - var443) : Array<Float>);
                        } else {
                            if (var443 < var435) {
                                while (var443 < var435) {
                                    var440.push(0.0);
                                    var443++;
                                }
                            }
                        }
                    }
                    mesh.uvs = var440;
                }
                var meshUvs: Array<Float>;
                meshUvs = mesh.uvs;
                if (Std.is(mesh.region, spine.support.graphics.TextureAtlas.AtlasRegion) && (cast mesh.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                    var var452: Int;
                    var452 = 0;
                    var length6: Int;
                    length6 = meshUvs.length;
                    while (var452 < length6) {
                        meshUvs[var452] = var34 + meshRegionUVs[var452 + 1] * var36;
                        var var469: Float;
                        var469 = meshRegionUVs[var452];
                        var41 = var35 + var37 - var469 * var37;
                        meshUvs[var452 + 1] = var35 + var37 - var469 * var37;
                        var452 += 2;
                    }
                } else {
                    var var480: Int;
                    var480 = 0;
                    var length7: Int;
                    length7 = meshUvs.length;
                    while (var480 < length7) {
                        meshUvs[var480] = var34 + meshRegionUVs[var480] * var36;
                        var var497: Float;
                        var497 = meshRegionUVs[var480 + 1];
                        var41 = var35 + var497 * var37;
                        meshUvs[var480 + 1] = var35 + var497 * var37;
                        var480 += 2;
                    }
                }
                if (map.has("hull")) {
                    mesh.hullLength = map.require("hull").asInt() * 2;
                }
                if (map.has("edges")) {
                    mesh.edges = map.require("edges").asShortArray();
                }
                return mesh;
            }
            if (_switchCond0 == 3) {
                path1 = map.getString("path", name);
                mesh = this.attachmentLoader.newMeshAttachment(skin, name, path1);
                if (mesh == null) {
                    return null;
                }
                mesh.path = path1;
                color = map.getString("color", null);
                if (color != null) {
                    var meshColor2: spine.support.graphics.Color;
                    meshColor2 = mesh.color;
                    var valueOf5: spine.support.graphics.Color;
                    valueOf5 = spine.support.graphics.Color.valueOf(color);
                    meshColor2.r = valueOf5.r;
                    meshColor2.g = valueOf5.g;
                    meshColor2.b = valueOf5.b;
                    meshColor2.a = valueOf5.a;
                }
                mesh.width = map.getFloat("width", cast 0) * scale;
                mesh.height = map.getFloat("height", cast 0) * scale;
                parent = map.getString("parent", null);
                if (parent != null) {
                    mesh.inheritDeform = map.getBoolean("deform", true);
                    this.linkedMeshes.push(new spine.SkeletonJson.LinkedMesh(mesh, map.getString("skin", null), slotIndex, parent));
                    return mesh;
                }
                uvs = map.require("uvs").asFloatArray();
                var uvsLength2: Int;
                uvsLength2 = uvs.length;
                mesh.worldVerticesLength = uvsLength2;
                var asFloatArray4: Array<Float>;
                asFloatArray4 = map.require("vertices").asFloatArray();
                if (uvsLength2 == asFloatArray4.length) {
                    var36 = this.scale;
                    var37 = 1.0;
                    if (var36 != 1.0) {
                        var var549: Int;
                        var549 = 0;
                        var length8: Int;
                        length8 = asFloatArray4.length;
                        while (var549 < length8) {
                            var36 = asFloatArray4[var549];
                            var36 *= this.scale;
                            asFloatArray4[var549] = var36;
                            var549++;
                        }
                    }
                    mesh.vertices = asFloatArray4;
                } else {
                    var var560: Array<Float>;
                    var560 = ([] : Array<Float>);
                    var var566: Array<Int>;
                    var566 = ([] : Array<Int>);
                    var var567: Int;
                    var567 = 0;
                    var length9: Int;
                    length9 = asFloatArray4.length;
                    while (var567 < length9) {
                        var var569: Int;
                        var569 = var567;
                        var567++;
                        var36 = asFloatArray4[var569];
                        var var574: Int;
                        var574 = Std.int(var36);
                        var566.push(var574);
                        var var578: Int;
                        var578 = var567 + var574 * 4;
                        while (var567 < var578) {
                            var37 = asFloatArray4[var567];
                            var566.push(Std.int(var37));
                            var37 = asFloatArray4[var567 + 1];
                            var37 *= this.scale;
                            var560.push(var37);
                            var37 = asFloatArray4[var567 + 2];
                            var37 *= this.scale;
                            var560.push(var37);
                            var37 = asFloatArray4[var567 + 3];
                            var560.push(var37);
                            var567 += 4;
                        }
                    }
                    mesh.bones = var566;
                    mesh.vertices = var560;
                }
                mesh.triangles = map.require("triangles").asShortArray();
                mesh.regionUVs = uvs;
                var var615: Float;
                if (mesh.region == null) {
                    var37 = 0.0;
                    var36 = 0.0;
                    var615 = 1.0;
                    var41 = 1.0;
                } else {
                    var36 = mesh.region.u;
                    var37 = mesh.region.v;
                    var41 = mesh.region.u2 - var36;
                    var615 = mesh.region.v2 - var37;
                }
                var meshRegionUVs2: Array<Float>;
                meshRegionUVs2 = mesh.regionUVs;
                if (mesh.uvs == null || mesh.uvs.length != meshRegionUVs2.length) {
                    var length10: Float;
                    length10 = meshRegionUVs2.length;
                    var var633: Int;
                    var633 = Std.int(length10);
                    var var638: Array<Float>;
                    var638 = ([] : Array<Float>);
                    if (length10 > 0.0) {
                        var var641: Int;
                        var641 = var638.length;
                        if (var633 < var641) {
                            (cast var638.splice(var633, var633 - var641) : Array<Float>);
                        } else {
                            if (var641 < var633) {
                                while (var641 < var633) {
                                    var638.push(0.0);
                                    var641++;
                                }
                            }
                        }
                    }
                    mesh.uvs = var638;
                }
                var meshUvs2: Array<Float>;
                meshUvs2 = mesh.uvs;
                if (Std.is(mesh.region, spine.support.graphics.TextureAtlas.AtlasRegion) && (cast mesh.region : spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
                    var var652: Int;
                    var652 = 0;
                    var length11: Int;
                    length11 = meshUvs2.length;
                    while (var652 < length11) {
                        meshUvs2[var652] = var36 + meshRegionUVs2[var652 + 1] * var41;
                        meshUvs2[var652 + 1] = var37 + var615 - meshRegionUVs2[var652] * var615;
                        var652 += 2;
                    }
                } else {
                    var var683: Int;
                    var683 = 0;
                    var length12: Int;
                    length12 = meshUvs2.length;
                    while (var683 < length12) {
                        meshUvs2[var683] = var36 + meshRegionUVs2[var683] * var41;
                        meshUvs2[var683 + 1] = var37 + meshRegionUVs2[var683 + 1] * var615;
                        var683 += 2;
                    }
                }
                if (map.has("hull")) {
                    mesh.hullLength = map.require("hull").asInt() * 2;
                }
                if (map.has("edges")) {
                    mesh.edges = map.require("edges").asShortArray();
                }
                return mesh;
            }
            if (_switchCond0 == 4) {
                path = this.attachmentLoader.newPathAttachment(skin, name);
                if (path == null) {
                    return null;
                }
                path.closed = map.getBoolean("closed", false);
                path.constantSpeed = map.getBoolean("constantSpeed", true);
                vertexCount = map.getInt("vertexCount");
                var var733: Int;
                var733 = vertexCount << 1;
                path.worldVerticesLength = vertexCount << 1;
                var asFloatArray5: Array<Float>;
                asFloatArray5 = map.require("vertices").asFloatArray();
                if (var733 == asFloatArray5.length) {
                    var36 = this.scale;
                    if (var36 != 1.0) {
                        var var738: Int;
                        var738 = 0;
                        var length13: Int;
                        length13 = asFloatArray5.length;
                        while (var738 < length13) {
                            var36 = asFloatArray5[var738];
                            var36 *= this.scale;
                            asFloatArray5[var738] = var36;
                            var738++;
                        }
                    }
                    path.vertices = asFloatArray5;
                } else {
                    var var749: Array<Float>;
                    var749 = ([] : Array<Float>);
                    var var755: Array<Int>;
                    var755 = ([] : Array<Int>);
                    var var756: Int;
                    var756 = 0;
                    var length14: Int;
                    length14 = asFloatArray5.length;
                    while (var756 < length14) {
                        var var758: Int;
                        var758 = var756;
                        var756++;
                        var36 = asFloatArray5[var758];
                        var var763: Int;
                        var763 = Std.int(var36);
                        var755.push(var763);
                        var var766: Int;
                        var766 = var756 + var763 * 4;
                        while (var756 < var766) {
                            var37 = asFloatArray5[var756];
                            var755.push(Std.int(var37));
                            var37 = asFloatArray5[var756 + 1];
                            var37 *= this.scale;
                            var749.push(var37);
                            var37 = asFloatArray5[var756 + 2];
                            var37 *= this.scale;
                            var749.push(var37);
                            var37 = asFloatArray5[var756 + 3];
                            var749.push(var37);
                            var756 += 4;
                        }
                    }
                    path.bones = var755;
                    path.vertices = var749;
                }
                var36 = vertexCount / 3.0;
                var var796: Int;
                var796 = Std.int(var36);
                var var801: Array<Float>;
                var801 = ([] : Array<Float>);
                if (var36 > 0.0) {
                    var var803: Int;
                    var803 = var801.length;
                    if (var796 < var803) {
                        (cast var801.splice(var796, var796 - var803) : Array<Float>);
                    } else {
                        if (var803 < var796) {
                            while (var803 < var796) {
                                var801.push(0.0);
                                var803++;
                            }
                        }
                    }
                }
                var lengths: Array<Float>;
                lengths = var801;
                var i: Int;
                i = 0;
                var curves: CrashlinkStructs.Rec14778;
                curves = map.require("lengths").get_child();
                while (curves != null) {
                    var var810: Int;
                    var810 = i;
                    i++;
                    var37 = curves.asFloat();
                    var37 *= scale;
                    lengths[var810] = var37;
                    curves = curves.get_next();
                }
                path.lengths = lengths;
                color = map.getString("color", null);
                if (color != null) {
                    var pathColor: spine.support.graphics.Color;
                    pathColor = path.color;
                    var valueOf6: spine.support.graphics.Color;
                    valueOf6 = spine.support.graphics.Color.valueOf(color);
                    pathColor.r = valueOf6.r;
                    pathColor.g = valueOf6.g;
                    pathColor.b = valueOf6.b;
                    pathColor.a = valueOf6.a;
                }
                return path;
            }
            var clip: spine.attachments.ClippingAttachment;
            var end: String;
            var var850: Int;
            var asFloatArray6: Array<Float>;
            switch (_switchCond0) {
                case 5:
                    point = this.attachmentLoader.newPointAttachment(skin, name);
                    if (point == null) {
                        return null;
                    }
                    point.x = map.getFloat("x", cast 0) * scale;
                    point.y = map.getFloat("y", cast 0) * scale;
                    point.rotation = map.getFloat("rotation", cast 0);
                    color = map.getString("color", null);
                    if (color != null) {
                        var pointColor: spine.support.graphics.Color;
                        pointColor = point.color;
                        var valueOf7: spine.support.graphics.Color;
                        valueOf7 = spine.support.graphics.Color.valueOf(color);
                        pointColor.r = valueOf7.r;
                        pointColor.g = valueOf7.g;
                        pointColor.b = valueOf7.b;
                        pointColor.a = valueOf7.a;
                    }
                    return point;
                case 6:
                    clip = this.attachmentLoader.newClippingAttachment(skin, name);
                    if (clip == null) {
                        return null;
                    }
                    end = map.getString("end", null);
                    if (end != null) {
                        var slot: spine.SlotData;
                        slot = skeletonData.findSlot(end);
                        if (slot == null) {
                            throw new spine.support.utils.SerializationException("Clipping end slot not found: " + end, null);
                        }
                        clip.endSlot = slot;
                    }
                    var850 = map.getInt("vertexCount") << 1;
                    clip.worldVerticesLength = var850;
                    asFloatArray6 = map.require("vertices").asFloatArray();
                    if (var850 == asFloatArray6.length) {
                        if (this.scale != 1.0) {
                            var var857: Int;
                            var857 = 0;
                            var length15: Int;
                            length15 = asFloatArray6.length;
                            while (var857 < length15) {
                                var scale2: Float;
                                scale2 = this.scale;
                                asFloatArray6[var857] = asFloatArray6[var857] * this.scale;
                                var857++;
                            }
                        }
                        clip.vertices = asFloatArray6;
                    } else {
                        var var871: Array<Float>;
                        var871 = ([] : Array<Float>);
                        var var877: Array<Int>;
                        var877 = ([] : Array<Int>);
                        var var878: Int;
                        var878 = 0;
                        var length16: Int;
                        length16 = asFloatArray6.length;
                        while (var878 < length16) {
                            var var880: Int;
                            var880 = var878;
                            var878++;
                            var var882: Float;
                            var882 = asFloatArray6[var880];
                            var var886: Int;
                            var886 = Std.int(var882);
                            var877.push(var886);
                            var var890: Int;
                            var890 = var878 + var886 * 4;
                            while (var878 < var890) {
                                var877.push(Std.int(asFloatArray6[var878]));
                                var scale3: Float;
                                scale3 = this.scale;
                                var871.push(asFloatArray6[var878 + 1] * this.scale);
                                var scale4: Float;
                                scale4 = this.scale;
                                var871.push(asFloatArray6[var878 + 2] * this.scale);
                                var871.push(asFloatArray6[var878 + 3]);
                                var878 += 4;
                            }
                        }
                        clip.bones = var877;
                        clip.vertices = var871;
                    }
                    color = map.getString("color", null);
                    if (color != null) {
                        var clipColor: spine.support.graphics.Color;
                        clipColor = clip.color;
                        var valueOf8: spine.support.graphics.Color;
                        valueOf8 = spine.support.graphics.Color.valueOf(color);
                        clipColor.r = valueOf8.r;
                        clipColor.g = valueOf8.g;
                        clipColor.b = valueOf8.b;
                        clipColor.a = valueOf8.a;
                    }
                    return clip;
            }
        }
        return null;
    }
}

class LinkedMesh {
    public var parent: String;
    public var skin: String;
    public var slotIndex: Int;
    public var mesh: spine.attachments.MeshAttachment;

    public function new(mesh: spine.attachments.MeshAttachment, skin: String, slotIndex: Int, parent: String) {
        this.slotIndex = 0;
        this.skin = null;
        this.mesh = mesh;
        this.skin = skin;
        this.slotIndex = slotIndex;
        this.parent = parent;
    }
}
