// This file has been completely decompiled.
package tool.twitch;

class SocketFunctionMapping {
    public var map: haxe.ds.StringMap<((String) -> Void)>;
    public var socket: tool.twitch.CustomSocketConnection;

    public function new(socket: tool.twitch.CustomSocketConnection) {
        this.map = new haxe.ds.StringMap<((String) -> Void)>();
        this.changeSocket(socket);
    }

    public function changeSocket(newSocket: tool.twitch.CustomSocketConnection): Void {
        if (this.socket != null) {
            this.socket.onMessage = function(_arg: String, var1: String): Void {
            };
            this.socket.onError = function(_arg: String, var1: String): Void {
            };
        }
        this.socket = newSocket;
        this.socket.onMessage = this.onMessage;
        this.socket.onError = this.onError;
    }

    public function bind(type: String, fn: ((String) -> Void)): Void {
        this.map.set(type, fn);
    }

    public function unbindAll(): Void {
        this.map.clear();
    }

    public function onMessage(type: String, data: String): Void {
        if (this.map.exists(type)) {
            this.map.get(type)(data);
        }
    }

    public function onError(rawData: String, error: String): Void {
    }


}
