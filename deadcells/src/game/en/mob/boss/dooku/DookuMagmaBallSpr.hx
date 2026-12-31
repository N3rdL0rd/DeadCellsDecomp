// This file has been completely decompiled.
package en.mob.boss.dooku;
class DookuMagmaBallSpr implements hxbit.Serializable implements spine.AnimationState.AnimationStateListener {
    @:s public var rx: Float;
    @:s public var ry: Float;
    @:s public var magmaBall: en.mob.boss.dooku.DookuMagmaBall;
    public var anim: spine.SpineAnimation;

    public function new(magmaBall: en.mob.boss.dooku.DookuMagmaBall, rx: Float, ry: Float) {
        this.magmaBall = magmaBall;
        this.rx = rx;
        this.ry = ry;
        var img: hxd.res.Image = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.png", hxd.res.Image); }) : hxd.res.Image);
        var satlas: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.satlas", hxd.res.Resource); });
        var animLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, img.toTile());
        var animAtlasData: String = satlas.entry.getText();
        var animAtlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(animAtlasData, animLoader);
        var json: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(animAtlas));
        json.scale = 1.0;
        var jsonFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.json", hxd.res.Resource); });
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = json.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, magmaBall.spr);
        this.anim.state.listeners.push(this);
        this.anim.state.setAnimationByName(0, "idle", true);
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.y = ry;
    }

    public function update(): Void {
        this.anim.advanceTime(this.magmaBall._level.tmod / 60.0);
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
