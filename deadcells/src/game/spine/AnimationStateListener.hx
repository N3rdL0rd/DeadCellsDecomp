// This file has been completely decompiled.
package spine;

interface AnimationStateListener {
    function start(a0: spine.AnimationState.TrackEntry): Void;
    function interrupt(a0: spine.AnimationState.TrackEntry): Void;
    function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void;
    function end(a0: spine.AnimationState.TrackEntry): Void;
    function dispose(a0: spine.AnimationState.TrackEntry): Void;
    function complete(a0: spine.AnimationState.TrackEntry): Void;
}
