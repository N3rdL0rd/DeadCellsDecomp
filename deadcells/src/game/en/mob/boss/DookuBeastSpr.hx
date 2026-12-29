// This file has been completely decompiled.
package en.mob.boss;

import shader.GlowKey;

class DookuBeastSpr implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.DookuBeastSpr);

    public var rx: Float;
    public var ry: Float;
    public var dooku: en.mob.boss.DookuBeast;
    public var anim: spine.SpineAnimation;
    public var headBone: spine.Bone;
    public var leftHandBone: spine.Bone;
    public var glowShader: GlowKey;
    public var baseColor: Int;
    public var targetInnerColor: Int;
    public var targetOuterColor: Int;
    public var colorLerpSpeed: Float;
    public var glowPower: Float;
    public var __uid: Int;

    public function new(dooku: en.mob.boss.DookuBeast, rx: Float, ry: Float) {
        this.__uid = hxbit.Serializer.SEQ << 24 | ++hxbit.Serializer.UID;
        this.glowPower = 1.0;
        this.colorLerpSpeed = 3.0;
        this.targetOuterColor = 2529687;
        this.targetInnerColor = 2529687;
        this.baseColor = 2529687;
        this.dooku = dooku;
        this.rx = rx;
        this.ry = ry;
        var image: hxd.res.Image = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.png", hxd.res.Image); }) : hxd.res.Image);
        var atlasFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.satlas", hxd.res.Resource); });
        var textureLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, image.toTile());
        var atlasText: String = atlasFile.entry.getText();
        var atlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(atlasText, textureLoader);
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(atlas));
        skeletonJson.scale = 1.2;
        var jsonFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.json", hxd.res.Resource); });
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = skeletonJson.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, dooku.spr);
        this.anim.state.listeners.push(this);
        if (this.dooku.cd == null || !this.dooku.cd.fastCheck.exists(1629487104)) {
            this.anim.state.setAnimationByName(0, "idle", true);
        }
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.posChanged = true;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.posChanged = true;
        anim3.y = ry;
        var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: this.baseColor, animationTextureMask: glowAnimationMask, animationSpeed: 0.25, animationScale: new h3d.Vector(1.0 / glowAnimationMask.width, 1.0 / glowAnimationMask.height) }];
        this.glowShader = new GlowKey(colorsData);
        (cast this.anim.addShader(this.glowShader) : GlowKey);
        this.headBone = this.getSpecificBone("headB");
        this.leftHandBone = this.getSpecificBone("handLeftB");
    }

    public function update(): Void {
        this.anim.advanceTime(this.dooku._level.tmod / 60.0);
        if (this.dooku.cd.fastCheck.exists(1631584256)) {
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.glowShader.getGlowData(0);
            var glowDataInner: Int = glowData.inner;
            var targetInnerColor2: Int = this.targetInnerColor;
            var var47: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var var48: Float = (glowDataInner >>> 16 : UInt);
            var var53: Float = var48 + (((targetInnerColor2 >>> 16 : UInt)) - var48) * var47;
            var var58: Float = (glowDataInner >>> 8 & 255 : UInt);
            var var18: Float = var58 + (((targetInnerColor2 >>> 8 & 255 : UInt)) - var58) * var47;
            var var67: Float = (glowDataInner & 255 : UInt);
            var var20: Float = var67 + (((targetInnerColor2 & 255 : UInt)) - var67) * var47;
            glowData.inner = Std.int((var53 > 0.0 ? var53 + 0.5 : (var53 < 0.0 ? var53 - 0.5 : 0.0))) << 16 | Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))) << 8 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0)));
            var glowDataOuter: Int = cast(glowData.outer, Int);
            var targetOuterColor2: Int = this.targetOuterColor;
            var var101: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var var103: Float = (glowDataOuter >>> 16 : UInt);
            var var108: Float = var103 + (((targetOuterColor2 >>> 16 : UInt)) - var103) * var101;
            var var113: Float = (glowDataOuter >>> 8 & 255 : UInt);
            var var28: Float = var113 + (((targetOuterColor2 >>> 8 & 255 : UInt)) - var113) * var101;
            var var122: Float = (glowDataOuter & 255 : UInt);
            var var30: Float = var122 + (((targetOuterColor2 & 255 : UInt)) - var122) * var101;
            glowData.outer = Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0))) << 16 | Std.int((var28 > 0.0 ? var28 + 0.5 : (var28 < 0.0 ? var28 - 0.5 : 0.0))) << 8 | Std.int((var30 > 0.0 ? var30 + 0.5 : (var30 < 0.0 ? var30 - 0.5 : 0.0)));
            glowData.power = this.glowPower;
            this.glowShader.setGlowDatas([glowData]);
        }
    }

    public function resetGlowToBaseColor(): Void {
        this.targetInnerColor = this.baseColor;
        this.targetOuterColor = this.baseColor;
        this.colorLerpSpeed = 3.0;
        this.glowPower = 1.0;
        var dookuCd: tool.Cooldown = this.dooku.cd;
        dookuCd._setF(1631584256, 3.0 * this.dooku.cd.baseFps, false);
    }

    public function lerpGlowColorTo(innerColor: Int, outerColor: Int, lerpSpeed: Float = 3.0, power: Float = 2.0): Void {
        this.targetInnerColor = innerColor;
        this.targetOuterColor = outerColor;
        this.colorLerpSpeed = lerpSpeed;
        this.glowPower = power;
        var dookuCd: tool.Cooldown = this.dooku.cd;
        dookuCd._setF(1631584256, 3.0 * this.dooku.cd.baseFps, false);
    }

    public function getSpecificBone(name: String): spine.Bone {
        for (b in this.anim.skeleton.getBones()) {
            if (b.data.name == name) {
                return b;
            }
        }
        return null;
    }

    public function setVisible(state: Bool): Void {
        this.anim.alpha = (state ? 1.0 : 0.0);
    }

    public function isPlaying(names: String): Bool {
        var state: spine.AnimationState = this.anim.state;
        var current: spine.AnimationState.TrackEntry = (state.tracks.length <= 0 ? null : state.tracks[0]);
        return names == current.animation.name;
    }

    public function start(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function interrupt(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function end(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function dispose(entry: spine.AnimationState.TrackEntry): Void {
    }

    public function event(entry: spine.AnimationState.TrackEntry, event: spine.Event): Void {
    }

    public function complete(entry: spine.AnimationState.TrackEntry): Void {
        this.dooku.onAnimEnd(entry.animation.name);
    }

    public function getCLID(): Int {
        return en.mob.boss.DookuBeastSpr.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var rx2: Float = this.rx;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), rx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, rx2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var ry2: Float = this.ry;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), ry2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ry2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        __ctx.addKnownRef(this.dooku);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("rx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dooku");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.DookuBeast"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.DookuBeastSpr.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.baseColor = 2529687;
        this.targetInnerColor = 2529687;
        this.targetOuterColor = 2529687;
        this.colorLerpSpeed = 3.0;
        this.glowPower = 1.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ry = float2;
        this.dooku = (cast __ctx.getRef(en.mob.boss.DookuBeast, en.mob.boss.DookuBeast.__clid) : en.mob.boss.DookuBeast);
    }
}
