// This file has been completely decompiled.
package spine;

class HeapsSkeletonFileHandle implements spine.support.files.FileHandle {
    public var path: String;
    public var data: String;

    public function new(path: String, res: hxd.res.Resource) {
        this.path = "";
        if (res != null) {
            var path1: String = res.entry.get_path();
            this.data = res.entry.getText();
        } else {
            this.path = path;
            this.data = hxd.Res.load(path).toText();
        }
    }

    public function getContent(): String {
        return this.data;
    }
}
