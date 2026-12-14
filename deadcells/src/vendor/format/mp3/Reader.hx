package format.mp3;

import format.mp3.Bitrate as Pkg_format_mp3_Bitrate;
import format.mp3.ChannelMode as Pkg_format_mp3_ChannelMode;
import format.mp3.Constants.CChannelMode as Pkg_format_mp3_Constants_CChannelMode;
import format.mp3.Constants.CEmphasis as Pkg_format_mp3_Constants_CEmphasis;
import format.mp3.Constants.CLayer as Pkg_format_mp3_Constants_CLayer;
import format.mp3.Constants.MPEG as Pkg_format_mp3_Constants_MPEG;
import format.mp3.Emphasis as Pkg_format_mp3_Emphasis;
import format.mp3.FrameType as Pkg_format_mp3_FrameType;
import format.mp3.Layer as Pkg_format_mp3_Layer;
import format.mp3.MPEGVersion as Pkg_format_mp3_MPEGVersion;
import format.mp3.SamplingRate as Pkg_format_mp3_SamplingRate;
import format.mp3.Tools as Pkg_format_mp3_Tools;
import format.tools.BitsInput as Pkg_format_tools_BitsInput;

class Reader {
    public var i: haxe.io.Input;
    public var bits: Pkg_format_tools_BitsInput;
    public var samples: Int;
    public var sampleSize: Int;
    public var any_read: Bool;
    public var id3v2_data: haxe.io.Bytes;
    public var id3v2_version: Int;
    public var id3v2_flags: Int;

    public function new(i: haxe.io.Input) {
        this.i = i;
        i.bigEndian = true;
        this.bits = new Pkg_format_tools_BitsInput(i);
        this.samples = 0;
        this.sampleSize = 0;
        this.any_read = false;
    }

    public function skipID3v2(): Void {
        this.id3v2_version = this.i.readUInt16();
        this.id3v2_flags = this.i.readByte();
        var size: Int = this.i.readByte() & 127;
        size = size << 7 | (this.i.readByte() & 127);
        size = size << 7;
        size = size | (this.i.readByte() & 127);
        size = size << 7;
        size = size | (this.i.readByte() & 127);
        this.id3v2_data = this.i.read(size);
    }

    public function seekFrame(): Pkg_format_mp3_FrameType {
        var b: Int = 0;
        var found: Bool = false;
        try {
            while (true) {
                b = this.i.readByte();
                if (!this.any_read) {
                    this.any_read = true;
                    if (b == 73) {
                        b = this.i.readByte();
                        if (b == 68) {
                            b = this.i.readByte();
                            if (b == 51) {
                                this.skipID3v2();
                            }
                        }
                    }
                }
                if (b == 255) {
                    this.bits.nbits = 0;
                    b = this.bits.readBits(3);
                    if (b == 7) {
                        return Pkg_format_mp3_FrameType.FT_MP3;
                    }
                }
            }
        } catch (var3:Dynamic) {
            var check: Bool = Std.is(var3, haxe.io.Eof);
            if (check) {
                var3;
                return Pkg_format_mp3_FrameType.FT_NONE;
            }
            throw var3;
        }
        return null;
    }

