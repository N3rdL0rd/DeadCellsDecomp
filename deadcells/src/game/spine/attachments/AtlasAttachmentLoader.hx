// This file has been completely decompiled.
package spine.attachments;

@SuppressWarnings("javadoc") class AtlasAttachmentLoader implements spine.attachments.AttachmentLoader {
    public var atlas: spine.support.graphics.TextureAtlas;

    public function new(atlas: spine.support.graphics.TextureAtlas) {
        if (atlas == null) {
            throw new spine.support.error.IllegalArgumentException("atlas cannot be null.");
        }
        this.atlas = atlas;
    }

    public function newRegionAttachment(skin: spine.Skin, name: String, path: String): spine.attachments.RegionAttachment {
        var region: spine.support.graphics.TextureAtlas.AtlasRegion = this.atlas.findRegion(path);
        if (region == null) {
            throw new spine.support.error.RuntimeException('Region not found in atlas: $path (region attachment: $name)');
        }
        var attachment: spine.attachments.RegionAttachment = new spine.attachments.RegionAttachment(name);
        if (region == null) {
            throw new spine.support.error.IllegalArgumentException("region cannot be null.");
        }
        attachment.region = region;
        var attachmentUvs: Array<Float> = attachment.uvs;
        if (Std.is(region, spine.support.graphics.TextureAtlas.AtlasRegion) && region.rotate) {
            attachmentUvs[4] = region.u;
            attachmentUvs[5] = region.v2;
            attachmentUvs[6] = region.u;
            attachmentUvs[7] = region.v;
            attachmentUvs[0] = region.u2;
            attachmentUvs[1] = region.v;
            attachmentUvs[2] = region.u2;
            attachmentUvs[3] = region.v2;
        } else {
            attachmentUvs[2] = region.u;
            attachmentUvs[3] = region.v2;
            attachmentUvs[4] = region.u;
            attachmentUvs[5] = region.v;
            attachmentUvs[6] = region.u2;
            attachmentUvs[7] = region.v;
            attachmentUvs[0] = region.u2;
            attachmentUvs[1] = region.v2;
        }
        return attachment;
    }

    public function newMeshAttachment(skin: spine.Skin, name: String, path: String): spine.attachments.MeshAttachment {
        var region: spine.support.graphics.TextureAtlas.AtlasRegion = this.atlas.findRegion(path);
        if (region == null) {
            throw new spine.support.error.RuntimeException('Region not found in atlas: $path (mesh attachment: $name)');
        }
        var attachment: spine.attachments.MeshAttachment = new spine.attachments.MeshAttachment(name);
        if (region == null) {
            throw new spine.support.error.IllegalArgumentException("region cannot be null.");
        }
        attachment.region = region;
        return attachment;
    }

    public function newBoundingBoxAttachment(skin: spine.Skin, name: String): spine.attachments.BoundingBoxAttachment {
        return new spine.attachments.BoundingBoxAttachment(name);
    }

    public function newClippingAttachment(skin: spine.Skin, name: String): spine.attachments.ClippingAttachment {
        return new spine.attachments.ClippingAttachment(name);
    }

    public function newPathAttachment(skin: spine.Skin, name: String): spine.attachments.PathAttachment {
        return new spine.attachments.PathAttachment(name);
    }

    public function newPointAttachment(skin: spine.Skin, name: String): spine.attachments.PointAttachment {
        return new spine.attachments.PointAttachment(name);
    }
}
