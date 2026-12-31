// This file has been completely decompiled.
package en.mob.boss;

import shader.GlowKey;

class DookuBeastSpr implements hxbit.Serializable implements spine.AnimationState.AnimationStateListener {
    @:s public var rx: Float;
    @:s public var ry: Float;
    @:s public var dooku: en.mob.boss.DookuBeast;
    public var anim: spine.SpineAnimation;
    public var headBone: spine.Bone;
    public var leftHandBone: spine.Bone;
    public var glowShader: GlowKey;
    public var baseColor: Int = 2529687;
    public var targetInnerColor: Int = 2529687;
    public var targetOuterColor: Int = 2529687;
    public var colorLerpSpeed: Float = 3.0;
    public var glowPower: Float = 1.0;

    public function new(dooku: en.mob.boss.DookuBeast, rx: Float, ry: Float) {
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
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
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
            var targetInnerColor: Int = this.targetInnerColor;
            var value: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var value2: Float = (glowDataInner >>> 16 : UInt);
            var value3: Float = value2 + (((targetInnerColor >>> 16 : UInt)) - value2) * value;
            var value4: Float = (glowDataInner >>> 8 & 255 : UInt);
            var value5: Float = value4 + (((targetInnerColor >>> 8 & 255 : UInt)) - value4) * value;
            var value6: Float = (glowDataInner & 255 : UInt);
            var value7: Float = value6 + (((targetInnerColor & 255 : UInt)) - value6) * value;
            glowData.inner = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
            var glowDataOuter: Int = cast(glowData.outer, Int);
            var targetOuterColor: Int = this.targetOuterColor;
            var value8: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var value9: Float = (glowDataOuter >>> 16 : UInt);
            var value10: Float = value9 + (((targetOuterColor >>> 16 : UInt)) - value9) * value8;
            var value11: Float = (glowDataOuter >>> 8 & 255 : UInt);
            var value12: Float = value11 + (((targetOuterColor >>> 8 & 255 : UInt)) - value11) * value8;
            var value13: Float = (glowDataOuter & 255 : UInt);
            var value14: Float = value13 + (((targetOuterColor & 255 : UInt)) - value13) * value8;
            glowData.outer = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) << 16 | Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) << 8 | Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0)));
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
                        var current: spine.AnimationState.TrackEntry = this.anim.state.getCurrent(0);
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
}
