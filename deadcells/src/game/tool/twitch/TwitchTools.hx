// This file has been completely decompiled.
package tool.twitch;

class TwitchTools {
    public static function stringToTwitchMessage(data: String): tool.TwitchMessage {
        var jsonObject: { var tags: Dynamic; } = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(data)).doParse());
        var castedObject: { var channel: String; var isWhisper: Bool; var msg: String; var tags: haxe.ds.StringMap<Dynamic>; var user: String; } = cast jsonObject;
        if (castedObject == null) {
            throw "Couldn't convert data to Twitch message";
        }
        var tags: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        for (field in Reflect.fields(jsonObject.tags)) {
            var field2: Dynamic;
            field2 = Reflect.field(jsonObject.tags, field);
            var d: String;
            if (field2 == null) {
                d = null;
            } else {
                d = Std.string(field2);
            }
            if (Std.is(d, String)) {
                tags.set(field, d);
            }
        }
        return new tool.TwitchMessage(castedObject.channel, castedObject.user, castedObject.msg, tags, castedObject.isWhisper);
    }

    public static function stringToNamedMessage(data: String): { var text: String; var user: String; } {
        var jsonObject: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(data)).doParse());
        var castedObject: { var text: String; var user: String; } = jsonObject;
        if (castedObject == null) {
            throw "Couldn't convert data to Named message";
        }
        return castedObject;
    }
}
