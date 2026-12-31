// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.HUD;

class LockedDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [13827, 30924, 47977, 38538];

    @:s public var keyKind: String;
    @:s public var unlockId: String;

    public function new(lvl: pr.Level, cx: Int, cy: Int, key: String, customId: String) {
        super(lvl, cx, cy);
        this.hei = 96.0;
        this.radius = 24.0;
        var var25: Int = (this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var25) {
            this.onDirChange(var25);
        }
        @:bypassAccessor this.dir = var25;
        this.keyKind = "GenericKey";
        this.autoClose = false;
        (new en.inter.door.LockedDoorButton(this._level, cx - 1, cy - 1, this)).init();
        (new en.inter.door.LockedDoorButton(this._level, cx + 1, cy - 1, this)).init();
        super.set_closed(true);
        this.locked = true;
        if (key != null) {
            this.keyKind = key;
        }
        if (customId == "opened") {
            super.set_closed(false);
        } else {
            if (customId != null && customId.length > 0 && StringTools.startsWith(customId, "unlockId-")) {
                this.unlockId = customId.substring("unlockId-".length, null);
                var userStory: tool.StoryManager;
                userStory = this._level.game.user.story;
                var var52: String;
                var52 = "unlockKeyDoors-" + this.unlockId;
                var var55: Null<Int> = (userStory.counters.exists(var52) ? userStory.counters.get(var52) : 0);
                if (var55 == 1) {
                    super.set_closed(false);
                }
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.keyKind == "DistilleryKey") {
            super.initDoorSkin("keyDoorDistillery", "keyDoorSideDistillery", "hingeBigDoors", null, null, null);
        } else {
            super.initDoorSkin("keyDoor", "keyDoorSide", "hingeBigDoors", null, null, null);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.locked) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            if (!var3.hasMarker("NoMinimap", this.cx, this.cy)) {
                HUD.ME.minimap.track(this, 16711680, "minimapLockDoor", null, null, null, null, null);
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this._closed && this.locked && !this.cd._hasSetF(146800640, 1.6 * this.cd.baseFps, false)) {
            this._level.fx.doorShine(this, 3342335, 0.8, 1.0);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.LockedDoor.__eclids;
    }
}
