// This file has been completely decompiled.
package en.inter;

import ui.HUD;

class BreakableGroundConditional extends en.inter.BreakableGround {
    @:generated public static var __eclids: Array<Int> = [25070, 32866, 47977, 38538];

    @:s public var unlockItem: String;
    @:s public var trackingIcon: String;
    public var oldUnlocked: Bool;
    public var minimapRevealed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, item: String, trackingIcon: String) {
        super(lvl, x, y, w, h);
        this.unlockItem = item;
        this.trackingIcon = trackingIcon;
    }

    public var isUnlocked(get, never): Bool;
    public function get_isUnlocked(): Bool {
        return this._level.game.hero.inventory.hasItem(this.unlockItem);
    }

    public override function minimapTracking(): Void {
        if (this.isUnlocked) {
            HUD.ME.minimap.track(this, 16711680, this.trackingIcon, null, true, null, null, null);
            HUD.ME.minimap.focusOnFullscreen(this);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function postUpdate(): Void {
        if (this.isUnlocked) {
            super.postUpdate();
        }
        this.checkJustUnlocked();
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        this.checkJustUnlocked();
    }

    public function checkJustUnlocked(): Void {
        if (this.oldUnlocked != this.isUnlocked) {
            this.oldUnlocked = this.isUnlocked;
            this.minimapTracking();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGroundConditional.__eclids;
    }
}
