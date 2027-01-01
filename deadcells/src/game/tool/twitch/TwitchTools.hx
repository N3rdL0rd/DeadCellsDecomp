// This file has been completely decompiled.
package tool.twitch;

typedef TwitchMessageTags = {
    var tags: Dynamic;
}

typedef ParsedTwitchMessage = {
    var channel: String;
    var isWhisper: Bool;
    var msg: String;
    var tags: haxe.ds.StringMap<Dynamic>;
    var user: String;
}

typedef NamedMessage = {
    var text: String;
    var user: String;
}

class TwitchTools {
    public static function stringToTwitchMessage(data: String): tool.TwitchMessage {
        var jsonObject: TwitchMessageTags = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(data)).doParse());
        var castedObject: ParsedTwitchMessage = cast jsonObject;
        if (castedObject == null) {
            throw "Couldn't convert data to Twitch message";
        }
        var tags: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        for (field in Reflect.fields(jsonObject.tags)) {
            var field2: Dynamic = Reflect.field(jsonObject.tags, field);
            var d: String = (field2 == null ? null : Std.string(field2));
            if (Std.is(d, String)) {
                tags.set(field, d);
            }
        }
        return new tool.TwitchMessage(castedObject.channel, castedObject.user, castedObject.msg, tags, castedObject.isWhisper);
    }

    public static function stringToNamedMessage(data: String): NamedMessage {
        var jsonObject: Dynamic = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(data)).doParse());
        var castedObject = jsonObject;
        if (castedObject == null) {
            throw "Couldn't convert data to Named message";
        }
        return castedObject;
    }
}
