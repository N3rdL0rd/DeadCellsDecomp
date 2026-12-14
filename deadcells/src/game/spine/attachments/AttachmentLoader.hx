// This file has been completely decompiled.
package spine.attachments;

interface AttachmentLoader {
    function newRegionAttachment(a0: spine.Skin, a1: String, a2: String): spine.attachments.RegionAttachment;
    function newPointAttachment(a0: spine.Skin, a1: String): spine.attachments.PointAttachment;
    function newPathAttachment(a0: spine.Skin, a1: String): spine.attachments.PathAttachment;
    function newMeshAttachment(a0: spine.Skin, a1: String, a2: String): spine.attachments.MeshAttachment;
    function newClippingAttachment(a0: spine.Skin, a1: String): spine.attachments.ClippingAttachment;
    function newBoundingBoxAttachment(a0: spine.Skin, a1: String): spine.attachments.BoundingBoxAttachment;
}
