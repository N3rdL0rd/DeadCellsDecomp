package hxd.snd;

class Data {
    public var samples: Int;
    public var samplingRate: Int;
    public var sampleFormat: hxd.snd.SampleFormat;
    public var channels: Int;

    public function isLoading(): Bool {
        return false;
    }

    public function decode(out: haxe.io.Bytes, outPos: Int, sampleStart: Int, sampleCount: Int): Void {
        var count: Int;
        var bpp: Int = this.getBytesPerSample();
        if (sampleStart < 0 || sampleCount < 0 || outPos < 0 || out.length < outPos + sampleCount * bpp) {
            var s: String = "sampleStart = " + sampleStart;
            s = s + " sampleCount = " + sampleCount;
            s = s + " outPos = " + outPos;
            s = s + " bpp = " + bpp;
            s = s + " out.length = " + out.length;
            throw s;
        }
        if (sampleStart + sampleCount >= this.samples) {
            count = 0;
            if (sampleStart < this.samples) {
                count = this.samples - sampleStart;
                this.decodeBuffer(out, outPos, sampleStart, count);
            }
        } else {
            this.decodeBuffer(out, outPos, sampleStart, sampleCount);
            return;
        }
        out.fill(outPos + count * bpp, (sampleCount - count) * bpp, 0);
    }

    public function resample(rate: Int, format_: hxd.snd.SampleFormat, channels: Int): hxd.snd.Data {
        if (this.sampleFormat == format_ && this.samplingRate == rate && this.channels == channels) {
            return this;
        }
        var newSamples: Int = std.Math.ceil(this.samples * (rate / this.samplingRate));
        var bpp: Int = this.getBytesPerSample();
        var data: haxe.io.Bytes = haxe.io.Bytes.alloc(bpp * this.samples);
        this.decodeBuffer(data, 0, 0, this.samples);
        var var28: Int = Type.enumIndex(format_);
        switch (var28) {
            case 0:
                var28 = 1;
            case 1:
                var28 = 2;
            case 2:
                var28 = 4;
        }
        var out: haxe.io.Bytes = haxe.io.Bytes.alloc(channels * newSamples * var28);
        this.resampleBuffer(out, 0, data, 0, rate, format_, channels, this.samples);
        var data1: hxd.snd.WavData = new hxd.snd.WavData(null);
        data1.channels = channels;
        data1.samples = newSamples;
        data1.sampleFormat = format_;
        data1.samplingRate = rate;
        data1.rawData = out;
        return data1;
    }

