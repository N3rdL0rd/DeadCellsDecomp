package format.mp3;

import format.mp3.Bitrate as Pkg_format_mp3_Bitrate;
import format.mp3.ChannelMode as Pkg_format_mp3_ChannelMode;
import format.mp3.Constants.CLayer as Pkg_format_mp3_Constants_CLayer;
import format.mp3.Constants.MPEG as Pkg_format_mp3_Constants_MPEG;
import format.mp3.Emphasis as Pkg_format_mp3_Emphasis;
import format.mp3.Layer as Pkg_format_mp3_Layer;
import format.mp3.MPEGVersion as Pkg_format_mp3_MPEGVersion;
import format.mp3.SamplingRate as Pkg_format_mp3_SamplingRate;

class Tools {
    public static function getSampleCountHdr(hdr: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }): Int {
        return Tools.getSampleCount(Pkg_format_mp3_Constants_MPEG.enum2Num(hdr.version));
    }

    public static function getSampleCount(mpegVersion: Int): Int {
        return (mpegVersion == 3 ? 1152 : 576);
    }

    public static function getSampleDataSizeHdr(hdr: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }): Int {
        return Tools.getSampleDataSize(Pkg_format_mp3_Constants_MPEG.enum2Num(hdr.version), Pkg_format_mp3_Constants_MPEG.bitrateEnum2Num(hdr.bitrate), Pkg_format_mp3_Constants_MPEG.srEnum2Num(hdr.samplingRate), hdr.isPadded, hdr.hasCrc);
    }

    public static function getSampleDataSize(mpegVersion: Int, bitrate: Int, samplingRate: Int, isPadded: Bool, hasCrc: Bool): Int {
        return Std.int(((mpegVersion == 3 ? 144 : 72) * bitrate * 1000 : Int) / samplingRate) + (isPadded ? 1 : 0) - (hasCrc ? 2 : 0) - 4;
    }

    public static function isInvalidFrameHeader(hdr: { var bitrate: Pkg_format_mp3_Bitrate; var channelMode: Pkg_format_mp3_ChannelMode; var crc16: Int; var emphasis: Pkg_format_mp3_Emphasis; var hasCrc: Bool; var isCopyrighted: Bool; var isIntensityStereo: Bool; var isMSStereo: Bool; var isOriginal: Bool; var isPadded: Bool; var layer: Pkg_format_mp3_Layer; var privateBit: Bool; var samplingRate: Pkg_format_mp3_SamplingRate; var version: Pkg_format_mp3_MPEGVersion; }): Bool {
        return hdr.version == Pkg_format_mp3_MPEGVersion.MPEG_Reserved || hdr.layer == Pkg_format_mp3_Layer.LayerReserved || hdr.bitrate == Pkg_format_mp3_Bitrate.BR_Bad || hdr.bitrate == Pkg_format_mp3_Bitrate.BR_Free || hdr.samplingRate == Pkg_format_mp3_SamplingRate.SR_Bad;
    }

    public static function getSamplingRate(mpegVersion: Int, samplingRateIdx: Int): Pkg_format_mp3_SamplingRate {
        return Pkg_format_mp3_Constants_MPEG.SamplingRates[mpegVersion][samplingRateIdx];
    }

    public static function getBitrate(mpegVersion: Int, layerIdx: Int, bitrateIdx: Int): Pkg_format_mp3_Bitrate {
        var var8: Array<Dynamic>;
        if (mpegVersion == Pkg_format_mp3_Constants_MPEG.Reserved || layerIdx == Pkg_format_mp3_Constants_CLayer.LReserved) {
            return Pkg_format_mp3_Bitrate.BR_Bad;
        }
        if (mpegVersion == 3) {
            var8 = Pkg_format_mp3_Constants_MPEG.V1_Bitrates;
        } else {
            var8 = Pkg_format_mp3_Constants_MPEG.V2_Bitrates;
        }
        return var8[layerIdx][bitrateIdx];
    }
}
