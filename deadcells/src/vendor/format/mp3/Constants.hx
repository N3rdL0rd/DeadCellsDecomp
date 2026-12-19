package format.mp3;

import format.mp3.Bitrate as Pkg_format_mp3_Bitrate;
import format.mp3.ChannelMode as Pkg_format_mp3_ChannelMode;
import format.mp3.Emphasis as Pkg_format_mp3_Emphasis;
import format.mp3.Layer as Pkg_format_mp3_Layer;
import format.mp3.MPEGVersion as Pkg_format_mp3_MPEGVersion;
import format.mp3.SamplingRate as Pkg_format_mp3_SamplingRate;

class MPEG {
    public static var Reserved: Int = 1;
    public static var V1_Bitrates: Array<Array<Pkg_format_mp3_Bitrate>> = [[Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_40, Pkg_format_mp3_Bitrate.BR_48, Pkg_format_mp3_Bitrate.BR_56, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_80, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_112, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_192, Pkg_format_mp3_Bitrate.BR_224, Pkg_format_mp3_Bitrate.BR_256, Pkg_format_mp3_Bitrate.BR_320, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_48, Pkg_format_mp3_Bitrate.BR_56, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_80, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_112, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_192, Pkg_format_mp3_Bitrate.BR_224, Pkg_format_mp3_Bitrate.BR_256, Pkg_format_mp3_Bitrate.BR_320, Pkg_format_mp3_Bitrate.BR_384, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_192, Pkg_format_mp3_Bitrate.BR_224, Pkg_format_mp3_Bitrate.BR_256, Pkg_format_mp3_Bitrate.BR_288, Pkg_format_mp3_Bitrate.BR_320, Pkg_format_mp3_Bitrate.BR_352, Pkg_format_mp3_Bitrate.BR_384, Pkg_format_mp3_Bitrate.BR_416, Pkg_format_mp3_Bitrate.BR_448, Pkg_format_mp3_Bitrate.BR_Bad]];
    public static var V2_Bitrates: Array<Array<Pkg_format_mp3_Bitrate>> = [[Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_8, Pkg_format_mp3_Bitrate.BR_16, Pkg_format_mp3_Bitrate.BR_24, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_40, Pkg_format_mp3_Bitrate.BR_48, Pkg_format_mp3_Bitrate.BR_56, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_80, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_112, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_144, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_8, Pkg_format_mp3_Bitrate.BR_16, Pkg_format_mp3_Bitrate.BR_24, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_40, Pkg_format_mp3_Bitrate.BR_48, Pkg_format_mp3_Bitrate.BR_56, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_80, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_112, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_144, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_Bad], [Pkg_format_mp3_Bitrate.BR_Free, Pkg_format_mp3_Bitrate.BR_32, Pkg_format_mp3_Bitrate.BR_48, Pkg_format_mp3_Bitrate.BR_56, Pkg_format_mp3_Bitrate.BR_64, Pkg_format_mp3_Bitrate.BR_80, Pkg_format_mp3_Bitrate.BR_96, Pkg_format_mp3_Bitrate.BR_112, Pkg_format_mp3_Bitrate.BR_128, Pkg_format_mp3_Bitrate.BR_144, Pkg_format_mp3_Bitrate.BR_160, Pkg_format_mp3_Bitrate.BR_176, Pkg_format_mp3_Bitrate.BR_192, Pkg_format_mp3_Bitrate.BR_224, Pkg_format_mp3_Bitrate.BR_256, Pkg_format_mp3_Bitrate.BR_Bad]];
    public static var SamplingRates: Array<Array<Pkg_format_mp3_SamplingRate>> = [[Pkg_format_mp3_SamplingRate.SR_11025, Pkg_format_mp3_SamplingRate.SR_12000, Pkg_format_mp3_SamplingRate.SR_8000, Pkg_format_mp3_SamplingRate.SR_Bad], [Pkg_format_mp3_SamplingRate.SR_Bad, Pkg_format_mp3_SamplingRate.SR_Bad, Pkg_format_mp3_SamplingRate.SR_Bad, Pkg_format_mp3_SamplingRate.SR_Bad], [Pkg_format_mp3_SamplingRate.SR_22050, Pkg_format_mp3_SamplingRate.SR_24000, Pkg_format_mp3_SamplingRate.SR_12000, Pkg_format_mp3_SamplingRate.SR_Bad], [Pkg_format_mp3_SamplingRate.SR_44100, Pkg_format_mp3_SamplingRate.SR_48000, Pkg_format_mp3_SamplingRate.SR_32000, Pkg_format_mp3_SamplingRate.SR_Bad]];

