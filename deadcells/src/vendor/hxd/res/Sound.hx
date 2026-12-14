package hxd.res;

class Sound extends hxd.res.Resource {
    public var data: hxd.snd.Data;
    public var channel: hxd.snd.Channel;
    public var lastPlay: Float;

    public function new(entry: hxd.fs.FileEntry) {
        this.lastPlay = 0.0;
        super(entry);
    }

    public function getData(): hxd.snd.Data {
        if (this.data != null) {
            return this.data;
        }
        var bytes: haxe.io.Bytes = this.entry.getBytes();
        var get2: Int = bytes.get(0);
        switch (get2) {
            case 73, 255:
                this.data = new hxd.snd.Mp3Data(bytes);
            case 79:
                this.data = new hxd.snd.OggData(bytes);
            case 82:
                this.data = new hxd.snd.WavData(bytes);
        }
        if (this.data == null) {
            throw "Unsupported sound format " + this.entry.get_path();
        }
        return this.data;
    }

    public function play(loop: Null<Bool> = false, volume: Null<Float> = 1.0, channelGroup: hxd.snd.ChannelGroup, soundGroup: hxd.snd.SoundGroup): hxd.snd.Channel {
        this.lastPlay = Sys.time();
        this.channel = hxd.snd.Manager.get().play(this, channelGroup, soundGroup);
        this.channel.loop = cast(loop, Bool);
        this.channel.set_volume(cast(volume, Float));
        return this.channel;
    }
}
