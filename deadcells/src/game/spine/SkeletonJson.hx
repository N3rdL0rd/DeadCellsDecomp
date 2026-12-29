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

    extern public inline function readSkeletonData(file: spine.support.files.FileHandle): spine.SkeletonData {
        if (file == null) {
            throw new spine.support.error.IllegalArgumentException("file cannot be null.");
        }
        var scale: Float = this.scale;
        var skeletonData: spine.SkeletonData = new spine.SkeletonData();
        skeletonData.name = spine.support.extensions.FileExtensions.nameWithoutExtension(file);
        var root: spine.support.utils.JsonValue = (new spine.support.utils.JsonReader()).parse(file);
        var skeletonMap: spine.support.utils.JsonValue = root.get("skeleton");
        if (skeletonMap != null) {
            skeletonData.hash = skeletonMap.getString("hash", null);
            skeletonData.version = skeletonMap.getString("spine", null);
            skeletonData.width = skeletonMap.getFloat("width", 0);
            skeletonData.height = skeletonMap.getFloat("height", 0);
            skeletonData.fps = skeletonMap.getFloat("fps", 30);
            skeletonData.imagesPath = skeletonMap.getString("images", null);
        }
        var boneMap: spine.support.utils.JsonValue = root.getChild("bones");
        while (boneMap != null) {
            var parent: spine.BoneData = null;
            var parentName: String = boneMap.getString("parent", null);
            if (parentName != null) {
                parent = skeletonData.findBone(parentName);
                if (parent == null) {
                    throw new spine.support.utils.SerializationException("Parent bone not found: " + parentName, null);
                }
            }
            var data: spine.BoneData = new spine.BoneData(skeletonData.bones.length, boneMap.getString("name", null), parent);
            data.length = boneMap.getFloat("length", 0) * scale;
            data.x = boneMap.getFloat("x", 0) * scale;
            data.y = boneMap.getFloat("y", 0) * scale;
            data.rotation = boneMap.getFloat("rotation", 0);
            data.scaleX = boneMap.getFloat("scaleX", 1);
            data.scaleY = boneMap.getFloat("scaleY", 1);
            data.shearX = boneMap.getFloat("shearX", 0);
            data.shearY = boneMap.getFloat("shearY", 0);
            data.transformMode = spine.BoneData.TransformMode_enum.valueOf(boneMap.getString("transform", "normal"));
            var color: String = boneMap.getString("color", null);
            if (color != null) {
                data.color.set(spine.support.graphics.Color.valueOf(color));
            }
            skeletonData.bones.push(data);
            boneMap = boneMap.next;
        }
        var slotMap: spine.support.utils.JsonValue = root.getChild("slots");
        while (slotMap != null) {
            var slotName: String = slotMap.getString("name", null);
            var boneName: String = slotMap.getString("bone", null);
            var boneData: spine.BoneData = skeletonData.findBone(boneName);
            if (boneData == null) {
                throw new spine.support.utils.SerializationException("Slot bone not found: " + boneName, null);
            }
            var data: spine.SlotData = new spine.SlotData(skeletonData.slots.length, slotName, boneData);
            var color: String = slotMap.getString("color", null);
            if (color != null) {
                data.color.set(spine.support.graphics.Color.valueOf(color));
            }
            var dark: String = slotMap.getString("dark", null);
            if (dark != null) {
                data.darkColor = spine.support.graphics.Color.valueOf(dark);
            }
            data.attachmentName = slotMap.getString("attachment", null);
            data.blendMode = spine.BlendMode.BlendMode_enum.valueOf(slotMap.getString("blend", "normal"));
            skeletonData.slots.push(data);
            slotMap = slotMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = root.getChild("ik");
        while (constraintMap != null) {
            var data: spine.IkConstraintData = new spine.IkConstraintData(constraintMap.getString("name", null));
            data.order = constraintMap.getInt("order", 0);
            var boneMap: spine.support.utils.JsonValue = constraintMap.getChild("bones");
            while (boneMap != null) {
                var boneName: String = boneMap.asString();
                var bone: spine.BoneData = skeletonData.findBone(boneName);
                if (bone == null) {
                    throw new spine.support.utils.SerializationException("IK bone not found: " + boneName, null);
                }
                data.bones.push(bone);
                boneMap = boneMap.next;
            }
            var targetName: String = constraintMap.getString("target", null);
            data.target = skeletonData.findBone(targetName);
            if (data.target == null) {
                throw new spine.support.utils.SerializationException("IK target bone not found: " + targetName, null);
            }
            data.bendDirection = constraintMap.getBoolean("bendPositive", true) ? 1 : -1;
            data.mix = constraintMap.getFloat("mix", 1);
            skeletonData.ikConstraints.push(data);
            constraintMap = constraintMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = root.getChild("transform");
        while (constraintMap != null) {
            var data: spine.TransformConstraintData = new spine.TransformConstraintData(constraintMap.getString("name", null));
            data.order = constraintMap.getInt("order", 0);
            var boneMap: spine.support.utils.JsonValue = constraintMap.getChild("bones");
            while (boneMap != null) {
                var boneName: String = boneMap.asString();
                var bone: spine.BoneData = skeletonData.findBone(boneName);
                if (bone == null) {
                    throw new spine.support.utils.SerializationException("Transform constraint bone not found: " + boneName, null);
                }
                data.bones.push(bone);
                boneMap = boneMap.next;
            }
            var targetName: String = constraintMap.getString("target", null);
            data.target = skeletonData.findBone(targetName);
            if (data.target == null) {
                throw new spine.support.utils.SerializationException("Transform constraint target bone not found: " + targetName, null);
            }
            data.local = constraintMap.getBoolean("local", false);
            data.relative = constraintMap.getBoolean("relative", false);
            data.offsetRotation = constraintMap.getFloat("rotation", 0);
            data.offsetX = constraintMap.getFloat("x", 0) * scale;
            data.offsetY = constraintMap.getFloat("y", 0) * scale;
            data.offsetScaleX = constraintMap.getFloat("scaleX", 0);
            data.offsetScaleY = constraintMap.getFloat("scaleY", 0);
            data.offsetShearY = constraintMap.getFloat("shearY", 0);
            data.rotateMix = constraintMap.getFloat("rotateMix", 1);
            data.translateMix = constraintMap.getFloat("translateMix", 1);
            data.scaleMix = constraintMap.getFloat("scaleMix", 1);
            data.shearMix = constraintMap.getFloat("shearMix", 1);
            skeletonData.transformConstraints.push(data);
            constraintMap = constraintMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = root.getChild("path");
        while (constraintMap != null) {
            var data: spine.PathConstraintData = new spine.PathConstraintData(constraintMap.getString("name", null));
            data.order = constraintMap.getInt("order", 0);
            var boneMap: spine.support.utils.JsonValue = constraintMap.getChild("bones");
            while (boneMap != null) {
                var boneName: String = boneMap.asString();
                var bone: spine.BoneData = skeletonData.findBone(boneName);
                if (bone == null) {
                    throw new spine.support.utils.SerializationException("Path bone not found: " + boneName, null);
                }
                data.bones.push(bone);
                boneMap = boneMap.next;
            }
            var targetName: String = constraintMap.getString("target", null);
            data.target = skeletonData.findSlot(targetName);
            if (data.target == null) {
                throw new spine.support.utils.SerializationException("Path target slot not found: " + targetName, null);
            }
            data.positionMode = spine.PathConstraintData.PositionMode_enum.valueOf(constraintMap.getString("positionMode", "percent"));
            data.spacingMode = spine.PathConstraintData.SpacingMode_enum.valueOf(constraintMap.getString("spacingMode", "length"));
            data.rotateMode = spine.PathConstraintData.RotateMode_enum.valueOf(constraintMap.getString("rotateMode", "tangent"));
            data.offsetRotation = constraintMap.getFloat("rotation", 0);
            data.position = constraintMap.getFloat("position", 0);
            if (data.positionMode == spine.PathConstraintData.PositionMode.fixed) {
                data.position *= scale;
            }
            data.spacing = constraintMap.getFloat("spacing", 0);
            if (data.spacingMode == spine.PathConstraintData.SpacingMode.length || data.spacingMode == spine.PathConstraintData.SpacingMode.fixed) {
                data.spacing *= scale;
            }
            data.rotateMix = constraintMap.getFloat("rotateMix", 1);
            data.translateMix = constraintMap.getFloat("translateMix", 1);
            skeletonData.pathConstraints.push(data);
            constraintMap = constraintMap.next;
        }
        var skinMap: spine.support.utils.JsonValue = root.getChild("skins");
        while (skinMap != null) {
            var skin: spine.Skin = new spine.Skin(skinMap.name);
            var slotEntry: spine.support.utils.JsonValue = skinMap.child;
            while (slotEntry != null) {
                var slot: spine.SlotData = skeletonData.findSlot(slotEntry.name);
                if (slot == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + slotEntry.name, null);
                }
                var entry: spine.support.utils.JsonValue = slotEntry.child;
                while (entry != null) {
                    try {
                        var attachment: spine.attachments.Attachment = this.readAttachment(entry, skin, slot.index, entry.name, skeletonData);
                        if (attachment != null) {
                            skin.addAttachment(slot.index, entry.name, attachment);
                        }
                    } catch (ex: Dynamic) {
                        throw new spine.support.utils.SerializationException("Error reading attachment: " + entry.name + ", skin: " + skin, ex);
                    }
                    entry = entry.next;
                }
                slotEntry = slotEntry.next;
            }
            skeletonData.skins.push(skin);
            if (skin.name == "default") {
                skeletonData.defaultSkin = skin;
            }
            skinMap = skinMap.next;
        }
        var i: Int = 0;
        var n: Int = this.linkedMeshes.length;
        while (i < n) {
            var linkedMesh: spine.SkeletonJson.LinkedMesh = this.linkedMeshes[i];
            var skin: spine.Skin = linkedMesh.skin == null ? skeletonData.getDefaultSkin() : skeletonData.findSkin(linkedMesh.skin);
            if (skin == null) {
                throw new spine.support.utils.SerializationException("Skin not found: " + linkedMesh.skin, null);
            }
            var parent: spine.attachments.Attachment = skin.getAttachment(linkedMesh.slotIndex, linkedMesh.parent);
            if (parent == null) {
                throw new spine.support.utils.SerializationException("Parent mesh not found: " + linkedMesh.parent, null);
            }
            linkedMesh.mesh.setParentMesh(cast(parent, spine.attachments.MeshAttachment));
            linkedMesh.mesh.updateUVs();
            i++;
        }
        var linked: Array<spine.SkeletonJson.LinkedMesh> = this.linkedMeshes;
        linked.splice(0, linked.length);
        var eventMap: spine.support.utils.JsonValue = root.getChild("events");
        while (eventMap != null) {
            var data: spine.EventData = new spine.EventData(eventMap.name);
            data.intValue = eventMap.getInt("int", 0);
            data.floatValue = eventMap.getFloat("float", 0);
            data.stringValue = eventMap.getString("string", "");
            skeletonData.events.push(data);
            eventMap = eventMap.next;
        }
        var animationMap: spine.support.utils.JsonValue = root.getChild("animations");
        while (animationMap != null) {
            try {
                this.readAnimation(animationMap, animationMap.name, skeletonData);
            } catch (ex: Dynamic) {
                throw new spine.support.utils.SerializationException("Error reading animation: " + animationMap.name, ex);
            }
            animationMap = animationMap.next;
        }
        return skeletonData;
    }

    public function readAttachment(map: spine.support.utils.JsonValue, skin: spine.Skin, slotIndex: Int, name: String, skeletonData: spine.SkeletonData): spine.attachments.Attachment {
        var scale: Float = this.scale;
        name = map.getString("name", name);
        var type: String = map.getString("type", "region");
        var _continueAfterSwitch0: Bool = false;
        while (true) {
            var _switchCond0 = spine.attachments.AttachmentType.AttachmentType_enum.valueOf(type);
            if (_switchCond0 == spine.attachments.AttachmentType.region) {
                var path: String = map.getString("path", name);
                var region: spine.attachments.RegionAttachment = this.attachmentLoader.newRegionAttachment(skin, name, path);
                if (region == null) {
                    return null;
                }
                region.path = path;
                region.x = map.getFloat("x", 0) * scale;
                region.y = map.getFloat("y", 0) * scale;
                region.scaleX = map.getFloat("scaleX", 1);
                region.scaleY = map.getFloat("scaleY", 1);
                region.rotation = map.getFloat("rotation", 0);
                region.width = map.getFloat("width") * scale;
                region.height = map.getFloat("height") * scale;
                var color: String = map.getString("color", null);
                if (color != null) {
                    region.color.set(spine.support.graphics.Color.valueOf(color));
                }
                region.updateOffset();
                return region;
            } else if (_switchCond0 == spine.attachments.AttachmentType.boundingbox) {
                var box: spine.attachments.BoundingBoxAttachment = this.attachmentLoader.newBoundingBoxAttachment(skin, name);
                if (box == null) {
                    return null;
                }
                this.readVertices(map, box, map.getInt("vertexCount") << 1);
                var color: String = map.getString("color", null);
                if (color != null) {
                    box.color.set(spine.support.graphics.Color.valueOf(color));
                }
                return box;
            } else if (_switchCond0 == spine.attachments.AttachmentType.mesh) {
                var path: String = map.getString("path", name);
                var mesh: spine.attachments.MeshAttachment = this.attachmentLoader.newMeshAttachment(skin, name, path);
                if (mesh == null) {
                    return null;
                }
                mesh.path = path;
                var color: String = map.getString("color", null);
                if (color != null) {
                    mesh.color.set(spine.support.graphics.Color.valueOf(color));
                }
                mesh.width = map.getFloat("width", 0) * scale;
                mesh.height = map.getFloat("height", 0) * scale;
                var parent: String = map.getString("parent", null);
                if (parent != null) {
                    mesh.inheritDeform = map.getBoolean("deform", true);
                    this.linkedMeshes.push(new spine.SkeletonJson.LinkedMesh(mesh, map.getString("skin", null), slotIndex, parent));
                    return mesh;
                }
                var uvs: Array<Float> = map.require("uvs").asFloatArray();
                this.readVertices(map, mesh, uvs.length);
                mesh.triangles = map.require("triangles").asShortArray();
                mesh.regionUVs = uvs;
                mesh.updateUVs();
                if (map.has("hull")) {
                    mesh.hullLength = map.require("hull").asInt() * 2;
                }
                if (map.has("edges")) {
                    mesh.edges = map.require("edges").asShortArray();
                }
                return mesh;
            } else if (_switchCond0 == spine.attachments.AttachmentType.linkedmesh) {
                var path: String = map.getString("path", name);
                var mesh: spine.attachments.MeshAttachment = this.attachmentLoader.newMeshAttachment(skin, name, path);
                if (mesh == null) {
                    return null;
                }
                mesh.path = path;
                var color: String = map.getString("color", null);
                if (color != null) {
                    mesh.color.set(spine.support.graphics.Color.valueOf(color));
                }
                mesh.width = map.getFloat("width", 0) * scale;
                mesh.height = map.getFloat("height", 0) * scale;
                var parent: String = map.getString("parent", null);
                if (parent != null) {
                    mesh.inheritDeform = map.getBoolean("deform", true);
                    this.linkedMeshes.push(new spine.SkeletonJson.LinkedMesh(mesh, map.getString("skin", null), slotIndex, parent));
                    return mesh;
                }
                var uvs: Array<Float> = map.require("uvs").asFloatArray();
                this.readVertices(map, mesh, uvs.length);
                mesh.triangles = map.require("triangles").asShortArray();
                mesh.regionUVs = uvs;
                mesh.updateUVs();
                if (map.has("hull")) {
                    mesh.hullLength = map.require("hull").asInt() * 2;
                }
                if (map.has("edges")) {
                    mesh.edges = map.require("edges").asShortArray();
                }
                return mesh;
            } else if (_switchCond0 == spine.attachments.AttachmentType.path) {
                var path: spine.attachments.PathAttachment = this.attachmentLoader.newPathAttachment(skin, name);
                if (path == null) {
                    return null;
                }
                path.closed = map.getBoolean("closed", false);
                path.constantSpeed = map.getBoolean("constantSpeed", true);
                var vertexCount: Int = map.getInt("vertexCount");
                this.readVertices(map, path, vertexCount << 1);
                var lengths: Array<Float> = spine.support.utils.Array.createFloatArray(vertexCount / 3);
                var i: Int = 0;
                var curves: spine.support.utils.JsonValue = map.require("lengths").child;
                while (curves != null) {
                    lengths[i++] = curves.asFloat() * scale;
                    curves = curves.next;
                }
                path.lengths = lengths;
                var color: String = map.getString("color", null);
                if (color != null) {
                    path.color.set(spine.support.graphics.Color.valueOf(color));
                }
                return path;
            } else if (_switchCond0 == spine.attachments.AttachmentType.point) {
                var point: spine.attachments.PointAttachment = this.attachmentLoader.newPointAttachment(skin, name);
                if (point == null) {
                    return null;
                }
                point.x = map.getFloat("x", 0) * scale;
                point.y = map.getFloat("y", 0) * scale;
                point.rotation = map.getFloat("rotation", 0);
                var color: String = map.getString("color", null);
                if (color != null) {
                    point.color.set(spine.support.graphics.Color.valueOf(color));
                }
                return point;
            } else if (_switchCond0 == spine.attachments.AttachmentType.clipping) {
                var clip: spine.attachments.ClippingAttachment = this.attachmentLoader.newClippingAttachment(skin, name);
                if (clip == null) {
                    return null;
                }
                var end: String = map.getString("end", null);
                if (end != null) {
                    var slot: spine.SlotData = skeletonData.findSlot(end);
                    if (slot == null) {
                        throw new spine.support.utils.SerializationException("Clipping end slot not found: " + end, null);
                    }
                    clip.endSlot = slot;
                }
                this.readVertices(map, clip, map.getInt("vertexCount") << 1);
                var color: String = map.getString("color", null);
                if (color != null) {
                    clip.color.set(spine.support.graphics.Color.valueOf(color));
                }
                return clip;
            }
            break;
        }
        return null;
    }

    extern inline function readVertices(map: spine.support.utils.JsonValue, attachment: spine.attachments.VertexAttachment, verticesLength: Int): Void {
        attachment.worldVerticesLength = verticesLength;
        var vertices: Array<Float> = map.require("vertices").asFloatArray();
        if (verticesLength == vertices.length) {
            if (this.scale != 1) {
                var i: Int = 0;
                var n: Int = vertices.length;
                while (i < n) {
                    vertices[i] *= this.scale;
                    i++;
                }
            }
            attachment.vertices = vertices;
        } else {
            var weights: Array<Float> = [];
            var bones: Array<Int> = [];
            var i: Int = 0;
            var n: Int = vertices.length;
            while (i < n) {
                var boneCount: Int = Std.int(vertices[i++]);
                bones.push(boneCount);
                var nn: Int = i + boneCount * 4;
                while (i < nn) {
                    bones.push(Std.int(vertices[i]));
                    weights.push(vertices[i + 1] * this.scale);
                    weights.push(vertices[i + 2] * this.scale);
                    weights.push(vertices[i + 3]);
                    i += 4;
                }
            }
            attachment.bones = bones;
            attachment.vertices = weights;
        }
    }

    extern inline function readAnimation(map: spine.support.utils.JsonValue, name: String, skeletonData: spine.SkeletonData): Void {
        var scale: Float = this.scale;
        var empty: Array<spine.Timeline> = [];
        var timelines: Array<spine.Timeline> = empty;
        var duration: Float = 0;
        var slotMap: spine.support.utils.JsonValue = map.getChild("slots");
        while (slotMap != null) {
            var slot: spine.SlotData = skeletonData.findSlot(slotMap.name);
            if (slot == null) {
                throw new spine.support.utils.SerializationException("Slot not found: " + slotMap.name, null);
            }
            var timelineMap: spine.support.utils.JsonValue = slotMap.child;
            while (timelineMap != null) {
                var timelineName: String = timelineMap.name;
                if (timelineName == "attachment") {
                    var timeline: spine.Animation.AttachmentTimeline = new spine.Animation.AttachmentTimeline(timelineMap.size);
                    timeline.slotIndex = slot.index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        timeline.setFrame(frameIndex++, valueMap.getFloat("time"), valueMap.getString("name", null));
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[timeline.getFrameCount() - 1]);
                } else if (timelineName == "color") {
                    var timeline: spine.Animation.ColorTimeline = new spine.Animation.ColorTimeline(timelineMap.size);
                    timeline.slotIndex = slot.index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        var color: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(valueMap.getString("color", null));
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), color.r, color.g, color.b, color.a);
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 5]);
                } else if (timelineName == "twoColor") {
                    var timeline: spine.Animation.TwoColorTimeline = new spine.Animation.TwoColorTimeline(timelineMap.size);
                    timeline.slotIndex = slot.index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        var light: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(valueMap.getString("light", null));
                        var dark: spine.support.graphics.Color = spine.support.graphics.Color.valueOf(valueMap.getString("dark", null));
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), light.r, light.g, light.b, light.a, dark.r, dark.g, dark.b);
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 8]);
                } else {
                    throw new spine.support.error.RuntimeException("Invalid timeline type for a slot: " + timelineName + " (" + slotMap.name + ")");
                }
                timelineMap = timelineMap.next;
            }
            slotMap = slotMap.next;
        }
        var boneMap: spine.support.utils.JsonValue = map.getChild("bones");
        while (boneMap != null) {
            var bone: spine.BoneData = skeletonData.findBone(boneMap.name);
            if (bone == null) {
                throw new spine.support.utils.SerializationException("Bone not found: " + boneMap.name, null);
            }
            var timelineMap: spine.support.utils.JsonValue = boneMap.child;
            while (timelineMap != null) {
                var timelineName: String = timelineMap.name;
                if (timelineName == "rotate") {
                    var timeline: spine.Animation.RotateTimeline = new spine.Animation.RotateTimeline(timelineMap.size);
                    timeline.boneIndex = bone.index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), valueMap.getFloat("angle"));
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 2]);
                } else if (timelineName == "translate" || timelineName == "scale" || timelineName == "shear") {
                    var timeline: spine.Animation.TranslateTimeline = null;
                    var timelineScale: Float = 1;
                    if (timelineName == "scale") {
                        timeline = new spine.Animation.ScaleTimeline(timelineMap.size);
                    } else if (timelineName == "shear") {
                        timeline = new spine.Animation.ShearTimeline(timelineMap.size);
                    } else {
                        timeline = new spine.Animation.TranslateTimeline(timelineMap.size);
                        timelineScale = scale;
                    }
                    timeline.boneIndex = bone.index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        var x: Float = valueMap.getFloat("x", 0);
                        var y: Float = valueMap.getFloat("y", 0);
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), x * timelineScale, y * timelineScale);
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 3]);
                } else {
                    throw new spine.support.error.RuntimeException("Invalid timeline type for a bone: " + timelineName + " (" + boneMap.name + ")");
                }
                timelineMap = timelineMap.next;
            }
            boneMap = boneMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = map.getChild("ik");
        while (constraintMap != null) {
            var constraint: spine.IkConstraintData = skeletonData.findIkConstraint(constraintMap.name);
            var timeline: spine.Animation.IkConstraintTimeline = new spine.Animation.IkConstraintTimeline(constraintMap.size);
            timeline.ikConstraintIndex = skeletonData.ikConstraints.indexOf(constraint);
            var frameIndex: Int = 0;
            var valueMap: spine.support.utils.JsonValue = constraintMap.child;
            while (valueMap != null) {
                timeline.setFrame(frameIndex, valueMap.getFloat("time"), valueMap.getFloat("mix", 1), valueMap.getBoolean("bendPositive", true) ? 1 : -1);
                this.readCurve(valueMap, timeline, frameIndex);
                frameIndex++;
                valueMap = valueMap.next;
            }
            timelines.push(timeline);
            duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 3]);
            constraintMap = constraintMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = map.getChild("transform");
        while (constraintMap != null) {
            var constraint: spine.TransformConstraintData = skeletonData.findTransformConstraint(constraintMap.name);
            var timeline: spine.Animation.TransformConstraintTimeline = new spine.Animation.TransformConstraintTimeline(constraintMap.size);
            timeline.transformConstraintIndex = skeletonData.transformConstraints.indexOf(constraint);
            var frameIndex: Int = 0;
            var valueMap: spine.support.utils.JsonValue = constraintMap.child;
            while (valueMap != null) {
                timeline.setFrame(frameIndex, valueMap.getFloat("time"), valueMap.getFloat("rotateMix", 1), valueMap.getFloat("translateMix", 1), valueMap.getFloat("scaleMix", 1), valueMap.getFloat("shearMix", 1));
                this.readCurve(valueMap, timeline, frameIndex);
                frameIndex++;
                valueMap = valueMap.next;
            }
            timelines.push(timeline);
            duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 5]);
            constraintMap = constraintMap.next;
        }
        var constraintMap: spine.support.utils.JsonValue = map.getChild("paths");
        while (constraintMap != null) {
            var data: spine.PathConstraintData = skeletonData.findPathConstraint(constraintMap.name);
            if (data == null) {
                throw new spine.support.utils.SerializationException("Path constraint not found: " + constraintMap.name, null);
            }
            var index: Int = skeletonData.pathConstraints.indexOf(data);
            var timelineMap: spine.support.utils.JsonValue = constraintMap.child;
            while (timelineMap != null) {
                var timelineName: String = timelineMap.name;
                if (timelineName == "position" || timelineName == "spacing") {
                    var timeline: spine.Animation.PathConstraintPositionTimeline = null;
                    var timelineScale: Float = 1;
                    if (timelineName == "spacing") {
                        timeline = new spine.Animation.PathConstraintSpacingTimeline(timelineMap.size);
                        if (data.spacingMode == spine.PathConstraintData.SpacingMode.length || data.spacingMode == spine.PathConstraintData.SpacingMode.fixed) {
                            timelineScale = scale;
                        }
                    } else {
                        timeline = new spine.Animation.PathConstraintPositionTimeline(timelineMap.size);
                        if (data.positionMode == spine.PathConstraintData.PositionMode.fixed) {
                            timelineScale = scale;
                        }
                    }
                    timeline.pathConstraintIndex = index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), valueMap.getFloat(timelineName, 0) * timelineScale);
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 2]);
                } else if (timelineName == "mix") {
                    var timeline: spine.Animation.PathConstraintMixTimeline = new spine.Animation.PathConstraintMixTimeline(timelineMap.size);
                    timeline.pathConstraintIndex = index;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), valueMap.getFloat("rotateMix", 1), valueMap.getFloat("translateMix", 1));
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[(timeline.getFrameCount() - 1) * 3]);
                }
                timelineMap = timelineMap.next;
            }
            constraintMap = constraintMap.next;
        }
        var deformMap: spine.support.utils.JsonValue = map.getChild("deform");
        while (deformMap != null) {
            var skin: spine.Skin = skeletonData.findSkin(deformMap.name);
            if (skin == null) {
                throw new spine.support.utils.SerializationException("Skin not found: " + deformMap.name, null);
            }
            var slotMap: spine.support.utils.JsonValue = deformMap.child;
            while (slotMap != null) {
                var slot: spine.SlotData = skeletonData.findSlot(slotMap.name);
                if (slot == null) {
                    throw new spine.support.utils.SerializationException("Slot not found: " + slotMap.name, null);
                }
                var timelineMap: spine.support.utils.JsonValue = slotMap.child;
                while (timelineMap != null) {
                    var attachment: spine.attachments.VertexAttachment = cast(skin.getAttachment(slot.index, timelineMap.name), spine.attachments.VertexAttachment);
                    if (attachment == null) {
                        throw new spine.support.utils.SerializationException("Deform attachment not found: " + timelineMap.name, null);
                    }
                    var weighted: Bool = attachment.bones != null;
                    var vertices: Array<Float> = attachment.vertices;
                    var deformLength: Int = weighted ? Std.int(vertices.length / 3 * 2) : vertices.length;
                    var timeline: spine.Animation.DeformTimeline = new spine.Animation.DeformTimeline(timelineMap.size);
                    timeline.slotIndex = slot.index;
                    timeline.attachment = attachment;
                    var frameIndex: Int = 0;
                    var valueMap: spine.support.utils.JsonValue = timelineMap.child;
                    while (valueMap != null) {
                        var deform: Array<Float> = null;
                        var verticesValue: spine.support.utils.JsonValue = valueMap.get("vertices");
                        if (verticesValue == null) {
                            deform = weighted ? spine.support.utils.Array.createFloatArray(deformLength) : vertices;
                        } else {
                            deform = spine.support.utils.Array.createFloatArray(deformLength);
                            var start: Int = valueMap.getInt("offset", 0);
                            spine.support.utils.Array.copy(verticesValue.asFloatArray(), 0, deform, start, verticesValue.size);
                            if (scale != 1) {
                                var i: Int = start;
                                var n: Int = i + verticesValue.size;
                                while (i < n) {
                                    deform[i] *= scale;
                                    i++;
                                }
                            }
                            if (!weighted) {
                                var i: Int = 0;
                                while (i < deformLength) {
                                    deform[i] += vertices[i];
                                    i++;
                                }
                            }
                        }
                        timeline.setFrame(frameIndex, valueMap.getFloat("time"), deform);
                        this.readCurve(valueMap, timeline, frameIndex);
                        frameIndex++;
                        valueMap = valueMap.next;
                    }
                    timelines.push(timeline);
                    duration = Math.max(duration, timeline.frames[timeline.getFrameCount() - 1]);
                    timelineMap = timelineMap.next;
                }
                slotMap = slotMap.next;
            }
            deformMap = deformMap.next;
        }
        var drawOrdersMap: spine.support.utils.JsonValue = map.get("drawOrder");
        if (drawOrdersMap == null) {
            drawOrdersMap = map.get("draworder");
        }
        if (drawOrdersMap != null) {
            var timeline: spine.Animation.DrawOrderTimeline = new spine.Animation.DrawOrderTimeline(drawOrdersMap.size);
            var slotCount: Int = skeletonData.slots.length;
            var frameIndex: Int = 0;
            var drawOrderMap: spine.support.utils.JsonValue = drawOrdersMap.child;
            while (drawOrderMap != null) {
                var drawOrder: Array<Int> = null;
                var offsets: spine.support.utils.JsonValue = drawOrderMap.get("offsets");
                if (offsets != null) {
                    drawOrder = spine.support.utils.Array.createIntArray(slotCount);
                    var i: Int = slotCount - 1;
                    while (i >= 0) {
                        drawOrder[i] = -1;
                        i--;
                    }
                    var unchanged: Array<Int> = spine.support.utils.Array.createIntArray(slotCount - offsets.size);
                    var originalIndex: Int = 0;
                    var unchangedIndex: Int = 0;
                    var offsetMap: spine.support.utils.JsonValue = offsets.child;
                    while (offsetMap != null) {
                        var slot: spine.SlotData = skeletonData.findSlot(offsetMap.getString("slot", null));
                        if (slot == null) {
                            throw new spine.support.utils.SerializationException("Slot not found: " + offsetMap.getString("slot", null), null);
                        }
                        while (originalIndex != slot.index) {
                            unchanged[unchangedIndex++] = originalIndex++;
                        }
                        drawOrder[originalIndex + offsetMap.getInt("offset")] = originalIndex++;
                        offsetMap = offsetMap.next;
                    }
                    while (originalIndex < slotCount) {
                        unchanged[unchangedIndex++] = originalIndex++;
                    }
                    var i: Int = slotCount - 1;
                    while (i >= 0) {
                        if (drawOrder[i] == -1) {
                            drawOrder[i] = unchanged[--unchangedIndex];
                        }
                        i--;
                    }
                }
                timeline.setFrame(frameIndex++, drawOrderMap.getFloat("time"), drawOrder);
                drawOrderMap = drawOrderMap.next;
            }
            timelines.push(timeline);
            duration = Math.max(duration, timeline.frames[timeline.getFrameCount() - 1]);
        }
        var eventsMap: spine.support.utils.JsonValue = map.get("events");
        if (eventsMap != null) {
            var timeline: spine.Animation.EventTimeline = new spine.Animation.EventTimeline(eventsMap.size);
            var frameIndex: Int = 0;
            var eventMap: spine.support.utils.JsonValue = eventsMap.child;
            while (eventMap != null) {
                var eventData: spine.EventData = skeletonData.findEvent(eventMap.getString("name", null));
                if (eventData == null) {
                    throw new spine.support.utils.SerializationException("Event not found: " + eventMap.getString("name", null), null);
                }
                var event: spine.Event = new spine.Event(eventMap.getFloat("time"), eventData);
                event.intValue = eventMap.getInt("int", eventData.intValue);
                event.floatValue = eventMap.getFloat("float", eventData.floatValue);
                event.stringValue = eventMap.getString("string", eventData.stringValue);
                timeline.setFrame(frameIndex++, event);
                eventMap = eventMap.next;
            }
            timelines.push(timeline);
            duration = Math.max(duration, timeline.frames[timeline.getFrameCount() - 1]);
        }
        skeletonData.animations.push(new spine.Animation(name, timelines, duration));
    }

    extern public inline function readCurve(map: spine.support.utils.JsonValue, timeline: spine.Animation.CurveTimeline, frameIndex: Int): Void {
        var curve: spine.support.utils.JsonValue = map.get("curve");
        if (curve == null) {
            return;
        }
        if (curve.isString() && curve.asString() == "stepped") {
            timeline.setStepped(frameIndex);
        } else if (curve.isArray()) {
            timeline.setCurve(frameIndex, curve.getFloat(0), curve.getFloat(1), curve.getFloat(2), curve.getFloat(3));
        } else {
            var cx1: Float = curve.asFloat();
            var cy1: Float = map.getFloat("c2", 0);
            var cx2: Float = map.getFloat("c3", 1);
            var cy2: Float = map.getFloat("c4", 1);
            timeline.setCurve(frameIndex, cx1, cy1, cx2, cy2);
        }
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
