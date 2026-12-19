// This file has been completely decompiled.
package libs;

class RandMap {
    public var data: Array<Float>;
    public var freqs: Array<Float>;
    public var weights: Array<Float>;
    public var noises: Array<Array<Float>>;
    public var rnd: (Void -> Float);

    public function new(size: Int, freqs: Array<Float>, weights: Array<Float>, rnd: (Void -> Float)) {
        if (freqs.length != weights.length) {
            throw "freqs & weights must have the same number of elements";
        }
        this.freqs = freqs;
        this.weights = weights;
        var var7: Array<Float> = ([] : Array<Float>);
        if (size > 0) {
            var7[size - 1] = cast(null, Float);
        }
        this.data = var7;
        this.rnd = (rnd == null ? Math.random : rnd);
        var freqsLength: Int = freqs.length;
        var var15: Array<Array<Float>> = ([] : Array<Array<Float>>);
        if (freqsLength > 0) {
            var15[freqsLength - 1] = cast null;
        }
        this.noises = var15;
        var freqsLength2: Int = freqs.length;
        for (i in 0...freqsLength2) {
            var dataLength: Int;
            dataLength = this.data.length;
            var var47: Array<Float>;
            var47 = ([] : Array<Float>);
            if (dataLength > 0) {
                var47[dataLength - 1] = cast(null, Float);
            }
            this.noises[i] = var47;
        }
        this.shuffle();
    }

    public function shuffle(): Void {
        if (this.data.length == 1) {
            this.data[0] = this.rnd();
            return;
        }
        var freqsLength: Int = this.freqs.length;
        for (i in 0...freqsLength) {
            var phase: Float;
            phase = this.rnd() * 2.0 * Math.PI;
            var dataLength: Int;
            dataLength = this.data.length;
            for (j in 0...dataLength) {
                var var38: Array<Float>;
                var38 = this.noises[i];
                var38[j] = Math.sin(2.0 * Math.PI * this.freqs[i] * j / this.data.length + phase);
            }
        }
        var dataLength2: Int = this.data.length;
        for (i in 0...dataLength2) {
            this.data[i] = 0.0;
        }
        var noisesLength: Int = this.noises.length;
        for (i in 0...noisesLength) {
            var dataLength3: Int;
            dataLength3 = this.data.length;
            for (j in 0...dataLength3) {
                var data2: Array<Float>;
                data2 = this.data;
                var varrmw0: Float;
                varrmw0 = data2[j];
                data2[j] = varrmw0 + this.weights[i] * this.noises[i][j];
            }
        }
        var max: Float = 0.0;
        var min: Float = Math.POSITIVE_INFINITY;
        for (v in this.data) {
            if (max < v) {
                max = v;
            }
            if (v < min) {
                min = v;
            }
        }
        var scale: Float = max - min;
        if (scale == 0.0) {
            scale = 1.0;
        }
        var dataLength4: Int = this.data.length;
        for (i in 0...dataLength4) {
            this.data[i] = (this.data[i] - min) / scale;
        }
    }

    public function getDensityThreshold(density: Float): Float {
        var dataLength: Int = this.data.length;
        var var5: Array<Int> = ([] : Array<Int>);
        if (dataLength > 0) {
            var5[dataLength - 1] = cast(null, Int);
        }
        var indices: Array<Int> = var5;
        var dataLength2: Int = this.data.length;
        for (i in 0...dataLength2) {
            indices[i] = i;
        }
        indices.sort(this.sortIndices);
        var max: Float = density * this.data.length;
        var indicesLength: Int = indices.length;
        for (i in 0...indicesLength) {
            var threshold: Float;
            threshold = this.data[indices[i]];
            var d: Int;
            d = 0;
            for (v in this.data) {
                if (v >= threshold) {
                    d++;
                }
            }
            if (d >= max) {
                return threshold;
            }
        }
        return 1.0;
    }

    public function sortIndices(a: Int, b: Int): Int {
        var va: Float = this.data[a];
        var vb: Float = this.data[b];
        if (vb < va) {
            return -1;
        }
        return (va < vb ? 1 : 0);
    }
}
