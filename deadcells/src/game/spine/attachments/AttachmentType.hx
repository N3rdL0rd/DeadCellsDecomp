// This file has been completely decompiled.
package spine.attachments;

@:enum abstract AttachmentType(Int) from Int to Int {
    var region = 0;
    var boundingbox = 1;
    var mesh = 2;
    var linkedmesh = 3;
    var path = 4;
    var point = 5;
    var clipping = 6;
}

extern class AttachmentType_enum {
    public static inline function valueOf(value: String): AttachmentType {
        return switch (value) {
            case "region": AttachmentType.region;
            case "boundingbox": AttachmentType.boundingbox;
            case "mesh": AttachmentType.mesh;
            case "linkedmesh": AttachmentType.linkedmesh;
            case "path": AttachmentType.path;
            case "point": AttachmentType.point;
            case "clipping": AttachmentType.clipping;
            default: AttachmentType.region;
        }
    }
}