    public function readFrames(): Array<{ var data: haxe.io.Bytes; var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }; }> {
        var ft: Pkg_format_mp3_FrameType;
        var frames: Array<{ var data: haxe.io.Bytes; var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }; }> = new Array();
        while (true) {
            ft = this.seekFrame();
            if (ft == Pkg_format_mp3_FrameType.FT_NONE) {
                break;
            }
            switch (ft) {
                case FT_MP3:
                    var f: { var data: haxe.io.Bytes; var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }; } = this.readFrame();
                    if (f == null) {
                        continue;
                    }
                    frames.push(f);
                case FT_NONE:
            }
        }
        return frames;
    }

    public function readFrameHeader(): { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; } {
        var version: Int = this.bits.readBits(2);
        var layer: Int = this.bits.readBits(2);
        var hasCrc: Bool = !this.bits.readBit();
        if (version != Pkg_format_mp3_Constants_MPEG.Reserved && layer != Pkg_format_mp3_Constants_CLayer.LReserved) {
            var bitrateIdx: Int = this.bits.readBits(4);
            var bitrate: Pkg_format_mp3_Bitrate = Pkg_format_mp3_Tools.getBitrate(version, layer, bitrateIdx);
            var samplingRateIdx: Int = this.bits.readBits(2);
            var samplingRate: Pkg_format_mp3_SamplingRate = Pkg_format_mp3_Tools.getSamplingRate(version, samplingRateIdx);
            var isPadded: Bool = this.bits.readBit();
            var privateBit: Bool = this.bits.readBit();
            if (bitrate == Pkg_format_mp3_Bitrate.BR_Bad || bitrate == Pkg_format_mp3_Bitrate.BR_Free || samplingRate == Pkg_format_mp3_SamplingRate.SR_Bad) {
                return null;
            }
            var channelMode: Int = this.bits.readBits(2);
            var isIntensityStereo: Bool = this.bits.readBit();
            var isMSStereo: Bool = this.bits.readBit();
            var isCopyrighted: Bool = this.bits.readBit();
            var isOriginal: Bool = this.bits.readBit();
            var emphasis: Int = this.bits.readBits(2);
            var crc16: Int = 0;
            if (hasCrc) {
                crc16 = this.i.readUInt16();
            }
            return { version: Pkg_format_mp3_Constants_MPEG.num2Enum(version), layer: Pkg_format_mp3_Constants_CLayer.num2Enum(layer), hasCrc: hasCrc, crc16: crc16, bitrate: bitrate, samplingRate: samplingRate, isPadded: isPadded, privateBit: privateBit, channelMode: Pkg_format_mp3_Constants_CChannelMode.num2Enum(channelMode), isIntensityStereo: isIntensityStereo, isMSStereo: isMSStereo, isCopyrighted: isCopyrighted, isOriginal: isOriginal, emphasis: Pkg_format_mp3_Constants_CEmphasis.num2Enum(emphasis) };
        }
        return null;
    }

    public function readFrame(): { var data: haxe.io.Bytes; var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }; } {
        var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; } = this.readFrameHeader();
        if (header == null || Pkg_format_mp3_Tools.isInvalidFrameHeader(header)) {
            return null;
        }
        try {
            var data: haxe.io.Bytes = this.i.read(Pkg_format_mp3_Tools.getSampleDataSizeHdr(header));
            this.samples += Pkg_format_mp3_Tools.getSampleCountHdr(header);
            this.sampleSize += data.length;
            return { header: header, data: data };
        } catch (var4:Dynamic) {
            var check: Bool = Std.is(var4, haxe.io.Eof);
            if (check) {
                var4;
                return null;
            }
            throw var4;
        }
    }

    public function read(): { var frames: Array<Dynamic>; var id3v2: { var data: haxe.io.Bytes; var flagByte: Int; var versionBytes: Int; }; var sampleCount: Int; var sampleSize: Int; } {
        var var4: { var data: haxe.io.Bytes; var flagByte: Int; var versionBytes: Int; };
        var fs: Array<{ var data: haxe.io.Bytes; var header: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }; }> = this.readFrames();
        var var2: { var frames: Array<Dynamic>; var id3v2: { var data: haxe.io.Bytes; var flagByte: Int; var versionBytes: Int; }; var sampleCount: Int; var sampleSize: Int; } = cast {};
        var2.frames = fs;
        var2.sampleCount = this.samples;
        var2.sampleSize = this.sampleSize;
        if (this.id3v2_data == null) {
            var4 = null;
        } else {
            var4 = { versionBytes: this.id3v2_version, flagByte: this.id3v2_flags, data: this.id3v2_data };
        }
        var2.id3v2 = var4;
        return var2;
    }
}
