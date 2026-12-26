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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TrainingArmoryButton);

    public var isActivated: Bool;
    public var linkedSpawners: Array<en.inter.RandomWeaponSpawner>;
    public var hasLinkedSpawners: Bool;
    public var spawnedItemsWaves: Array<Array<en.inter.ItemDrop>>;
    public var flushLimit: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.flushLimit = 2;
        this.spawnedItemsWaves = [];
        this.hasLinkedSpawners = false;
        this.linkedSpawners = ([] : Array<en.inter.RandomWeaponSpawner>);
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
                var var23: Float;
                var23 = spawner.cx + spawner.xr - (this.cx + this.xr);
                if ((var23 < 0.0 ? -var23 : var23) < 2.0) {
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
        var spr2: HSprite = this.spr;
                spr2.set(null, "switchCopper_off");
    }

    public function enable(): Void {
        this.isActivated = false;
        var spr2: HSprite = this.spr;
                spr2.set(null, "switchCopper");
    }

    public function respawnItems(): Void {
        for (spawner in this.linkedSpawners) {
            this.delayer.addF(null, spawner.respawnInArmory, spawner.spawnDelayF);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.flush();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.fx.activateATSwitch(this, 10946356);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 10946356);
        var var20: Room;
        if (this._level == null) {
            var20 = null;
        } else {
            var var21: LevelMap = (this._level == null ? null : this._level.map);
            var20 = var21.getRoomAt(this.cx, this.cy);
        }
        if (var20 == null) {
            return;
        }
        var droppedItems: Array<en.inter.ItemDrop> = new Array();
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            var var64: Room;
            if (item._level == null) {
                var64 = null;
            } else {
                var var66: LevelMap = (item._level == null ? null : item._level.map);
                var64 = var66.getRoomAt(item.cx, item.cy);
            }
            var var31: Room;
            if (this._level == null) {
                var31 = null;
            } else {
                var var72: LevelMap = (this._level == null ? null : this._level.map);
                var31 = var72.getRoomAt(this.cx, this.cy);
            }
            if (var64 == var31) {
                var itemCd: tool.Cooldown;
                itemCd = item.cd;
                itemCd._setF(425721856, item.cd.baseFps, false);
                var var105: Float;
                var105 = item.cx + item.xr - (this.cx + this.xr);
                if (Math.abs(var105) < 3.0) {
                    item.inArmory = false;
                    item.hasGravity = true;
                    item.deinterlaceBumpStrength = 0.5;
                    droppedItems.push(item);
                }
            }
        }
        this.spawnedItemsWaves.unshift(droppedItems);
        this.disable();
        this.delayer.addS(null, this.respawnItems, 0.1);
        this.delayer.addS(null, this.enable, 0.5);
    }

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

    public override function getCLID(): Int {
        return en.inter.TrainingArmoryButton.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.linkedSpawners = ([] : Array<en.inter.RandomWeaponSpawner>);
        this.hasLinkedSpawners = false;
        
        this.spawnedItemsWaves = [];
        this.flushLimit = 2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
