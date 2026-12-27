// This file has been completely decompiled.
package ui.sel;

import ui.ControlLabel;
import ui.sel.TieredItemSelector;

class FreeWeaponSelector extends TieredItemSelector {
    public var level: Int;
    public var maxLevel: Int;
    public var quality: Int;
    public var maxQuality: Int;
    public var colorless: Bool;
    public var weaponSpawner: en.inter.TrainingWeaponSpawner;

    public function new(validateCb: ((String) -> Void), tier: String, level_: Int = 1, quality: Int = 0, colorless: Bool = false, legendary: Bool = false, weaponSpawner: en.inter.TrainingWeaponSpawner) {
        this.colorless = false;
        this.maxQuality = 3;
        this.quality = 0;
        this.maxLevel = 15;
        this.level = 1;
        super([4, 5, 6, 0, 1, 3], validateCb, tier);
        this.level = level_;
        this.colorless = colorless;
        var var49: Int = (legendary ? this.maxQuality + 1 : quality);
        this.quality = var49;
        this.weaponSpawner = weaponSpawner;
        this.onUpdateWeaponProperties();
    }

    public override function setControlLabel(): Void {
        super.createControlLabel([
            cast { acts: [20], label: Lang.t.get("U34_CHANGE_WEAPON_QUALITY", null), cond: (null : (Void -> Bool)) },
            cast { acts: [21], label: Lang.t.get("U34_CHANGE_WEAPON_COLORLESS", null), cond: (null : (Void -> Bool)) },
            cast { acts: [22, 23], label: Lang.t.get("U34_CHANGE_WEAPON_LEVEL", null), cond: (null : (Void -> Bool)) },
            cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) },
            cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }
        ]);
    }

    public override function controlsUpdate(): Bool {
        if (!super.controlsUpdate()) {
            return false;
        }
        if (this.controller == null) {
            return false;
        }
        var controller5: tool.Controller.ControllerAccess = this.controller;
        var act: Int = 23;
        var var95: Bool;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent2: tool.Controller;
            parent2 = controller5.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[act]) && !parent2.padIsPressed(parent2.get_bindings().padB[act]) && !parent2.padIsPressed(parent2.get_bindings().padC[act])) {
                var var61: Int;
                var61 = parent2.get_bindings().primary[act];
                var var69: Bool = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || var61 < 0) ? false : hxd.Key.isPressed(var61);
                var var18: Bool;
                if (!var69) {
                    var var73: Int;
                    var73 = parent2.get_bindings().secondary[act];
                    var18 = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || var73 < 0) ? false : hxd.Key.isPressed(var73);
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var var85: Int;
                    var85 = parent2.get_bindings().third[act];
                    var95 = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || var85 < 0) ? false : hxd.Key.isPressed(var85);
                } else {
                    var95 = true;
                }
            } else {
                var95 = true;
            }
        } else {
            var95 = false;
        }
        if (var95) {
            this.increaseLevel(1);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var act2: Int = 22;
        var var177: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent3: tool.Controller;
            parent3 = controller2.parent;
            if (!parent3.padIsPressed(parent3.get_bindings().padA[act2]) && !parent3.padIsPressed(parent3.get_bindings().padB[act2]) && !parent3.padIsPressed(parent3.get_bindings().padC[act2])) {
                var var140: Int;
                var140 = parent3.get_bindings().primary[act2];
                var var150: Bool = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || var140 < 0) ? false : hxd.Key.isPressed(var140);
                var var163: Bool;
                if (!var150) {
                    var var154: Int;
                    var154 = parent3.get_bindings().secondary[act2];
                    var163 = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || var154 < 0) ? false : hxd.Key.isPressed(var154);
                } else {
                    var163 = true;
                }
                if (!var163) {
                    var var167: Int;
                    var167 = parent3.get_bindings().third[act2];
                    var177 = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || var167 < 0) ? false : hxd.Key.isPressed(var167);
                } else {
                    var177 = true;
                }
            } else {
                var177 = true;
            }
        } else {
            var177 = false;
        }
        if (var177) {
            this.decreaseLevel(1);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var act3: Int = 20;
        var var259: Bool;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent4: tool.Controller;
            parent4 = controller3.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[act3]) && !parent4.padIsPressed(parent4.get_bindings().padB[act3]) && !parent4.padIsPressed(parent4.get_bindings().padC[act3])) {
                var var222: Int;
                var222 = parent4.get_bindings().primary[act3];
                var var232: Bool = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || var222 < 0) ? false : hxd.Key.isPressed(var222);
                var var245: Bool;
                if (!var232) {
                    var var236: Int;
                    var236 = parent4.get_bindings().secondary[act3];
                    var245 = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || var236 < 0) ? false : hxd.Key.isPressed(var236);
                } else {
                    var245 = true;
                }
                if (!var245) {
                    var var249: Int;
                    var249 = parent4.get_bindings().third[act3];
                    var259 = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || var249 < 0) ? false : hxd.Key.isPressed(var249);
                } else {
                    var259 = true;
                }
            } else {
                var259 = true;
            }
        } else {
            var259 = false;
        }
        if (var259) {
            this.increaseQuality(1);
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var act4: Int = 21;
        var var341: Bool;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent5: tool.Controller;
            parent5 = controller4.parent;
            if (!parent5.padIsPressed(parent5.get_bindings().padA[act4]) && !parent5.padIsPressed(parent5.get_bindings().padB[act4]) && !parent5.padIsPressed(parent5.get_bindings().padC[act4])) {
                var var304: Int;
                var304 = parent5.get_bindings().primary[act4];
                var var314: Bool = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || var304 < 0) ? false : hxd.Key.isPressed(var304);
                var var327: Bool;
                if (!var314) {
                    var var318: Int;
                    var318 = parent5.get_bindings().secondary[act4];
                    var327 = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || var318 < 0) ? false : hxd.Key.isPressed(var318);
                } else {
                    var327 = true;
                }
                if (!var327) {
                    var var331: Int;
                    var331 = parent5.get_bindings().third[act4];
                    var341 = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || var331 < 0) ? false : hxd.Key.isPressed(var331);
                } else {
                    var341 = true;
                }
            } else {
                var341 = true;
            }
        } else {
            var341 = false;
        }
        if (var341) {
            this.toggleColorless();
        }
        return true;
    }

    public function increaseLevel(v: Int): Void {
        this.level += v;
        if (this.maxLevel < this.level) {
            this.level = 1;
        }
        this.onUpdateWeaponProperties();
    }

    public function decreaseLevel(v: Int): Void {
        this.level -= v;
        if (this.level < 1) {
            this.level = this.maxLevel;
        }
        this.onUpdateWeaponProperties();
    }

    public function increaseQuality(v: Int): Void {
        this.quality += v;
        if (this.maxQuality + 1 < this.quality) {
            this.quality = 0;
        }
        this.onUpdateWeaponProperties();
    }

    public function toggleColorless(): Void {
        var colorless2: Bool = this.colorless;
        this.colorless = !colorless2;
        this.onUpdateWeaponProperties();
    }

    public function onUpdateWeaponProperties(): Void {
        var audio: Audio = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        super.updateRightFlow();
    }

    public function isLegendary(): Bool {
        return this.quality > this.maxQuality;
    }

    public override function getInventItem(): tool.InventItem {
        var var14: String;
        var ii: tool.InventItem = tool.InventItem.fromItem(super.itemFromEntry(super.getEntryAt(this.curX, this.curY)), this.level);
        if (this.isLegendary()) {
            ii.addAffix("Legendary");
            if (ii._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iiKind: tool.InventItemKind;
                iiKind = ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam58):
                        var14 = enumParam58;
                    case Active(enumParam59):
                        var14 = enumParam59;
                    case Talisman(enumParam60):
                        var14 = enumParam60;
                    case BagItem(enumParam61):
                        var14 = enumParam61;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam62):
                        var14 = enumParam62;
                    case PreciousLoot(enumParam63):
                        var14 = enumParam63;
                    case Meta(enumParam64):
                        var14 = enumParam64;
                    case Perk(enumParam65):
                        var14 = enumParam65;
                    case Skin(enumParam66):
                        var14 = enumParam66;
                    case Head(enumParam67):
                        var14 = enumParam67;
                    case Aspect(enumParam68):
                        var14 = enumParam68;
                    case BossRushStatueUnlock(enumParam69):
                        var14 = enumParam69;
                }
                ii._itemData = dataItem.byId.get(var14);
            }
            var legendAffixes = ii._itemData.legendAffixes;
            var i2: Int = 0;
            while (i2 < legendAffixes.length) {
                var j: Int = i2;
                i2++;
                var affix = legendAffixes[j];
                ii.addAffix(affix.affix);
            }
            ii.addAffix("Colorless");
        } else {
            var i: Int = 0;
            var quality2: Int = this.quality;
            while (i < quality2) {
                i++;
                ii.addAffix("QualityUp");
            }
            if (this.colorless) {
                ii.addAffix("Colorless");
            }
        }
        return ii;
    }

    public override function onValidate(): Void {
        if (!super.getEntryAt(this.curX, this.curY).isLocked && this.weaponSpawner != null) {
            this.weaponSpawner.set_weaponLevel(this.level - 1);
            this.weaponSpawner.set_weaponQuality(this.isLegendary() ? 0 : this.quality);
            this.weaponSpawner.set_weaponColorless(this.colorless);
            this.weaponSpawner.set_weaponLegendary(this.isLegendary());
        }
        super.onValidate();
    }
}
