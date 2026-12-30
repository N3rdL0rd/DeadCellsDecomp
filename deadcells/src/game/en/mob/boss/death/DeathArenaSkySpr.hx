// This file has been completely decompiled.
package en.mob.boss.death;
class DeathArenaSkySpr implements hxbit.Serializable implements spine.AnimationState.AnimationStateListener {
    public var parallax: Parallax;
    public var offsetX: Float;
    public var offsetY: Float;
    public var anim: spine.SpineAnimation;
    public function new(parallax_: Parallax, inf: Rows.LevelParallaxRow) {
        this.parallax = parallax_;
        this.offsetX = cast(inf.props.offsetX, Float);
        this.offsetY = cast(inf.props.offsetY, Float);
        var image: hxd.res.Image = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/adeleArena/skeleton.png", hxd.res.Image); }) : hxd.res.Image);
        var atlasFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/adeleArena/skeleton.satlas", hxd.res.Resource); });
        var textureLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, image.toTile());
        var atlasText: String = atlasFile.entry.getText();
        var atlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(atlasText, textureLoader);
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(atlas));
        skeletonJson.scale = 1.0;
        var jsonFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/adeleArena/skeleton.json", hxd.res.Resource); });
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = skeletonJson.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, null);
        this.anim.state.listeners.push(this);
        this.anim.state.setAnimationByName(0, "animation", true);
        this.anim.set_visible(true);
    }

    public function update(dt: Float): Void {
        var parallaxBounds: h2d.col.Bounds = this.parallax.bounds;
        var x0: Float = this.parallax.x / (parallaxBounds.xMax - parallaxBounds.xMin) * this.parallax.vwid + this.parallax.view.x - this.parallax.vwid * 0.5;
        var x1: Float = this.parallax.x;
        var parallaxBounds2: h2d.col.Bounds = this.parallax.bounds;
        var y0: Float = this.parallax.y / (parallaxBounds2.yMax - parallaxBounds2.yMin) * this.parallax.vhei + this.parallax.view.y - this.parallax.vhei * 0.5;
        var y1: Float = this.parallax.y;
        var anim2: spine.SpineAnimation = this.anim;
        var var53: Float = Math.round((x1 - x0) * this.parallax.scrollX + x0) + this.offsetX;
        anim2.x = var53;
        var anim3: spine.SpineAnimation = this.anim;
        var var63: Float = Math.round((y1 - y0) * this.parallax.scrollY + y0) + this.offsetY;
        anim3.y = var63;
        this.anim.advanceTime(dt);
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
    }

}
