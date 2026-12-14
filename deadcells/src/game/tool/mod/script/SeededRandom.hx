// This file has been completely decompiled.
package tool.mod.script;

import libs.Rand;

class SeededRandom {
    public static var p_seededRandom: Rand;

    public static function isBelow(_value: Float): Bool {
        if (tool.mod.script.SeededRandom.p_seededRandom == null) {
            throw "The seeded random from the level is not set yet and cannot be called in a structure script at this point";
        }
        return tool.mod.script.Struct.isRandomBelow(_value);
    }

    public static function range(_lowBound: Float, _highBound: Float): Float {
        if (tool.mod.script.SeededRandom.p_seededRandom == null) {
            throw "The seeded random from the level is not set yet and cannot be called in a structure script at this point";
        }
        var seededRandomP_seededRandom: Rand = tool.mod.script.SeededRandom.p_seededRandom;
        var var15: Float = (seededRandomP_seededRandom.seed * 16807.0) % 2147483647.0;
        seededRandomP_seededRandom.seed = var15;
        return _lowBound + ((Std.int(var15) & 1073741823) : Int) % 10007 / 10007.0 * (_highBound - _lowBound);
    }

    public static function irange(_lowBound: Int, _highBound: Int): Int {
        if (tool.mod.script.SeededRandom.p_seededRandom == null) {
            throw "The seeded random from the level is not set yet and cannot be called in a structure script at this point";
        }
        var seededRandomP_seededRandom: Rand = tool.mod.script.SeededRandom.p_seededRandom;
        var var15: Float = (seededRandomP_seededRandom.seed * 16807.0) % 2147483647.0;
        seededRandomP_seededRandom.seed = var15;
        return _lowBound + ((Std.int(var15) & 1073741823) : Int) % ((_highBound - _lowBound + 1) : Int);
    }

    public static function arrayPick(_array: Array<Dynamic>): Dynamic {
        if (tool.mod.script.SeededRandom.p_seededRandom == null) {
            throw "The seeded random from the level is not set yet and cannot be called in a structure script at this point";
        }
        return tool.mod.script.SeededRandom.p_seededRandom.arrayPick(cast _array);
    }

    public static function arraySplice(_array: Array<Dynamic>): Dynamic {
        if (tool.mod.script.SeededRandom.p_seededRandom == null) {
            throw "The seeded random from the level is not set yet and cannot be called in a structure script at this point";
        }
        return tool.mod.script.SeededRandom.p_seededRandom.arraySplice(cast _array);
    }

    public static function p_getSeededRandom(): Rand {
        return tool.mod.script.SeededRandom.p_seededRandom;
    }
}
