package hxd.snd;

class OggData extends hxd.snd.Data {
    public var bytes: haxe.io.Bytes;
    public var reader: hl.Abstract<"fmt_ogg">;
    public var currentSample: Int;

    public function new(bytes: haxe.io.Bytes) {
        this.bytes = bytes;
        var bytesB: hl.Bytes = (@:privateAccess bytes.b);
        var bytesLength: Int = bytes.length;
        var var2: hl.Abstract<"fmt_ogg"> = Native.n31281_ogg_open(bytesB, bytesLength);
        this.reader = var2;
        if (this.reader == null) {
            throw "Failed to decode OGG data";
        }
        var b: Int = 0;
        var f: Int = 0;
        var s: Int = 0;
        var c: Int = 0;
        var reader2: hl.Abstract<"fmt_ogg"> = this.reader;
        var var10: hl.Ref<Int> = new hl.Ref(b);
        var var11: hl.Ref<Int> = new hl.Ref(f);
        var var12: hl.Ref<Int> = new hl.Ref(s);
        var var13: hl.Ref<Int> = new hl.Ref(c);
        Native.n31283_ogg_info(reader2, var10, var11, var12, var13);
        this.channels = c;
        this.samples = s;
        this.sampleFormat = hxd.snd.SampleFormat.I16;
        this.samplingRate = f;
    }

    public override function resample(rate: Int, format_: hxd.snd.SampleFormat, channels: Int): hxd.snd.Data {
        switch (format_) {
            case UI8, I16:
            default:
                return super.resample(rate, format_, channels);
        }
        if (channels == this.channels && rate == this.samplingRate) {
            var g: hxd.snd.OggData = new hxd.snd.OggData(this.bytes);
            g.sampleFormat = format_;
            return g;
        }
        return super.resample(rate, format_, channels);
    }

    public override function decodeBuffer(out: haxe.io.Bytes, outPos: Int, sampleStart: Int, sampleCount: Int): Void {
        var format_: Int;
        if (this.currentSample != sampleStart) {
            this.currentSample = sampleStart;
            if (!Native.n31282_ogg_seek(this.reader, sampleStart)) {
                throw "Invalid sample start";
            }
        }
        var bpp: Int = super.getBytesPerSample();
        var output: hl.Bytes = (@:privateAccess out.b);
        output = output.offset(outPos);
        var var7: Int = Type.enumIndex(this.sampleFormat);
        switch (var7) {
            case 0:
                format_ = 257;
            case 1:
                format_ = 2;
            default:
                throw "assert";
        }
        var bytesNeeded: Int = sampleCount * bpp;
        while (bytesNeeded > 0) {
            var read: Int = Native.n31284_ogg_read(this.reader, output, bytesNeeded, format_);
            if (read < 0) {
                throw "Failed to decode OGG data";
            }
            if (read == 0) {
                output.fill(0, bytesNeeded, (this.sampleFormat == hxd.snd.SampleFormat.UI8 ? 128 : 0));
                break;
            }
            bytesNeeded -= read;
            output = output.offset(read);
        }
        this.currentSample += sampleCount;
    }
}
