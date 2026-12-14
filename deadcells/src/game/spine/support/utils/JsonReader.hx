// This file has been completely decompiled.
package spine.support.utils;

class JsonReader {
    public function new() {
    }

    public function parse(file: spine.support.files.FileHandle): spine.support.utils.JsonValue {
        return new spine.support.utils.JsonValue.JsonDynamic((@:privateAccess (@:privateAccess new haxe.format.JsonParser(file.getContent())).doParse()));
    }
}
