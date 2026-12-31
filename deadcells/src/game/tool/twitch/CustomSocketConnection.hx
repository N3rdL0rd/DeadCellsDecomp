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
#if deadcells_no_twitch
        return;
#end
        var destroyed: Bool;
        var get2: Dynamic;
        if (!this.destroyed) {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = this.exponentialWait * this.cd.baseFps;
            if (cd2.has("exponentialWait")) {
                destroyed = true;
            } else {
                var frames: Float;
                frames = Math.ffloor(value * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(cd2.key("exponentialWait"));
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = get2;
                if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                    if (frames <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            cd2.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            cd2.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(822083584, frames);
                            cd2.fastCheck.set(cd2.key("exponentialWait"), cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                destroyed = false;
            }
        } else {
            destroyed = true;
        }
        if (destroyed) {
            return;
        }
        var value2: Float = this.exponentialWait * 2.0;
        this.exponentialWait = (value2 > 4.0 ? 4.0 : value2);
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
        var jsonObject: { var data: String; var type: String; } = null;
        var payloadDecoded: String = null;
        try {
            var strData: String = haxe.crypto.Base64.decode(rawData).toString();
            var doParse: { var data: String; var type: String; } = (@:privateAccess (@:privateAccess new haxe.format.JsonParser(strData)).doParse());
            jsonObject = doParse;
            var payload: String = doParse.data;
            payloadDecoded = haxe.crypto.Base64.decode(payload).toString();
            if (doParse.type == "connectionRequest" && !this.connected && this.connecting) {
                this.sendConnectionData();
            } else {
                if (doParse.type == "connectionSuccessful") {
                    this.connected = true;
                    this.connecting = false;
                }
            }
        } catch (e:Dynamic) {
            this.onError(rawData, e == null ? null : Std.string(e));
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
        if (this.destroyed || !this.connected && !this.connecting) {
            return;
        }
        try {
            while (true) {
                try {
                    this.buffer += Std.string(this.socket.input.read(1));
                    if (this.buffer.length >= 2 && this.buffer.substring(this.buffer.length - 2, null) == "\r\n") {
                        this.analyse(StringTools.trim(this.buffer));
                        this.buffer = "";
                    }
                } catch (var3:haxe.io.Error) {
                    if (var3 == haxe.io.Error.Blocked) {
                        break;
                    } else {
                        throw var3;
                    }
                }
            }
        } catch (e:Dynamic) {
            this.disconnect();
        }
    }
}
