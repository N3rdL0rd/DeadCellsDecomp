// This file has been completely decompiled.
package spine.support.extensions;

class FileExtensions {
    public static function nameWithoutExtension(file: spine.support.files.FileHandle): String {
        var name: String = file.path;
        var slashIndex: Int = name.lastIndexOf("/", null);
        if (slashIndex != -1) {
            name = name.substring(slashIndex, null);
        }
        var dotIndex: Int = name.lastIndexOf(".", null);
        if (dotIndex != -1) {
            name = name.substring(0, dotIndex);
        }
        return name;
    }
}
