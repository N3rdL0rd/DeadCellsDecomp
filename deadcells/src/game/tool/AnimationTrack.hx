// This file has been completely decompiled.
package tool;

abstract AnimationTrack(Array<Int>) from Array<Int> to Array<Int> {
    public function new(arr: Array<Int>) {
        this = arr;
    }

    public function x(frame: Int): Int {
        return this[frame * 3];
    }

    public function y(frame: Int): Int {
        return this[frame * 3 + 1];
    }
}
