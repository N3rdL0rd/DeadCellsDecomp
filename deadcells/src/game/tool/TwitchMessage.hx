// This file has been completely decompiled.
package tool;

class TwitchMessage {
    public static var separators: Array<Int> = [32, 33, 63, 46, 44];

    public var channel: String;
    public var user: String;
    public var userWithAt: String;
    public var rawMsg: String;
    public var tags: haxe.ds.StringMap<String>;
    public var isWhisper: Bool;
    public var color: Int;
    public var timeStamp: Float;
    public var cmdId: String;
    public var cmdParams: Array<String>;
    public var bits: Int;
    public var displayName: String;

    public function new(channel: String, user: String, msg: String, tags: haxe.ds.StringMap<String>, isWhisper: Bool) {
        this.channel = channel;
        this.user = user;
        var userWithAt: String = (user == null ? null : "@" + user);
        this.userWithAt = userWithAt;
        this.rawMsg = StringTools.trim(msg);
        this.tags = tags;
        this.isWhisper = isWhisper;
        var color: Int = (tags.exists("color") ? cast(Std.parseInt("0x" + (tags.get("color") : String).substr(1, 999)), Int) : 16777215);
        this.color = color;
        var tag: Float = (tags.exists("tmi-sent-ts") ? Std.parseFloat(tags.get("tmi-sent-ts")) : Date.now().getTime());
        this.timeStamp = tag;
        var tag2: Int = (tags.exists("bits") ? cast(Std.parseInt(tags.get("bits")), Int) : 0);
        this.bits = tag2;
        var displayName: String = (tags.exists("display-name") ? "@" + tags.get("display-name") : "@" + user);
        this.displayName = displayName;
        this.cmdParams = ([] : Array<String>);
        if (this.rawMsg.charAt(0) == tool.TwitchIrc.CMD_PREFIX) {
            var parts: Array<String> = this.rawMsg.split(" ");
            this.cmdId = parts[0].substr(1, null).toLowerCase();
            var partsLength: Int = parts.length;
            for (i in 1...partsLength) {
                var c: String;
                c = StringTools.trim(parts[i]);
                if (c.length > 0) {
                    this.cmdParams.push(c);
                }
            }
        }
    }

    public function firstWordIs(w: String): Bool {
        if (this.rawMsg == w) {
            return true;
        }
        if (this.rawMsg.indexOf(w, null) == 0) {
            for (c in tool.TwitchMessage.separators) {
                if (this.rawMsg.charCodeAt(w.length) == c) {
                    return true;
                }
            }
        }
        return false;
    }

    public function getFirstWord(): String {
        var ret: String = "";
        var i: Int = 0;
        while (i < this.rawMsg.length) {
            for (c in tool.TwitchMessage.separators) {
                if (this.rawMsg.charCodeAt(i) == c) {
                    break;
                }
            }
            var charAt: String = this.rawMsg.charAt(i);
            var ret2: String = ret + charAt;
            ret = ret2;
            i++;
        }
        return ret;
    }

    public function rawWithoutFirstWord(): String {
        var i: Int = 0;
        while (i < this.rawMsg.length) {
            for (c in tool.TwitchMessage.separators) {
                if (this.rawMsg.charCodeAt(i) == c) {
                    return this.rawMsg.substr(i + 1, null);
                }
            }
            i++;
        }
        return this.rawMsg;
    }
}
