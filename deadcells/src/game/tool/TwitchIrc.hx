// This file has been completely decompiled.
package tool;

class TwitchIrc {
    public static var CMD_PREFIX: String = "!";
    public static var REG_CMD: EReg = new EReg("^([A-Za-z]+|[0-9]{3})$", "");

    public var host: String;
    public var port: Int;
    public var tls: Bool;
    public var playerUser: String;
    public var playerDisplayName: String;
    public var pass: String;
    public var channels: haxe.ds.StringMap<Dynamic>;
    public var mainChannel: String;
    public var connected: Bool;
    public var logged: Bool;
    public var lastActive: Float;
    public var sock: sys.net.Socket;
    public var sarr: Array<sys.net.Socket>;
    public var waitWrite: Bool;
    public var handshaking: Bool;
    public var buf: haxe.io.Bytes;
    public var bufpos: Int;
    public var failure: Int;
    public var reconnect: Float;
    public var destroyed: Bool;
    public var recentMessages: haxe.ds.StringMap<Float>;

    public dynamic function onSubscribe(msgId: String, subscriber: String, giftSentBy: String): Void {
    }

    public dynamic function onMessage(m: tool.TwitchMessage): Void {
    }

    public dynamic function onJoin(channel: String): Void {
    }

    public function new() {
        this.destroyed = false;
        this.reconnect = Math.NaN;
        this.host = "irc.chat.twitch.tv";
        this.port = 443;
        this.tls = true;
        this.channels = new haxe.ds.StringMap<Dynamic>();
        this.channels.set("__main", { joined: false, queue: ([] : Array<String>) });
        this.failure = 0;
        this.recentMessages = new haxe.ds.StringMap<Float>();
        this.connect();
    }

    public function join(channel: String): Bool {
        if (this.destroyed) {
            return false;
        }
        if (!this.channels.exists(channel)) {
            this.channels.set(channel, { joined: false, queue: ([] : Array<String>) });
            if (this.logged) {
                this.send("JOIN", [channel]);
            }
        } else {
            return false;
        }
        return true;
    }

    public function connect(): Void {
        this.close();
        tool.ServerApi.getStreamToken(function(r: tool.Result) {
        var obj: { var joined: Bool; var queue: Array<String>; };
        var newObj: { var joined: Bool; var queue: Array<String>; };
        var var36: Int;
        var objQueue: Array<Dynamic>;
        var m: String;
        if (this.destroyed) {
            return;
        }
        switch (r) {
            case Error(e):
                this._error(e);
            case Data(enumParam45):
                var d: { var displayName: String; var nick: String; var service: String; var serviceName: String; var token: String; } = enumParam45;
                if (d.token != null && d.nick != null) {
                    this.playerUser = d.nick;
                    this.playerDisplayName = d.displayName;
                    this.pass = "oauth:" + d.token;
                    this.mainChannel = "#" + this.playerUser;
                    this.join(this.mainChannel);
                    if (this.channels.exists("__main")) {
                        obj = this.channels.get("__main");
                        newObj = this.channels.get(this.mainChannel);
                        var36 = 0;
                        objQueue = obj.queue;
                        while (true) {
                            if (var36 >= objQueue.length) {
                                break;
                            }
                            m = objQueue[var36];
                            var36++;
                            newObj.queue.push(m);
                        }
                        this.channels.remove("__main");
                    }
                } else {
                    this._error("Missing data");
                    return;
                }
                this.__ircConnect();
        }
    });
    }

    public function __ircConnect(): Void {
        var var1: sys.net.Socket = (this.tls ? new sys.ssl.Socket() : new sys.net.Socket());
        this.sock = var1;
        this.sock.setBlocking(false);
        this.sock.setFastSend(true);
        if (this.tls) {
            (cast this.sock : sys.ssl.Socket).setHostname(this.host);
        }
        this.sock.connect(new sys.net.Host(this.host), this.port);
        this.sarr = [this.sock];
        this.buf = haxe.io.Bytes.alloc(8192);
        this.bufpos = 0;
        this.handshaking = this.tls;
        this.waitWrite = true;
        this.lastActive = Sys.time();
    }