    public static function bitrateEnum2Num(br: Pkg_format_mp3_Bitrate): Int {
        switch (br) {
            case BR_8:
                return 8;
            case BR_16:
                return 16;
            case BR_24:
                return 24;
            case BR_32:
                return 32;
            case BR_40:
                return 40;
            case BR_48:
                return 48;
            case BR_56:
                return 56;
            case BR_64:
                return 64;
            case BR_80:
                return 80;
            case BR_96:
                return 96;
            case BR_112:
                return 112;
            case BR_128:
                return 128;
            case BR_144:
                return 144;
            case BR_160:
                return 160;
            case BR_176:
                return 176;
            case BR_192:
                return 192;
            case BR_224:
                return 224;
            case BR_256:
                return 256;
            case BR_288:
                return 288;
            case BR_320:
                return 320;
            case BR_352:
                return 352;
            case BR_384:
                return 384;
            case BR_416:
                return 416;
            case BR_448:
                return 448;
            case BR_Free:
                return 0;
            case BR_Bad:
                return -1;
            default:
                return 0;
        }
    }

    public static function srEnum2Num(sr: Pkg_format_mp3_SamplingRate): Int {
        switch (sr) {
            case SR_8000:
                return 8000;
            case SR_11025:
                return 11025;
            case SR_12000:
                return 12000;
            case SR_22050:
                return 22050;
            case SR_24000:
                return 24000;
            case SR_32000:
                return 32000;
            case SR_44100:
                return 44100;
            case SR_48000:
                return 48000;
            case SR_Bad:
                return -1;
            default:
                return 0;
        }
    }

    public static function num2Enum(m: Int): Pkg_format_mp3_MPEGVersion {
        switch (m) {
            case 0:
                return Pkg_format_mp3_MPEGVersion.MPEG_V25;
            case 2:
                return Pkg_format_mp3_MPEGVersion.MPEG_V2;
            case 3:
                return Pkg_format_mp3_MPEGVersion.MPEG_V1;
            default:
                return Pkg_format_mp3_MPEGVersion.MPEG_Reserved;
        }
    }

    public static function enum2Num(m: Pkg_format_mp3_MPEGVersion): Int {
        switch (m) {
            case MPEG_V1:
                return 3;
            case MPEG_V2:
                return 2;
            case MPEG_V25:
                return 0;
            case MPEG_Reserved:
                return MPEG.Reserved;
            default:
                return 0;
        }
    }
}

class CLayer {
    public static var LReserved: Int = 0;

    public static function num2Enum(l: Int): Pkg_format_mp3_Layer {
        switch (l) {
            case 1:
                return Pkg_format_mp3_Layer.Layer3;
            case 2:
                return Pkg_format_mp3_Layer.Layer2;
            case 3:
                return Pkg_format_mp3_Layer.Layer1;
            default:
                return Pkg_format_mp3_Layer.LayerReserved;
        }
    }
}

class CChannelMode {
    public static function num2Enum(c: Int): Pkg_format_mp3_ChannelMode {
        switch (c) {
            case 0:
                return Pkg_format_mp3_ChannelMode.Stereo;
            case 1:
                return Pkg_format_mp3_ChannelMode.JointStereo;
            case 2:
                return Pkg_format_mp3_ChannelMode.DualChannel;
            case 3:
                return Pkg_format_mp3_ChannelMode.Mono;
            default:
                throw "assert";
        }
    }
}

class CEmphasis {
    public static function num2Enum(c: Int): Pkg_format_mp3_Emphasis {
        switch (c) {
            case 0:
                return Pkg_format_mp3_Emphasis.NoEmphasis;
            case 1:
                return Pkg_format_mp3_Emphasis.Ms50_15;
            case 2:
                return Pkg_format_mp3_Emphasis.InvalidEmphasis;
            case 3:
                return Pkg_format_mp3_Emphasis.CCIT_J17;
            default:
                throw "assert";
        }
    }
}
