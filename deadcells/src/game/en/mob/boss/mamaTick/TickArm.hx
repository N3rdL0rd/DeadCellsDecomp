// This file has been completely decompiled.
package en.mob.boss.mamaTick;

import tool.skill.OldSkill;
import level.LevelDisp;
import level.disp.SwampHeart;
import libs.heaps.HParticle;
import shader.GlowKey;

class TickArm implements hxbit.Serializable implements spine.AnimationState.AnimationStateListener {
    public static var _atks: std.Array<String>;

    @:s public var rx: Float;
    @:s public var ry: Float;
    @:s public var mama: en.mob.boss.MamaTick;
    public var anim: spine.SpineAnimation;
    public var glowShader: GlowKey;

    public function new(mama: en.mob.boss.MamaTick, rx: Float, ry: Float, isBack: Bool = false) {
        this.mama = mama;
        this.rx = rx;
        this.ry = ry;
        var image: hxd.res.Image = (isBack ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/mama_arms_back/skeleton.png", hxd.res.Image); }) : hxd.res.Image) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/mama_arms/skeleton.png", hxd.res.Image); }) : hxd.res.Image));
        var atlasFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/mama_arms/skeleton.satlas", hxd.res.Resource); });
        var textureLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, image.toTile());
        var atlasText: String = atlasFile.entry.getText();
        var atlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(atlasText, textureLoader);
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(atlas));
        skeletonJson.scale = 0.7;
        var jsonFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/mama_arms/skeleton.json", hxd.res.Resource); });
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = skeletonJson.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, mama != null ? mama.spr : null);
        this.anim.state.listeners.push(this);
        this.anim.state.setAnimationByName(0, "idle", false);
        this.anim.set_visible(false);
        var colorsData: std.Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 10178815, outer: 7938041 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        (cast this.anim.addShader(this.glowShader) : GlowKey);
        if (mama == null) {
            var anim2: spine.SpineAnimation = this.anim;
            anim2.x = rx;
            var anim3: spine.SpineAnimation = this.anim;
            anim3.y = ry;
        }
    }

    public function setGlowColors(inner: Int, outer: Int): Void {
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = { inner: inner, outer: cast outer };
        var colorsData: std.Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.glowShader.setGlowDatas(colorsData);
    }

    public function announce(): Void {
        this.setGlowColors(12543488, 9908224);
    }

    public function stopAnnounce(): Void {
        this.setGlowColors(10178815, 7938041);
    }

    public function update(): Void {
        if (this.mama != null) {
            var anim2: spine.SpineAnimation = this.anim;
            anim2.x = this.mama.dir * (this.rx - this.mama.spr.x);
            var anim3: spine.SpineAnimation = this.anim;
            anim3.y = this.mama.lastWaterY - this.mama.spr.y + this.ry;
            this.anim.advanceTime(this.mama._level.tmod / 60.0);
        } else {
            this.anim.advanceTime(0.016666666666666666);
        }
    }

    public function isPlayingAny(names: std.Array<String>): Bool {
                var current: spine.AnimationState.TrackEntry = this.anim.state.getCurrent(0);
        return names.indexOf(current.animation.name, null) >= 0;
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
        if (entry.animation.name == "atk4" && event.data.name == "hit") {
            var px: Float = this.rx + this.mama.dir * 24 * 3.16;
            var py: Float = this.mama.lastWaterY + this.ry + 132.0;
            var fx2: Fx = this.mama._level.fx;
            var lDisp: LevelDisp = this.mama._level.lDisp;
            var p: HParticle = fx2.playMamaAnim(Std.downcast(lDisp, SwampHeart).mTickVfxNormal, "fxMamaTickAtk4", px, py, this.mama.dir, 0.7, 1.0);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(pT.height);
            p.animXr = 0.5;
            p.animYr = 1.0;
            var x: Float = this.rx + this.mama.dir * 24 * 5;
            var y: Float = this.mama.lastWaterY;
            this.mama._level.fx.waterHeavyHit(x, y);
            this.mama._level.fx.landDirt(x, y);
            this.mama._level.viewport.shakeS(0.0, 0.8, 0.3);
            var oldSkill: OldSkill = this.mama.getOldSkill("harvest");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "harvest";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).playReleaseSfx(null, null);
        }
    }

    public function complete(entry: spine.AnimationState.TrackEntry): Void {
        var animationName: String = entry.animation.name;
        switch (animationName) {
            case "appear", "atk2":
                this.anim.state.setAnimationByName(0, "idle", true);
            case "idleLoadAtk2":
                this.anim.state.setAnimationByName(0, "loadAtk2", true);
            case "idleLoadAtk3":
                this.anim.state.setAnimationByName(0, "loadAtk3", true);
            case "idleLoadAtk4":
                this.anim.state.setAnimationByName(0, "loadAtk4", true);
            case "atk1", "disappear", "wallDisappear1", "wallDisappear2":
                this.anim.set_visible(false);
        }
    }
}
