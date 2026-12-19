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
        var var6: String;
        if (user == null) {
            var6 = null;
        } else {
            var6 = "@" + user;
        }
        this.userWithAt = var6;
        this.rawMsg = StringTools.trim(msg);
        this.tags = tags;
        this.isWhisper = isWhisper;
        var var32: Int;
        if (tags.exists("color")) {
            var32 = cast(Std.parseInt("0x" + (tags.get("color") : String).substr(1, 999)), Int);
        } else {
            var32 = 16777215;
        }
        this.color = var32;
        var var13: Float;
        if (tags.exists("tmi-sent-ts")) {
            var13 = Std.parseFloat(tags.get("tmi-sent-ts"));
        } else {
            var13 = Date.now().getTime();
        }
        this.timeStamp = var13;
        var var44: Int;
        if (tags.exists("bits")) {
            var44 = cast(Std.parseInt(tags.get("bits")), Int);
        } else {
            var44 = 0;
        }
        this.bits = var44;
        var var51: String;
        if (tags.exists("display-name")) {
            var51 = "@" + tags.get("display-name");
        } else {
            var51 = "@" + user;
        }
        this.displayName = var51;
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
            var charAt2: String = this.rawMsg.charAt(i);
            var var18: String = ret + charAt2;
            ret = var18;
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