    public function resampleBuffer(out: haxe.io.Bytes, outPos: Int, input: haxe.io.Bytes, inPos: Int, rate: Int, format_: hxd.snd.SampleFormat, channels: Int, samples: Int): Void {
        var i: Int;
        var sl: Int;
        var sr: Int;
        var s: Int;
        var commonChannels: Int;
        var sval1: Float = 0.0;
        var var108: Int;
        var var109: Int;
        var var122: Int;
        var var123: Int;
        var bpp: Int = this.getBytesPerSample();
        var newSamples: Int = std.Math.ceil(samples * (rate / this.samplingRate));
        var resample: Bool = samples != newSamples;
        if (!resample && this.sampleFormat == hxd.snd.SampleFormat.I16 && format_ == hxd.snd.SampleFormat.I16 && channels == 1 && this.channels == 2) {
            var r: Int = inPos;
            var w: Int = outPos;
            i = 0;
            while (i < samples) {
                i++;
                if ((r + 1 : UInt) >= (input.length : UInt)) {
                    sl = 0;
                } else {
                    sl = (@:privateAccess input.b).getUI16(r);
                }
                r += 2;
                if ((r + 1 : UInt) >= (input.length : UInt)) {
                    sr = 0;
                } else {
                    sr = (@:privateAccess input.b).getUI16(r);
                }
                r += 2;
                if (sl ^ sr >= 32768) {
                    if (sl & 32768 != 0) {
                        sl = sl | -65536;
                    }
                    if (sr & 32768 != 0) {
                        sr = sr | -65536;
                    }
                    s = sl + sr >> 1 & 65535;
                } else {
                    s = sl + sr >> 1;
                }
                if ((w + 1 : UInt) >= (out.length : UInt)) {
                    throw haxe.io.Error.OutsideBounds;
                }
                (@:privateAccess out.b).setUI16(w, s);
                w += 2;
            }
            return;
        }
        var srcChannels: Int = this.channels;
        if (channels < srcChannels) {
            commonChannels = channels;
        } else {
            commonChannels = srcChannels;
        }
        var extraChannels: Int = channels - commonChannels;
        var sval: Float = 0.0;
        var ival: Int = 0;
        var var23: Int = 0;
        while (var23 < newSamples) {
            i = var23;
            var23++;
            var targetSample: Float = i / (newSamples - 1) * (samples - 1);
            var isample: Int = Std.int(targetSample);
            var offset: Float = targetSample - isample;
            var srcPos: Int = inPos + isample * bpp;
            if (isample == samples - 1) {
                resample = false;
            }
            var k: Int = 0;
            while (k < commonChannels) {
                k++;
                var sval2: Float = 0.0;
                var var34: Int = Type.enumIndex(this.sampleFormat);
                switch (var34) {
                    case 0:
                        var get2: Int = input.get(srcPos);
                        sval1 = get2 / 255.0;
                        if (resample) {
                            sval2 = input.get(srcPos + bpp) / 255.0;
                        }
                        srcPos++;
                    case 1:
                        if ((srcPos + 1 : UInt) >= (input.length : UInt)) {
                            var108 = 0;
                            var109 = 0;
                        } else {
                            var108 = (@:privateAccess input.b).getUI16(srcPos);
                            var109 = var108;
                        }
                        sval1 = (var108 & 32768 == 0 ? var109 : var109 | -65536) / 32768.0;
                        if (resample) {
                            if ((srcPos + bpp + 1 : UInt) >= (input.length : UInt)) {
                                var122 = 0;
                                var123 = 0;
                            } else {
                                var122 = (@:privateAccess input.b).getUI16(srcPos + bpp);
                                var123 = var122;
                            }
                            sval2 = (var122 & 32768 == 0 ? var123 : var123 | -65536) / 32768.0;
                        }
                        srcPos += 2;
                    case 2:
                        var float: Float = input.getFloat(srcPos);
                        sval1 = float;
                        if (resample) {
                            sval2 = input.getFloat(srcPos + bpp);
                        }
                        srcPos += 4;
                }
                var var140: Float = (resample ? sval1 + offset * (sval2 - sval1) : sval1);
                sval = var140;
                switch (format_) {
                    case UI8:
                        var var146: Int = Std.int((var140 + 1.0) * 128.0);
                        ival = var146;
                        if (var146 > 255) {
                            ival = 255;
                        }
                        var var149: Int = outPos;
                        outPos++;
                        out.set(var149, ival);
                    case I16:
                        ival = Std.int(var140 * 32768.0);
                        ival = (ival > 32767 ? 32767 : ival & 65535);
                        if ((outPos + 1 : UInt) >= (out.length : UInt)) {
                            throw haxe.io.Error.OutsideBounds;
                        }
                        (@:privateAccess out.b).setUI16(outPos, ival);
                        outPos += 2;
                    case F32:
                        out.setFloat(outPos, var140);
                        outPos += 4;
                }
            }
            i = 0;
            while (i < extraChannels) {
                i++;
                switch (format_) {
                    case UI8:
                        var var166: Int = outPos;
                        outPos++;
                        out.set(var166, ival);
                    case I16:
                        if ((outPos + 1 : UInt) >= (out.length : UInt)) {
                            throw haxe.io.Error.OutsideBounds;
                        }
                        (@:privateAccess out.b).setUI16(outPos, ival);
                        outPos += 2;
                    case F32:
                        out.setFloat(outPos, sval);
                        outPos += 4;
                }
            }
        }
    }

    public function decodeBuffer(out: haxe.io.Bytes, outPos: Int, sampleStart: Int, sampleCount: Int): Void {
        throw "Not implemented";
    }

    public function getBytesPerSample(): Int {
        var var1: Int = Type.enumIndex(this.sampleFormat);
        switch (var1) {
            case 0:
                var1 = 1;
            case 1:
                var1 = 2;
            case 2:
                var1 = 4;
        }
        return this.channels * var1;
    }

    public function load(onEnd: (Void -> Void)): Void {
        onEnd();
    }

    public function get_duration(): Float {
        return this.samples / this.samplingRate;
    }
}
