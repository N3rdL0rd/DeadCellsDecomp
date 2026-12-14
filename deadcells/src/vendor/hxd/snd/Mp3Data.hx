package hxd.snd;

import format.mp3.Bitrate as Pkg_format_mp3_Bitrate;
import format.mp3.ChannelMode as Pkg_format_mp3_ChannelMode;
import format.mp3.Constants.MPEG as Pkg_format_mp3_Constants_MPEG;
import format.mp3.Emphasis as Pkg_format_mp3_Emphasis;
import format.mp3.Layer as Pkg_format_mp3_Layer;
import format.mp3.MPEGVersion as Pkg_format_mp3_MPEGVersion;
import format.mp3.Reader as Pkg_format_mp3_Reader;
import format.mp3.SamplingRate as Pkg_format_mp3_SamplingRate;

class Mp3Data extends hxd.snd.Data {
    public function new(bytes: haxe.io.Bytes) {
        var mp: { var frames: Array<Dynamic>; var id3v2: { var data: haxe.io.Bytes; var flagByte: Int; var versionBytes: Int; }; var sampleCount: Int; var sampleSize: Int; } = (new Pkg_format_mp3_Reader(new haxe.io.BytesInput(bytes, null, null))).read();
        this.samples = mp.sampleCount;
        var frame: haxe.io.Bytes = mp.frames[0].data;
        var lame: Int = -1;
        var var27: Int = frame.length - 24;
        for (i in 0...var27) {
            if (frame.get(i) == 76 && frame.get(i + 1) == 65 && frame.get(i + 2) == 77 && frame.get(i + 3) == 69) {
                lame = i;
                break;
            }
        }
        if (lame >= 0) {
            var startEnd: Int = frame.get(lame + 21) << 16 | frame.get(lame + 22) << 8 | frame.get(lame + 23);
            var start: Int = startEnd >> 12;
            var end: Int = startEnd & 4095;
            this.samples -= start + end + 1152;
        }
        var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; } = mp.frames[0].header;
        this.sampleFormat = hxd.snd.SampleFormat.F32;
        this.samplingRate = Pkg_format_mp3_Constants_MPEG.srEnum2Num(header.samplingRate);
        this.channels = (header.channelMode == Pkg_format_mp3_ChannelMode.Mono ? 1 : 2);
    }

    public override function decodeBuffer(out: haxe.io.Bytes, outPos: Int, sampleStart: Int, sampleCount: Int): Void {
        throw "MP3 decoding is not available for this platform";
    }
}
