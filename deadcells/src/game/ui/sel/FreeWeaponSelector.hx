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
        var quality2: Int = (legendary ? this.maxQuality + 1 : quality);
        this.quality = quality2;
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
        var isPressed: Bool;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent2: tool.Controller;
            parent2 = controller5.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[act]) && !parent2.padIsPressed(parent2.get_bindings().padB[act]) && !parent2.padIsPressed(parent2.get_bindings().padC[act])) {
                var primary: Int;
                primary = parent2.get_bindings().primary[act];
                var isPressed2: Bool = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || primary < 0) ? false : hxd.Key.isPressed(primary);
                var isPressed3: Bool;
                if (!isPressed2) {
                    var secondary: Int;
                    secondary = parent2.get_bindings().secondary[act];
                    isPressed3 = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || secondary < 0) ? false : hxd.Key.isPressed(secondary);
                } else {
                    isPressed3 = true;
                }
                if (!isPressed3) {
                    var third: Int;
                    third = parent2.get_bindings().third[act];
                    isPressed = ((parent2.mode & tool.Controller.ENABLE_KEY) == 0 || third < 0) ? false : hxd.Key.isPressed(third);
                } else {
                    isPressed = true;
                }
            } else {
                isPressed = true;
            }
        } else {
            isPressed = false;
        }
        if (isPressed) {
            this.increaseLevel(1);
        }
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var act2: Int = 22;
        var isPressed4: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent3: tool.Controller;
            parent3 = controller2.parent;
            if (!parent3.padIsPressed(parent3.get_bindings().padA[act2]) && !parent3.padIsPressed(parent3.get_bindings().padB[act2]) && !parent3.padIsPressed(parent3.get_bindings().padC[act2])) {
                var primary2: Int;
                primary2 = parent3.get_bindings().primary[act2];
                var isPressed5: Bool = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || primary2 < 0) ? false : hxd.Key.isPressed(primary2);
                var isPressed6: Bool;
                if (!isPressed5) {
                    var secondary2: Int;
                    secondary2 = parent3.get_bindings().secondary[act2];
                    isPressed6 = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || secondary2 < 0) ? false : hxd.Key.isPressed(secondary2);
                } else {
                    isPressed6 = true;
                }
                if (!isPressed6) {
                    var third2: Int;
                    third2 = parent3.get_bindings().third[act2];
                    isPressed4 = ((parent3.mode & tool.Controller.ENABLE_KEY) == 0 || third2 < 0) ? false : hxd.Key.isPressed(third2);
                } else {
                    isPressed4 = true;
                }
            } else {
                isPressed4 = true;
            }
        } else {
            isPressed4 = false;
        }
        if (isPressed4) {
            this.decreaseLevel(1);
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        var act3: Int = 20;
        var isPressed7: Bool;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent4: tool.Controller;
            parent4 = controller3.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[act3]) && !parent4.padIsPressed(parent4.get_bindings().padB[act3]) && !parent4.padIsPressed(parent4.get_bindings().padC[act3])) {
                var primary3: Int;
                primary3 = parent4.get_bindings().primary[act3];
                var isPressed8: Bool = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || primary3 < 0) ? false : hxd.Key.isPressed(primary3);
                var isPressed9: Bool;
                if (!isPressed8) {
                    var secondary3: Int;
                    secondary3 = parent4.get_bindings().secondary[act3];
                    isPressed9 = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || secondary3 < 0) ? false : hxd.Key.isPressed(secondary3);
                } else {
                    isPressed9 = true;
                }
                if (!isPressed9) {
                    var third3: Int;
                    third3 = parent4.get_bindings().third[act3];
                    isPressed7 = ((parent4.mode & tool.Controller.ENABLE_KEY) == 0 || third3 < 0) ? false : hxd.Key.isPressed(third3);
                } else {
                    isPressed7 = true;
                }
            } else {
                isPressed7 = true;
            }
        } else {
            isPressed7 = false;
        }
        if (isPressed7) {
            this.increaseQuality(1);
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var act4: Int = 21;
        var isPressed10: Bool;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent5: tool.Controller;
            parent5 = controller4.parent;
            if (!parent5.padIsPressed(parent5.get_bindings().padA[act4]) && !parent5.padIsPressed(parent5.get_bindings().padB[act4]) && !parent5.padIsPressed(parent5.get_bindings().padC[act4])) {
                var primary4: Int;
                primary4 = parent5.get_bindings().primary[act4];
                var isPressed11: Bool = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || primary4 < 0) ? false : hxd.Key.isPressed(primary4);
                var isPressed12: Bool;
                if (!isPressed11) {
                    var secondary4: Int;
                    secondary4 = parent5.get_bindings().secondary[act4];
                    isPressed12 = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || secondary4 < 0) ? false : hxd.Key.isPressed(secondary4);
                } else {
                    isPressed12 = true;
                }
                if (!isPressed12) {
                    var third4: Int;
                    third4 = parent5.get_bindings().third[act4];
                    isPressed10 = ((parent5.mode & tool.Controller.ENABLE_KEY) == 0 || third4 < 0) ? false : hxd.Key.isPressed(third4);
                } else {
                    isPressed10 = true;
                }
            } else {
                isPressed10 = true;
            }
        } else {
            isPressed10 = false;
        }
        if (isPressed10) {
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
        var colorless: Bool = this.colorless;
        this.colorless = !colorless;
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
        var enumParam: String;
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
                        enumParam = enumParam58;
                    case Active(enumParam59):
                        enumParam = enumParam59;
                    case Talisman(enumParam60):
                        enumParam = enumParam60;
                    case BagItem(enumParam61):
                        enumParam = enumParam61;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam62):
                        enumParam = enumParam62;
                    case PreciousLoot(enumParam63):
                        enumParam = enumParam63;
                    case Meta(enumParam64):
                        enumParam = enumParam64;
                    case Perk(enumParam65):
                        enumParam = enumParam65;
                    case Skin(enumParam66):
                        enumParam = enumParam66;
                    case Head(enumParam67):
                        enumParam = enumParam67;
                    case Aspect(enumParam68):
                        enumParam = enumParam68;
                    case BossRushStatueUnlock(enumParam69):
                        enumParam = enumParam69;
                }
                ii._itemData = dataItem.byId.get(enumParam);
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
            var quality: Int = this.quality;
            while (i < quality) {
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
