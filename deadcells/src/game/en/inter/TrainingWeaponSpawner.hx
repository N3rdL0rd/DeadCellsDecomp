// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.sel.FreeWeaponSelector;

class TrainingWeaponSpawner extends en.Interactive {
    public static var lootGen: level.LootGen;
    public static var __eclids: Array<Int> = [25963, 47977, 38538];

    public var isActivated: Bool;
    public var spawnHeight: Int;
    public var tier: String;
    public var color: Int;
    public var spawnedItems: Array<en.inter.ItemDrop> = ([] : Array<en.inter.ItemDrop>);
    public var maxItemSpawned: Int = 2;
    public var baseSeed: Int;
    public var rseed: Rand;

    public function new(lvl: pr.Level, x: Int, y: Int, seed: Int, tier: String, spawnHei: Int = 0) {
        super(lvl, x, y);
        this.tier = tier;
        this.baseSeed = seed;
        this.spawnHeight = spawnHei;
        this.color = Main.ME.options.getTierColor(tier);
        this.hei = 31.200000000000003;
        this.isActivated = false;
        if (en.inter.TrainingWeaponSpawner.lootGen == null) {
            en.inter.TrainingWeaponSpawner.lootGen = new level.LootGen(lvl.game.user, [lvl.map], lvl.map.seed, lvl.game.data.tierDistribution, lvl.game.hero, false, true);
        }
    }

    public var training(get, never): tool.training.TrainingMode;
    public function get_training(): tool.training.TrainingMode {
        return this._level.game.training;
    }

    public var weaponLevel(get, set): Int;
    public function get_weaponLevel(): Int {
        return this.training.weaponLevel;
    }

    public function set_weaponLevel(v: Int): Int {
        this.training.weaponLevel = v;
        return v;
    }

    public var weaponQuality(get, set): Int;
    public function get_weaponQuality(): Int {
        return this.training.weaponQuality;
    }

    public function set_weaponQuality(v: Int): Int {
        this.training.weaponQuality = v;
        return v;
    }

    public var weaponColorless(get, set): Bool;
    public function get_weaponColorless(): Bool {
        return this.training.weaponColorless;
    }

    public function set_weaponColorless(v: Bool): Bool {
        this.training.weaponColorless = v;
        return v;
    }

    public var weaponLegendary(get, set): Bool;
    public function get_weaponLegendary(): Bool {
        return this.training.weaponLegendary;
    }

    public function set_weaponLegendary(v: Bool): Bool {
        this.training.weaponLegendary = v;
        return v;
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(31, 99999.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "switchCopper", null, null, null, null, null, null);
        super.setGlowColor(this.color, null, null, null);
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
        e.addActivate(Lang.t._("Activer"), null, null);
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

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var itemSelectorUI: FreeWeaponSelector = new FreeWeaponSelector(this.spawnItem, this.tier, this.weaponLevel + 1, this.weaponQuality, this.weaponColorless, this.weaponLegendary, this);
    }

    public function flush(): Void {
        if (this.spawnedItems.length >= this.maxItemSpawned) {
            this.spawnedItems[this.maxItemSpawned - 1].destroy();
        }
    }

    public function spawnItem(item: String): Void {
        var random: Int = Std.random(999);
        this.rseed = new Rand(this.baseSeed + random);
        var inventItem: tool.InventItem = tool.InventItem.fromItem(item, null);
        if (inventItem != null) {
            if (this.weaponLegendary) {
                en.inter.TrainingWeaponSpawner.lootGen.finalizeLegendaryItem(inventItem, this.weaponLevel, true, null, null);
            } else {
                en.inter.TrainingWeaponSpawner.lootGen.finalizeItem(inventItem, this.weaponLevel, true, null, null);
            }
            var i: Int = 0;
            var weaponQuality: Int = this.weaponQuality;
            while (i < weaponQuality) {
                i++;
                inventItem.addAffix("QualityUp");
            }
            if (this.weaponColorless && !this.weaponLegendary) {
                inventItem.addAffix("Colorless");
            }
            var spawnCy: Int = this.cy - this.spawnHeight;
            var spawnedItem: en.inter.ItemDrop = en.inter.ItemDrop.spawn(this._level, this.cx, spawnCy, inventItem, true);
            spawnedItem.setPosCase(spawnedItem.cx, spawnedItem.cy, this.xr, this.yr);
            this.spawnedItems.push(spawnedItem);
            this.onSpawnItem();
        }
    }

    public function onSpawnItem(): Void {
        this.flush();
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.temple_switch, this.getFootX(), this.getFootY(), null, null, null);
        this._level.fx.activateATSwitch(this, this.color);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), this.color);
        this.disable();
        this.delayer.addS(null, this.enable, 0.5);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingWeaponSpawner.__eclids;
    }
}
