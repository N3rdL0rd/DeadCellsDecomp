// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.sel.FreeWeaponSelector;

class TrainingWeaponSpawner extends en.Interactive {
    public static var lootGen: level.LootGen;
    public static var __eclids: Array<Int> = [25963, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TrainingWeaponSpawner);

    public var isActivated: Bool;
    public var spawnHeight: Int;
    public var tier: String;
    public var color: Int;
    public var spawnedItems: Array<en.inter.ItemDrop>;
    public var maxItemSpawned: Int;
    public var baseSeed: Int;
    public var rseed: Rand;

    public function new(lvl: pr.Level, x: Int, y: Int, seed: Int, tier: String, spawnHei: Int = 0) {
        this.maxItemSpawned = 2;
        this.spawnedItems = ([] : Array<en.inter.ItemDrop>);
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

    public function get_training(): tool.training.TrainingMode {
        return this._level.game.training;
    }

    public function get_weaponLevel(): Int {
        return this.get_training().weaponLevel;
    }

    public function set_weaponLevel(v: Int): Int {
        this.get_training().weaponLevel = v;
        return v;
    }

    public function get_weaponQuality(): Int {
        return this.get_training().weaponQuality;
    }

    public function set_weaponQuality(v: Int): Int {
        this.get_training().weaponQuality = v;
        return v;
    }

    public function get_weaponColorless(): Bool {
        return this.get_training().weaponColorless;
    }

    public function set_weaponColorless(v: Bool): Bool {
        this.get_training().weaponColorless = v;
        return v;
    }

    public function get_weaponLegendary(): Bool {
        return this.get_training().weaponLegendary;
    }

    public function set_weaponLegendary(v: Bool): Bool {
        this.get_training().weaponLegendary = v;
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
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public function disable(): Void {
        this.isActivated = true;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper_off") {
            spr2.groupName = "switchCopper_off";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public function enable(): Void {
        this.isActivated = false;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper") {
            spr2.groupName = "switchCopper";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var itemSelectorUI: FreeWeaponSelector = new FreeWeaponSelector(this.spawnItem, this.tier, this.get_weaponLevel() + 1, this.get_weaponQuality(), this.get_weaponColorless(), this.get_weaponLegendary(), this);
    }

    public function flush(): Void {
        if (this.spawnedItems.length >= this.maxItemSpawned) {
            this.spawnedItems[this.maxItemSpawned - 1].destroy();
        }
    }

    public function spawnItem(item: String): Void {
        var random2: Int = Std.random(999);
        this.rseed = new Rand(this.baseSeed + random2);
        var inventItem: tool.InventItem = tool.InventItem.fromItem(item, null);
        if (inventItem != null) {
            if (this.get_weaponLegendary()) {
                en.inter.TrainingWeaponSpawner.lootGen.finalizeLegendaryItem(inventItem, this.get_weaponLevel(), true, null, null);
            } else {
                en.inter.TrainingWeaponSpawner.lootGen.finalizeItem(inventItem, this.get_weaponLevel(), true, null, null);
            }
            var i: Int = 0;
            var weaponQuality: Int = this.get_weaponQuality();
            while (i < weaponQuality) {
                i++;
                inventItem.addAffix("QualityUp");
            }
            if (this.get_weaponColorless() && !this.get_weaponLegendary()) {
                inventItem.addAffix("Colorless");
            }
            var var46: Int = this.cy - this.spawnHeight;
            var spawnedItem: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, var46, inventItem, true, false);
            spawnedItem.init();
            spawnedItem.setPosCase(spawnedItem.cx, spawnedItem.cy, this.xr, this.yr);
            this.spawnedItems.push(spawnedItem);
            this.onSpawnItem();
        }
    }

    public function onSpawnItem(): Void {
        this.flush();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.fx.activateATSwitch(this, this.color);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), this.color);
        this.disable();
        this.delayer.addS(null, this.enable, 0.5);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingWeaponSpawner.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TrainingWeaponSpawner.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.spawnedItems = ([] : Array<en.inter.ItemDrop>);
        this.maxItemSpawned = 2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
