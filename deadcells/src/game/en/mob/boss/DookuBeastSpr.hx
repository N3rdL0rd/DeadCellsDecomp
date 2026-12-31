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
        var img: hxd.res.Image = hxd.Res.anims.dookuBeast.dookuBeast_png;
        var satlas: hxd.res.Resource = hxd.Res.anims.dookuBeast.dookuBeast_satlas;
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var animAtlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(animAtlasData, animLoader);
        var json: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(animAtlas));
        json.scale = 1.2;
        var jsonFile: hxd.res.Resource = hxd.Res.anims.dookuBeast.dookuBeast_json;
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = json.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, dooku.spr);
        this.anim.state.listeners.push(this);
        if (this.dooku.cd == null || !this.dooku.cd.has("dead")) {
            this.anim.state.setAnimationByName(0, "idle", true);
        }
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.y = ry;
        var glowAnimationMask: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: this.baseColor, animationTextureMask: glowAnimationMask, animationSpeed: 0.25, animationScale: new h3d.Vector(1.0 / glowAnimationMask.width, 1.0 / glowAnimationMask.height) }];
        this.glowShader = new GlowKey(colorsData);
        (cast this.anim.addShader(this.glowShader) : GlowKey);
        this.headBone = this.getSpecificBone("headB");
        this.leftHandBone = this.getSpecificBone("handLeftB");
    }

    public function update(): Void {
        this.anim.advanceTime(this.dooku._level.tmod / 60.0);
        if (this.dooku.cd.has("lerpingGlowColor")) {
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.glowShader.getGlowData(0);
            var glowDataInner: Int = glowData.inner;
            var targetInnerColor: Int = this.targetInnerColor;
            var value: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var red: Float = (glowDataInner >>> 16 : UInt);
            var mixedRed: Float = red + (((targetInnerColor >>> 16 : UInt)) - red) * value;
            var green: Float = (glowDataInner >>> 8 & 255 : UInt);
            var mixedGreen: Float = green + (((targetInnerColor >>> 8 & 255 : UInt)) - green) * value;
            var value6: Float = (glowDataInner & 255 : UInt);
            var mixedBlue: Float = value6 + (((targetInnerColor & 255 : UInt)) - value6) * value;
            glowData.inner = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0)));
            var glowDataOuter: Int = cast(glowData.outer, Int);
            var targetOuterColor: Int = this.targetOuterColor;
            var value8: Float = this.colorLerpSpeed * (this.dooku._level.tmod / 60.0);
            var red2: Float = (glowDataOuter >>> 16 : UInt);
            var mixedRed2: Float = red2 + (((targetOuterColor >>> 16 : UInt)) - red2) * value8;
            var green2: Float = (glowDataOuter >>> 8 & 255 : UInt);
            var mixedGreen2: Float = green2 + (((targetOuterColor >>> 8 & 255 : UInt)) - green2) * value8;
            var value13: Float = (glowDataOuter & 255 : UInt);
            var mixedBlue2: Float = value13 + (((targetOuterColor & 255 : UInt)) - value13) * value8;
            glowData.outer = Std.int((mixedRed2 > 0.0 ? mixedRed2 + 0.5 : (mixedRed2 < 0.0 ? mixedRed2 - 0.5 : 0.0))) << 16 | Std.int((mixedGreen2 > 0.0 ? mixedGreen2 + 0.5 : (mixedGreen2 < 0.0 ? mixedGreen2 - 0.5 : 0.0))) << 8 | Std.int((mixedBlue2 > 0.0 ? mixedBlue2 + 0.5 : (mixedBlue2 < 0.0 ? mixedBlue2 - 0.5 : 0.0)));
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
        dookuCd.setF("lerpingGlowColor", 3.0 * this.dooku.cd.baseFps, false);
    }

    public function lerpGlowColorTo(innerColor: Int, outerColor: Int, lerpSpeed: Float = 3.0, power: Float = 2.0): Void {
        this.targetInnerColor = innerColor;
        this.targetOuterColor = outerColor;
        this.colorLerpSpeed = lerpSpeed;
        this.glowPower = power;
        var dookuCd: tool.Cooldown = this.dooku.cd;
        dookuCd.setF("lerpingGlowColor", 3.0 * this.dooku.cd.baseFps, false);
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
