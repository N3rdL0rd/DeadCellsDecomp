package hxd.snd;

import format.wav.Reader as Pkg_format_wav_Reader;
import format.wav.WAVEFormat as Pkg_format_wav_WAVEFormat;

class WavData extends hxd.snd.Data {
    public var rawData: haxe.io.Bytes;

    public function new(bytes: haxe.io.Bytes) {
        if (bytes != null) {
            this.init((new Pkg_format_wav_Reader(new haxe.io.BytesInput(bytes, null, null))).read());
        }
    }

    public function init(d: { var data: haxe.io.Bytes; var header: { var bitsPerSample: Int; var blockAlign: Int; var byteRate: Int; var channels: Int; var format: Pkg_format_wav_WAVEFormat; var samplingRate: Int; }; }): Void {
        var var9: hxd.snd.SampleFormat;
        var h: { var bitsPerSample: Int; var blockAlign: Int; var byteRate: Int; var channels: Int; var format: Pkg_format_wav_WAVEFormat; var samplingRate: Int; } = d.header;
        this.samplingRate = h.samplingRate;
        this.channels = h.channels;
        var hBitsPerSample: Int = h.bitsPerSample;
        switch (hBitsPerSample) {
            case 8:
                var9 = hxd.snd.SampleFormat.UI8;
            case 16:
                var9 = hxd.snd.SampleFormat.I16;
            default:
                throw "Unsupported WAV " + h.bitsPerSample + " bits";
        }
        this.sampleFormat = var9;
        this.rawData = d.data;
        this.samples = Std.int(this.rawData.length / super.getBytesPerSample());
    }

    public override function decodeBuffer(out: haxe.io.Bytes, outPos: Int, sampleStart: Int, sampleCount: Int): Void {
        var bpp: Int = super.getBytesPerSample();
        out.blit(outPos, this.rawData, sampleStart * bpp, sampleCount * bpp);
    }
}
