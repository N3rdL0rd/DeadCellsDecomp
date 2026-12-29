// This file has been completely decompiled.
package en.mob.boss.dooku;
class DookuMagmaBallSpr implements hxbit.Serializable implements spine.AnimationStateListener {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.dooku.DookuMagmaBallSpr);

    public var rx: Float;
    public var ry: Float;
    public var magmaBall: en.mob.boss.dooku.DookuMagmaBall;
    public var anim: spine.SpineAnimation;
    public var __uid: Int;

    public function new(magmaBall: en.mob.boss.dooku.DookuMagmaBall, rx: Float, ry: Float) {
        this.__uid = hxbit.Serializer.SEQ << 24 | ++hxbit.Serializer.UID;
        this.magmaBall = magmaBall;
        this.rx = rx;
        this.ry = ry;
        var image: hxd.res.Image = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.png", hxd.res.Image); }) : hxd.res.Image);
        var atlasFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.satlas", hxd.res.Resource); });
        var textureLoader: spine.HeapsTextureLoader = new spine.HeapsTextureLoader(null, image.toTile());
        var atlasText: String = atlasFile.entry.getText();
        var atlas: spine.support.graphics.TextureAtlas = new spine.support.graphics.TextureAtlas(atlasText, textureLoader);
        var skeletonJson: spine.SkeletonJson = new spine.SkeletonJson(new spine.attachments.AtlasAttachmentLoader(atlas));
        skeletonJson.scale = 1.0;
        var jsonFile: hxd.res.Resource = cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuMagmaBall/dookuMagmaBall.json", hxd.res.Resource); });
        var handle: spine.HeapsSkeletonFileHandle = new spine.HeapsSkeletonFileHandle(null, jsonFile);
        var animData: spine.SkeletonData = skeletonJson.readSkeletonData(handle);
        this.anim = new spine.SpineAnimation(animData, null, magmaBall.spr);
        this.anim.state.listeners.push(this);
        this.anim.state.setAnimationByName(0, "idle", true);
        this.anim.set_visible(true);
        var anim2: spine.SpineAnimation = this.anim;
        anim2.posChanged = true;
        anim2.x = rx;
        var anim3: spine.SpineAnimation = this.anim;
        anim3.posChanged = true;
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

    public function getCLID(): Int {
        return en.mob.boss.dooku.DookuMagmaBallSpr.__clid;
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
        __ctx.addKnownRef(this.magmaBall);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("rx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("magmaBall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.dooku.DookuMagmaBall"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.dooku.DookuMagmaBallSpr.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ry = float2;
        this.magmaBall = (cast __ctx.getRef(en.mob.boss.dooku.DookuMagmaBall, en.mob.boss.dooku.DookuMagmaBall.__clid) : en.mob.boss.dooku.DookuMagmaBall);
    }
}
