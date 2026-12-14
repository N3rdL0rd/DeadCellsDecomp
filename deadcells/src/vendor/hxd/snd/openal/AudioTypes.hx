package hxd.snd.openal;

class BufferHandle {
    public var inst: Int;
    public var isEnd: Bool;

    public function new() {
    }
}

class SourceHandle {
    public var inst: Int;
    public var sampleOffset: Int;
    public var playing: Bool;
    public var nextAuxiliarySend: Int;
    public var freeAuxiliarySends: Array<Int>;
    public var effectToAuxiliarySend: haxe.ds.ObjectMap<Dynamic,Int>;

    public function new() {
        this.nextAuxiliarySend = 0;
        this.freeAuxiliarySends = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.effectToAuxiliarySend = new haxe.ds.ObjectMap<Dynamic,Int>();
    }

    public function acquireAuxiliarySend(effect: hxd.snd.Effect): Int {
        var send: Null<Int>;
        if (this.freeAuxiliarySends.length > 0) {
            send = this.freeAuxiliarySends.shift();
        } else {
            send = this.nextAuxiliarySend++;
        }
        this.effectToAuxiliarySend.set(effect, send);
        return cast(send, Int);
    }

    public function getAuxiliarySend(effect: hxd.snd.Effect): Int {
        return cast(this.effectToAuxiliarySend.get(effect), Int);
    }

    public function releaseAuxiliarySend(effect: hxd.snd.Effect): Int {
        var send: Null<Int> = this.effectToAuxiliarySend.get(effect);
        this.effectToAuxiliarySend.remove(effect);
        this.freeAuxiliarySends.push(cast(send, Int));
        return cast(send, Int);
    }
}