    public function close(): Void {
        if (this.sock != null) {
            this.sock.close();
        }
        this.sock = null;
        this.connected = this.logged = false;
        this.reconnect = Math.NaN;
        this.buf = null;
        var k: { function hasNext(): Bool; function next(): String; } = this.channels.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            (cast this.channels.get(k1) : { var joined: Bool; var queue: Array<String>; }).joined = false;
        }
    }

    public function destroy(): Void {
        this.close();
        this.destroyed = true;
    }

    public function sync(): Void {
        var var22: Float;
        var var9: Array<sys.net.Socket>;
        var var10: Array<sys.net.Socket>;
        var check: Bool = false;
        var var17: haxe.io.Error = cast null;
        var var18: haxe.io.Error = cast null;
        var check2: Bool = false;
        var var47: haxe.io.Error = cast null;
        var var20: haxe.io.Error = cast null;
        if (this.destroyed) {
            return;
        }
        if (this.sock == null) {
            var var21: Bool = Math.isNaN(this.reconnect);
            if (!var21) {
                var22 = Sys.time();
                if (this.reconnect < var22) {
                    this.reconnect = Math.NaN;
                    this.connect();
                }
            }
            return;
        }
        if (this.waitWrite) {
            var9 = null;
        } else {
            var9 = cast this.sarr;
        }
        if (this.waitWrite) {
            var10 = cast this.sarr;
        } else {
            var10 = null;
        }
        var res: { var others: Array<DynElem>; var read: Array<{ var curLevel: Array<DynElem>; var custom: Dynamic; var gameTimeS: Float; var isTwitch: Bool; var money: Int; var seed: Int; }>; var write: Array<{ var curLevel: Array<DynElem>; var custom: Dynamic; var gameTimeS: Float; var isTwitch: Bool; var money: Int; var seed: Int; }>; } = (cast sys.net.Socket.select(var9, var10, null, cast 0));
        if (res.read != null && res.read.length > 0) {
            try {
                if (this.handshaking) {
                    (cast this.sock : sys.ssl.Socket).handshake();
                    this.handshaking = false;
                    this.waitWrite = true;
                    return;
                }
                while (this.readData()) {
                }
            } catch (var3:Dynamic) {
                check = Std.is(var3, haxe.io.Error);
                if (check) {
                    var17 = var3;
                    var18 = haxe.io.Error.Blocked;
                    if (var17 != var18) {
                        this._error(var17);
                    }
                } else {
                    this._error(var3);
                }
            }
        }
        if (res.write != null && res.write.length > 0) {
            this.lastActive = Sys.time();
            this.waitWrite = false;
            if (this.handshaking) {
                try {
                    (cast this.sock : sys.ssl.Socket).handshake();
                } catch (var19:Dynamic) {
                    check2 = Std.is(var19, haxe.io.Error);
                    if (!check2) {
                        throw var19;
                    }
                    var47 = var19;
                    var20 = haxe.io.Error.Blocked;
                    if (var47 != var20) {
                        this._error(var47);
                    }
                }
                return;
            }
            this.connected = true;
            this.onConnect();
        }
    }

    public function send(cmd: String, params: Array<String>): Void {
        if (!tool.TwitchIrc.REG_CMD.match(cmd)) {
            throw "Invalid command";
        }
        var msg: String = cmd;
        var paramsLength: Int = params.length;
        for (i in 0...paramsLength) {
            var isLast: Bool;
            isLast = i == params.length - 1;
            var p: String;
            p = params[i];
            if (p.indexOf("\r\n", null) >= 0) {
                throw "Invalid character sequence in param";
            }
            var hasSpace: Bool;
            hasSpace = p.indexOf(" ", null) >= 0;
            if (hasSpace && !isLast) {
                throw "Error: only last command param can contains space!";
            }
            if (hasSpace) {
                msg = msg + " :" + p;
            } else {
                msg = msg + " " + p;
            }
        }
        var b: haxe.io.Bytes = haxe.io.Bytes.ofString(msg + "\r\n", null);
        this.sock.output.write(b);
    }

    public function readData(): Bool {
        if (this.buf == null || this.sock == null) {
            return false;
        }
        var p1: Int;
        if (this.bufpos < this.buf.length) {
            p1 = this.sock.input.readBytes(this.buf, this.bufpos, this.buf.length - this.bufpos);
            this.bufpos += p1;
        }
        var ret: Bool = false;
        while (this.bufpos > 0) {
            var msg: String;
            msg = null;
            var found: Bool;
            found = false;
            var var44: Int = this.bufpos - 1;
            for (i in 0...var44) {
                if (this.buf.get(i) == 13 && this.buf.get(i + 1) == 10) {
                    if (i > 0) {
                        msg = this.buf.sub(0, i).toString();
                    }
                    var j: Int;
                    j = i + 2;
                    this.buf.blit(0, this.buf, j, this.bufpos - j);
                    this.bufpos -= j;
                    ret = true;
                    found = true;
                    break;
                }
            }
            if (!found) {
                return ret;
            }
            if (msg != null) {
                msg = Lang.cleanUtf16String(msg);
                var parts: Array<String> = msg.split(" ");
                var cmd: String = parts.shift();
                var tags: haxe.ds.StringMap<String> = null;
                var prefix: String = null;
                var charCodeAt2: Null<Int> = cmd.charCodeAt(0);
                if (charCodeAt2 == 64) {
                    tags = new haxe.ds.StringMap<String>();
                    p1 = 1;
                    while (true) {
                        var kp: Int;
                        kp = cmd.indexOf("=", p1);
                        if (p1 >= kp) {
                            break;
                        }
                        var k: String;
                        k = cmd.substr(p1, kp - p1);
                        var vp: Int;
                        vp = cmd.indexOf(";", kp);
                        var v: String = (vp < 0 ? cmd.substr(kp + 1, null) : cmd.substr(kp + 1, vp - kp - 1));
                        tags.set(k, v);
                        if (vp < 0) {
                            break;
                        }
                        p1 = vp + 1;
                    }
                    cmd = parts.shift();
                }
                var charCodeAt3: Null<Int> = cmd.charCodeAt(0);
                if (charCodeAt3 == 58) {
                    var substr2: String;
                    substr2 = cmd.substr(1, null);
                    prefix = substr2;
                    cmd = parts.shift();
                }
                var params: Array<String> = ([] : Array<String>);
                while (parts.length > 0) {
                    var p: String;
                    p = parts[0];
                    if (p.charCodeAt(0) == 58) {
                        params.push(parts.join(" ").substr(1, null));
                        break;
                    }
                    params.push(parts.shift());
                }
                this.onData(prefix, tags, cmd, params);
            }
        }
        return ret;
    }

    public function onData(prefix: String, tags: haxe.ds.StringMap<String>, cmd: String, params: Array<String>): Void {
        var from: String;
        switch (cmd) {
            case "001", "002", "003", "004":
                if (params[0] == this.playerUser && !this.logged) {
                    this.logged = true;
                    this.failure = 0;
                    this.onLogged();
                }
            case "372", "375", "376":
            case "CAP":
                if (params[1] != "ACK") {
                }
            case "JOIN":
                var chan: String = params[0];
                if (this.channels.exists(chan)) {
                    var p: { var joined: Bool; var queue: Array<String>; };
                    p = this.channels.get(chan);
                    p.joined = true;
                    while (true) {
                        if (p.queue.length <= 0) {
                            break;
                        }
                        this.send("PRIVMSG", [chan, p.queue.shift()]);
                    }
                }
                this.onJoin(chan);
            case "NOTICE":
                if (!this.logged && params[0] == "*") {
                    this._error(params[1]);
                }
            case "PING":
                this.send("PONG", params);
            case "PRIVMSG", "WHISPER":
                var p1: Int = prefix.indexOf(tool.TwitchIrc.CMD_PREFIX, null);
                if (p1 < 0) {
                    from = null;
                } else {
                    from = prefix.substr(0, p1);
                }
                var twitchMessage: tool.TwitchMessage = new tool.TwitchMessage(params[0], from, params[1], tags, cmd == "WHISPER");
                this.recentMessages.set(twitchMessage.user, Sys.time());
                this.onMessage(twitchMessage);
            case "USERNOTICE":
                var msgId: String = tags.get("msg-id");
                switch (msgId) {
                    case "resub", "sub":
                        this.onSubscribe(msgId, tags.get("display-name"), null);
                    case "subgift":
                        this.onSubscribe(msgId, tags.get("msg-param-recipient-display-name"), tags.get("display-name"));
                }
        }
    }

    public function sendMessage(channel: String, msg: String): Bool {
        if (this.destroyed || !this.channels.exists(channel)) {
            return false;
        }
        var p: { var joined: Bool; var queue: Array<String>; } = this.channels.get(channel);
        if (p.joined) {
            this.send("PRIVMSG", [channel, msg]);
        } else {
            p.queue.push(msg);
        }
        return true;
    }

    public function onConnect(): Void {
        this.send("PASS", [this.pass]);
        this.send("NICK", [this.playerUser]);
    }

    public function countRecentActiveUsers(): Int {
        var n: Int = 0;
        var t: Float = Sys.time() - (cast 60);
        var k: { function hasNext(): Bool; function next(): String; } = this.recentMessages.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            if (cast(this.recentMessages.get(k1), Float) >= t) {
                n++;
            } else {
                this.recentMessages.remove(k1);
            }
        }
        return n;
    }

    public function onLogged(): Void {
        this.logged = true;
        this.send("CAP", ["REQ", "twitch.tv/membership"]);
        this.send("CAP", ["REQ", "twitch.tv/tags"]);
        this.send("CAP", ["REQ", "twitch.tv/commands"]);
        var chans: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = this.channels.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            chans.push(k1);
        }
        if (chans.length > 0) {
            this.send("JOIN", [chans.join(",")]);
        }
    }

    public function _error(e: Dynamic): Void {
        var var10: Int = this.failure + 1;
        this.failure = (var10 < 1 ? 1 : (var10 > 15 ? 15 : var10));
        this.close();
        this.reconnect = Sys.time() + 2.0 * Math.pow(1.5, this.failure);
    }

}
