// This file has been completely decompiled.
package tool.mod.script;

import level.RoomNode as LevelRoomNode;

class ExitNode extends tool.mod.script.RoomNode {
    public function new(_roomNode: LevelRoomNode) {
        super(_roomNode);
    }

    public function setTitleAndColor(_exitTitle: String, _exitColor: Int): tool.mod.script.ExitNode {
        this.p_RoomNode.exitName = _exitTitle;
        this.p_RoomNode.exitColor = _exitColor;
        return this;
    }
}
