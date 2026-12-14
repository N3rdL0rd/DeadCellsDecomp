// This file has been completely decompiled.
package tool.utils;

class ResourceUtils {
    public static function parseJsonFile(resourcePath: String): Dynamic {
        try {
            return (@:privateAccess (@:privateAccess new haxe.format.JsonParser(haxe.Resource.getString(resourcePath))).doParse());
        } catch (var1:Dynamic) {
            tool.TraceUtils.traceWithException(var1, "Could not parse resource file with resource path : " + resourcePath /* pos: src/tool/utils/ResourceUtils.hx:9 */);
            return null;
        }
    }
}
