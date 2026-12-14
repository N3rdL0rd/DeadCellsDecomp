// This file has been completely decompiled.
package libs.heaps.slib;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

interface SpriteInterface {
    function totalFrames(): Int;
    function toString(): String;
    function setFrame(a0: Int): Void;
    function set(a0: SpriteLib, a1: String, a2: Int = 0, a3: Bool = false): Void;
    function remove(): Void;
    var lib: SpriteLib;
    var groupName: String;
    function get_anim(): AnimManager;
    var frame: Int;
    var destroyed: Bool;
    var animAllocated(get, never): Bool;
    var anim(get, never): AnimManager;
}
