// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.HUD;

class CardLockedDoor extends en.inter.door.LockedDoor {
    public static var __eclids: Array<Int> = [63440, 13827, 30924, 47977, 38538];

    @:s public var heroHasCard: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, key: String, customId: String) {
        super(lvl, cx, cy, key, customId);
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var keyKind: String = this.keyKind;
        switch (keyKind) {
            case "BankFloor1Keycard":
                super.initDoorSkin("entrance/floor1Door", "entrance/floor1DoorSide", "entrance/hingefloor1Door", null, null, this._level.slib);
            case "BankFloor2Keycard":
                super.initDoorSkin("entrance/floor2Door", "entrance/floor2DoorSide", "entrance/hingefloor2Door", null, null, this._level.slib);
            case "BankFloor3Keycard":
                super.initDoorSkin("entrance/floor3Door", "entrance/floor3DoorSide", "entrance/hingefloor3Door", null, null, this._level.slib);
        }
        this.gradient.alpha = 0.3;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (this._closed && !this._breakable && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.ThrowingSpearWeapon)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(635437056, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "resetTpItems") {
            this._level.game.hero.resetTpItems();
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        if (!levelMap.hasMarker("NoMinimap", this.cx, this.cy)) {
            var minimapSpriteId: String = "";
            var keyKind: String = this.keyKind;
            switch (keyKind) {
                case "BankFloor1Keycard":
                    minimapSpriteId = "minimapLockDoorBank1";
                case "BankFloor2Keycard":
                    minimapSpriteId = "minimapLockDoorBank2";
                case "BankFloor3Keycard":
                    minimapSpriteId = "minimapLockDoorBank3";
            }
            if (!this.heroHasCard) {
                HUD.ME.minimap.track(this, null, minimapSpriteId, null, null, null, null, null);
            } else {
                HUD.ME.minimap.track(this, null, minimapSpriteId, null, true, null, null, null);
                HUD.ME.minimap.focusOnFullscreen(this);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.CardLockedDoor.__eclids;
    }
}
