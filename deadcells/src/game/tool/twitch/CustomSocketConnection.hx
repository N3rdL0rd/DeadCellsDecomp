// This file has been completely decompiled.
package tool.twitch;
class CustomSocketConnection {
    public var socket: sys.net.Socket;
    public var address: String;
    public var port: Int;
    public var cd: tool.Cooldown;
    public var exponentialWait: Float;
    public var connected: Bool;
    public var connecting: Bool;
    public var destroyed: Bool;

    public dynamic function onCooldownEnd(k: String, subIndex: Int): Void {
    }

    public dynamic function onMessage(type: String, data: String): Void {
    }

    public dynamic function onError(rawData: String, error: String): Void {
    }

    public var buffer: String;

    public function new(address: String = "158.69.70.207", port: Null<Int> = 4042) {
        this.buffer = "";
        this.exponentialWait = 0.5;
        this.address = address;
        this.port = cast(port, Int);
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.reconnect();
    }

    public function disconnect(): Void {
        if (this.socket != null) {
            this.socket.close();
        }
        this.connected = false;
        this.connecting = false;
    }

    public function reconnect(): Void {
        var var9: Bool;
        var get2: Dynamic;
        if (!this.destroyed) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = this.exponentialWait * this.cd.baseFps;
            if (cd2.fastCheck.exists(822083584)) {
                var9 = true;
            } else {
                var var23: Float;
                var23 = Math.ffloor(var19 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(822083584);
                var var13: tool.Cooldown.CdInst;
                var13 = get2;
                if (var13 == null || !(var23 < var13.frames) || !false) {
                    if (var23 <= 0.0 && var13 != null) {
                        if (var13 != null) {
                            cd2.cdList.remove(var13);
                            var13.frames = 0.0;
                            cd2.fastCheck.remove(var13.k);
                        }
                    } else {
                        if (var13 != null) {
                            var13.frames = var23;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(822083584, var23);
                            cd2.fastCheck.set(822083584, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
        } else {
            var9 = true;
        }
        if (var9) {
            return;
        }
        var var41: Float = this.exponentialWait * 2.0;
        this.exponentialWait = (var41 > 4.0 ? 4.0 : var41);
        try {
            if (this.socket != null) {
                this.socket.close();
            }
            this.connected = false;
            this.socket = new sys.net.Socket();
            this.socket.setBlocking(false);
            this.socket.setFastSend(true);
            this.socket.connect(new sys.net.Host(this.address), this.port);
            this.connecting = true;
            this.exponentialWait = 0.5;
        } catch (get2:Dynamic) {
            this.disconnect();
        }
    }

    public function sendConnectionData(): Void {
        tool.ServerApi.getStreamToken(function(r: tool.Result) {
        switch (r) {
            case Error(e):
                throw e;
            case Data(enumParam18):
                var d: { var displayName: String; var nick: String; var service: String; var serviceName: String; var token: String; } = enumParam18;
                if (d.token == null || d.nick == null) {
                    throw "Missing data";
                }
                var bindData: { var authentication: String; var nickname: String; } = { nickname: d.nick, authentication: d.token };
                this.sendMessage("bind", haxe.format.JsonPrinter.print(bindData, null, null));
        }
    });
    }

    public function analyse(rawData: String): Void {
        var doParse2: Dynamic = null;
        var var10: String = null;
        var jsonObject: { var data: String; var type: String; } = null;
        var payloadDecoded: String = null;
        try {
            var strData: String = haxe.crypto.Base64.decode(rawData).toString();
            doParse2 = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(strData)).doParse());
            var var11: { var data: String; var type: String; } = doParse2;
            jsonObject = var11;
            var payload: String = jsonObject.data;
            payloadDecoded = haxe.crypto.Base64.decode(payload).toString();
            if (jsonObject.type == "connectionRequest" && !this.connected && this.connecting) {
                this.sendConnectionData();
            } else {
                if (var11.type == "connectionSuccessful") {
                    this.connected = true;
                    this.connecting = false;
                }
            }
        } catch (doParse2:Dynamic) {
            var onError2: ((String, String) -> Void) = this.onError;
            if (doParse2 == null) {
                var10 = null;
            } else {
                var10 = Std.string(doParse2);
            }
            onError2(rawData, var10);
        }
        if (jsonObject != null && payloadDecoded != null) {
            this.onMessage(jsonObject.type, payloadDecoded);
        }
    }

    public function sendMessage(type: String, data: String): Void {
        if (this.destroyed || !this.connected && !this.connecting) {
            return;
        }
        try {
            var payload: { var data: String; var type: String; } = { type: type, data: haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(data, null)).toString() };
            var stringified: String = haxe.format.JsonPrinter.print(payload, null, null);
            var b64: String = haxe.crypto.Base64.encode(haxe.io.Bytes.ofString(stringified, null)).toString();
            this.socket.output.writeString(b64 + "\r\n", null);
        } catch (var5:Dynamic) {
            this.reconnect();
        }
    }

    public function destroy(): Void {
        this.disconnect();
        this.cd.destroy();
        this.destroyed = true;
    }

    public function preUpdate(dt: Float): Void {
        if (!this.destroyed && (this.connected || this.connecting)) {
            this.cd.update(dt);
            return;
        }
    }

    public function update(): Void {
        var buffer2: String = null;
        var bufferLength: Int = 0;
        var var13: haxe.io.Error = cast null;
        if (this.destroyed || !this.connected && !this.connecting) {
            return;
        }
        try {
            while (true) {
                try {
                    buffer2 = this.buffer;
                    this.buffer = buffer2 + Std.string(this.socket.input.read(1));
                    bufferLength = this.buffer.length;
                    if (bufferLength >= 2 && this.buffer.substring(this.buffer.length - 2, null) == "\r\n") {
                        this.analyse(StringTools.trim(this.buffer));
                        this.buffer = "";
                    }
                    continue;
                } catch (var3:Dynamic) {
                    if (Std.is(var3, haxe.io.Error)) {
                        var13 = var3;
                        if (var13 == haxe.io.Error.Blocked) {
                            break;
                        }
                        throw var13;
                    }
                    throw var3;
                }
            }
        } catch (var3:Dynamic) {
            this.disconnect();
        }
    }

}
