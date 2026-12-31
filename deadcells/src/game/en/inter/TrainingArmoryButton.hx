// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TrainingArmoryButton extends en.Interactive {
    public static var __eclids: Array<Int> = [6096, 47977, 38538];

    public var isActivated: Bool;
    public var linkedSpawners: Array<en.inter.RandomWeaponSpawner> = ([] : Array<en.inter.RandomWeaponSpawner>);
    public var hasLinkedSpawners: Bool = false;
    public var spawnedItemsWaves: Array<Array<en.inter.ItemDrop>> = [];
    public var flushLimit: Int = 2;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(31, 99999.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.hasLinkedSpawners) {
            for (spawner in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63211) : Array<en.inter.RandomWeaponSpawner>)) {
                var value: Float;
                value = spawner.cx + spawner.xr - (this.cx + this.xr);
                if ((value < 0.0 ? -value : value) < 2.0) {
                    this.linkedSpawners.push(spawner);
                }
            }
            this.hasLinkedSpawners = true;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "switchCopper", null, null, null, null, null, null);
        super.setGlowColor(10946356, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public function disable(): Void {
        this.isActivated = true;
        var spr: HSprite = this.spr;
                spr.set(null, "switchCopper_off");
    }

    public function enable(): Void {
        this.isActivated = false;
        var spr: HSprite = this.spr;
                spr.set(null, "switchCopper");
    }

    public function respawnItems(): Void {
        for (spawner in this.linkedSpawners) {
            this.delayer.addF(null, spawner.respawnInArmory, spawner.spawnDelayF);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void { super.onActivate(by, lp); this.flush(); var audioRecv = this._level.lAudio; var loader: hxd.res.Loader = hxd.Res.get_loader(); audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null); this._level.fx.activateATSwitch(this, 10946356); this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 10946356); var roomAt: Room; if (this._level == null) { roomAt = null; } else { var levelMap: LevelMap = (this._level == null ? null : this._level.map); roomAt = levelMap.getRoomAt(this.cx, this.cy); } if (roomAt == null) { return; } var droppedItems: Array<en.inter.ItemDrop> = new Array(); for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) { var roomAt2: Room; if (item._level == null) { roomAt2 = null; } else { var levelMap2: LevelMap = (item._level == null ? null : item._level.map); roomAt2 = levelMap2.getRoomAt(item.cx, item.cy); } var roomAt3: Room; if (this._level == null) { roomAt3 = null; } else { var levelMap3: LevelMap = (this._level == null ? null : this._level.map); roomAt3 = levelMap3.getRoomAt(this.cx, this.cy); } if (roomAt2 == roomAt3) { var itemCd: tool.Cooldown = item.cd; itemCd._setF(425721856, item.cd.baseFps, false); var value: Float = item.cx + item.xr - (this.cx + this.xr); if ((value < 0.0 ? -value : value) < 3.0) { item.inArmory = false; item.hasGravity = true; item.deinterlaceBumpStrength = 0.5; droppedItems.push(item); } } } this.spawnedItemsWaves.unshift(droppedItems); this.disable(); this.delayer.addS(null, this.respawnItems, 0.1); this.delayer.addS(null, this.enable, 0.5); }

    public function flush(): Void {
        if (this.spawnedItemsWaves.length >= this.flushLimit) {
            for (item in (cast this.spawnedItemsWaves[this.flushLimit - 1] : Array<en.inter.ItemDrop>)) {
                item.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingArmoryButton.__eclids;
    }
}
