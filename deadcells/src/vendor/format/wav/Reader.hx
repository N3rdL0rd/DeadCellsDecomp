package format.wav;

import format.wav.WAVEFormat as Pkg_format_wav_WAVEFormat;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
        i.bigEndian = false;
    }

    public function read(): { var data: haxe.io.Bytes; var header: { var bitsPerSample: Int; var blockAlign: Int; var byteRate: Int; var channels: Int; var format: Pkg_format_wav_WAVEFormat; var samplingRate: Int; }; } {
        if (this.i.readString(4, null) != "RIFF") {
            throw "RIFF header expected";
        }
        var len: Int = this.i.readInt32();
        if (this.i.readString(4, null) != "WAVE") {
            throw "WAVE signature not found";
        }
        var fmt: String = this.i.readString(4, null);
        while (fmt != "fmt ") {
            switch (fmt) {
                case "JUNK":
                    var junkLen: Int = this.i.readInt32();
                    this.i.read(junkLen);
                    fmt = this.i.readString(4, null);
                case "bext":
                    var bextLen: Int = this.i.readInt32();
                    this.i.read(bextLen);
                    fmt = this.i.readString(4, null);
                default:
                    break;
            }
        }
        if (fmt != "fmt ") {
            throw "unsupported wave chunk " + fmt;
        }
        var fmtlen: Int = this.i.readInt32();
        var readUInt162: Int = this.i.readUInt16();
        switch (readUInt162) {
            case 1, 3:
            default:
                throw "only PCM (uncompressed) WAV files are supported";
        }
        var format_: Pkg_format_wav_WAVEFormat = Pkg_format_wav_WAVEFormat.WF_PCM;
        var channels: Int = this.i.readUInt16();
        var samplingRate: Int = this.i.readInt32();
        var byteRate: Int = this.i.readInt32();
        var blockAlign: Int = this.i.readUInt16();
        var bitsPerSample: Int = this.i.readUInt16();
        if (fmtlen > 16) {
            this.i.read(fmtlen - 16);
        }
        var nextChunk: String = this.i.readString(4, null);
        while (nextChunk != "data") {
            this.i.read(this.i.readInt32());
            nextChunk = this.i.readString(4, null);
        }
        if (nextChunk != "data") {
            throw "expected data subchunk";
        }
        var datalen: Int = this.i.readInt32();
        var data: haxe.io.Bytes = this.i.readAll(null);
        if (datalen < data.length) {
            data = data.sub(0, datalen);
        }
        var var25: { var bitsPerSample: Int; var blockAlign: Int; var byteRate: Int; var channels: Int; var format: Pkg_format_wav_WAVEFormat; var samplingRate: Int; } = { format: format_, channels: channels, samplingRate: samplingRate, byteRate: byteRate, blockAlign: blockAlign, bitsPerSample: bitsPerSample };
        return { header: var25, data: data };
    }
}
