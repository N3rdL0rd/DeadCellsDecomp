// This file has been completely decompiled.
package ui;

import ui.ControlLabel;
import ui.Process;

class FlaskGogglesUI extends Process {
    public function new() {
        super(Main.ME);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(1);
        nativeArray[0] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
    }
}
