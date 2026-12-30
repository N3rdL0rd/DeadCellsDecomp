// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.HUD;
import libs.data.GetText;

class Heal extends tool.Cooldown.HeroMainSkill {
    public var blackboard: tool.mainSkills.blackboards.HealBlackBoard;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public function get_healings(): Int {
        return this.blackboard.healings;
    }

    public function set_healings(v: Int): Int {
        this.blackboard.healings = v;
        return v;
    }

    public function get_maxHealings(): Int {
        return this.blackboard.get_maxHealings();
    }

    public override function init(): Void {
        super.init();
        this.blackboard = (cast this.hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.HealBlackBoard) : tool.mainSkills.blackboards.HealBlackBoard);
        this.hero.heroSignals.fullHealSignal.add(this.onOwnerFullHeal, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.fullHealSignal.remove(this.onOwnerFullHeal);
    }

    public override function onStart(): Void {
        super.onStart();
        this.hero.heroSignals.healSignal.dispatch();
    }

    public override function onEnd(): Void {
        var inf: Rows.ItemRow2;
        var heroInventory: tool.Inventory;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var41: String;
        super.onEnd();
        this.hero.cd._setS(673185792, 6, true);
        if (this.hero.inventory.hasItem("P_CorruptedHealing")) {
            inf = Data.item.byId.get("P_CorruptedHealing");
            this.hero.setAffectS(55, cast(inf.props.duration, Float));
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        }
        if (this.hero.inventory.hasItem("P_Hot")) {
            inf = Data.item.byId.get("P_Hot");
            this.hero._level.game.hero.setAffectS(56, cast(inf.props.duration, Float));
        }
        var changed: Bool = false;
        for (i in this.hero.inventory.items.copy()) {
            if (i.hasTag("Depleted") && i.hasTag("RefillOnFlaskUse")) {
                this.hero.inventory.remove(i);
                heroInventory = this.hero.inventory;
                if (i._itemData == null) {
                    dataItem = Data.item;
                    iKind = i.kind;
                    switch (iKind) {
                        case Weapon(enumParam205):
                            var41 = enumParam205;
                        case Active(enumParam206):
                            var41 = enumParam206;
                        case Talisman(enumParam207):
                            var41 = enumParam207;
                        case BagItem(enumParam208):
                            var41 = enumParam208;
                        case __D_Passive:
                            var41 = null;
                        case Consumable(enumParam209):
                            var41 = enumParam209;
                        case PreciousLoot(enumParam210):
                            var41 = enumParam210;
                        case Meta(enumParam211):
                            var41 = enumParam211;
                        case Perk(enumParam212):
                            var41 = enumParam212;
                        case Skin(enumParam213):
                            var41 = enumParam213;
                        case Head(enumParam214):
                            var41 = enumParam214;
                        case Aspect(enumParam215):
                            var41 = enumParam215;
                        case BossRushStatueUnlock(enumParam216):
                            var41 = enumParam216;
                    }
                    i._itemData = dataItem.byId.get(var41);
                }
                heroInventory.add(i.clone(true, i._itemData.commonProps.item));
                changed = true;
            }
        }
        if (changed) {
            HUD.ME.initItems(this.hero);
            this.hero.computeTiers();
        }
        if (this.hero.inventory.hasItem("P_QuickHeal") && !this.cd.fastCheck.exists(1247805440)) {
            var shieldDuration: Null<Float> = (cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.duration;
            this.hero.setAffectS(28, cast(shieldDuration, Float));
            this.cd._setS(1247805440, (cast(shieldDuration, Float) + cast((cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.limit, Float)), false);
        }
        this.hero.cd._unsetK(765460480);
    }

    public override function isUsingInputs(): Bool {
        if (!this.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var inputBinding: Int = 7;
        var var95: Bool;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent2: tool.Controller = heroController.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[inputBinding]) && !parent2.padIsDown(parent2.get_bindings().padB[inputBinding]) && !parent2.padIsDown(parent2.get_bindings().padC[inputBinding])) {
                var var61: Int = parent2.get_bindings().primary[inputBinding];
                var var69: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var61 < 0) {
                    var69 = false;
                } else {
                    var69 = hxd.Key.isDown(var61);
                }
                if (!var69) {
                    var var73: Int = parent2.get_bindings().secondary[inputBinding];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var73 < 0) {
                        var95 = false;
                    } else {
                        var95 = hxd.Key.isDown(var73);
                    }
                } else {
                    var95 = true;
                }
                if (!var95) {
                    var var85: Int = parent2.get_bindings().third[inputBinding];
                    var var19: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var85 < 0) {
                        var19 = false;
                    } else {
                        var19 = hxd.Key.isDown(var85);
                    }
                    var95 = var19;
                } else {
                    var95 = true;
                }
            } else {
                var95 = true;
            }
        } else {
            var95 = false;
        }
        var var154: Bool;
        if (var95) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null && (hero2._level == null ? null : hero2._level.map) != null) {
                var groundMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var groundX: Int = hero2.cx;
                var groundY: Int = hero2.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0)) {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero2._level == null ? null : hero2._level.map);
                        var slopeX: Int = hero2.cx;
                        var slopeY: Int = hero2.cy;
                        var154 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var154 = false;
                    }
                } else {
                    var154 = true;
                }
            } else {
                var154 = false;
            }
        } else {
            var154 = false;
        }
        if (var154) {
            return !this.hero.controlsLocked();
        }
        return false;
    }

    public override function canUse(): Bool {
        return super.canUse() && this.get_healings() > 0;
    }

    public function onOwnerFullHeal(): Void {
        this.set_healings(this.get_maxHealings());
    }

    public override function onPickItem(from: Entity, i: tool.InventItem): Void {
        var iKind: tool.InventItemKind = i.kind;
        var var8: String;
        switch (iKind) {
            case Weapon(enumParam37):
                var8 = enumParam37;
            case Active(enumParam38):
                var8 = enumParam38;
            case Talisman(enumParam39):
                var8 = enumParam39;
            case BagItem(enumParam40):
                var8 = enumParam40;
            case __D_Passive:
                var8 = null;
            case Consumable(enumParam41):
                var8 = enumParam41;
            case PreciousLoot(enumParam42):
                var8 = enumParam42;
            case Meta(enumParam43):
                var8 = enumParam43;
            case Perk(enumParam44):
                var8 = enumParam44;
            case Skin(enumParam45):
                var8 = enumParam45;
            case Head(enumParam46):
                var8 = enumParam46;
            case Aspect(enumParam47):
                var8 = enumParam47;
            case BossRushStatueUnlock(enumParam48):
                var8 = enumParam48;
        }
        if (var8 != null) {
            var var9: String = "FlaskRefill";
            if (var8 == "FlaskRefill") {
                var iKind2: tool.InventItemKind;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam49):
                        var9 = enumParam49;
                    case Active(enumParam50):
                        var9 = enumParam50;
                    case Talisman(enumParam51):
                        var9 = enumParam51;
                    case BagItem(enumParam52):
                        var9 = enumParam52;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam53):
                        var9 = enumParam53;
                    case PreciousLoot(enumParam54):
                        var9 = enumParam54;
                    case Meta(enumParam55):
                        var9 = enumParam55;
                    case Perk(enumParam56):
                        var9 = enumParam56;
                    case Skin(enumParam57):
                        var9 = enumParam57;
                    case Head(enumParam58):
                        var9 = enumParam58;
                    case Aspect(enumParam59):
                        var9 = enumParam59;
                    case BossRushStatueUnlock(enumParam60):
                        var9 = enumParam60;
                }
                this.addHealingFlaskUnit(var9);
            }
        }
    }

    public override function onMobDeath(mob: en.Mob): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (mob != null && !mob.isTrashMob() && mob.elite && this.get_healings() < this.get_maxHealings() && this.hero.inventory.hasItem("P_CorruptedHealing")) {
            var max: Int;
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_CorruptedHealing");
            var gameData: tool.GameData = this.hero._level.game.data;
            gameData.corruptedHealingKillCount++;
            var propsLimit: Float = cast(inf.props.limit, Float);
            var var54: Float = cast(inf.props.count, Int) * Math.pow(cast(inf.props.frict, Float), this.hero._level.game.hero.getRelevantPerkTier(inf.id) - 1);
            var var55: Float = (var54 < propsLimit ? propsLimit : var54);
            if (var55 > 0.0) {
                var var58: Int;
                var58 = Std.int(var55 + 0.5);
                max = (var58 < var55 ? var58 + 1 : var58);
            } else {
                if (var55 < 0.0) {
                    var var63: Int;
                    var63 = Std.int(var55 - 0.5);
                    max = (var63 < var55 ? var63 + 1 : var63);
                } else {
                    max = 0;
                }
            }
            if (this.hero._level.game.data.corruptedHealingKillCount >= max) {
                this.hero._level.game.data.corruptedHealingKillCount = 0;
                this.addHealingFlaskUnit("P_CorruptedHealing");
                this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
            }
        }
    }

    public override function onUse(inter: en.Interactive): Void {
        super.onUse(inter);
        if (!this.isEnabled()) {
            return;
        }
        if (Std.is(inter, en.inter.Fountain)) {
            this.onFountainRefill();
        }
    }

    public function onFountainRefill(): Void {
        this.set_healings(this.get_maxHealings());
        HUD.ME.setHealings(this.get_healings(), this.get_maxHealings());
    }

    public override function onUnlockItem(kind: String): Void {
        var self = this;
        super.onUnlockItem(kind);
        if (!this.isEnabled()) {
            return;
        }
        switch (kind) {
            case "Flask1", "Flask2", "Flask3", "Flask4":
                self.set_healings(self.get_healings() + 1);
                HUD.ME.setHealings(this.get_healings(), this.get_maxHealings());
        }
    }

    public override function canUseInteractive(inter: en.Interactive): Bool {
        var var7: Bool;
        if (this.isEnabled() && Std.is(inter, en.inter.Fountain)) {
            var7 = this.get_healings() < this.get_maxHealings();
        } else {
            return super.canUseInteractive(inter);
        }
        return var7;
    }

    public override function isItemUseful(item: tool.InventItem): Bool {
        var var8: Bool;
        if (this.isEnabled()) {
            var itemKind: tool.InventItemKind = item.kind;
            var var6: String;
            switch (itemKind) {
                case Weapon(enumParam25):
                    var6 = enumParam25;
                case Active(enumParam26):
                    var6 = enumParam26;
                case Talisman(enumParam27):
                    var6 = enumParam27;
                case BagItem(enumParam28):
                    var6 = enumParam28;
                case __D_Passive:
                    var6 = null;
                case Consumable(enumParam29):
                    var6 = enumParam29;
                case PreciousLoot(enumParam30):
                    var6 = enumParam30;
                case Meta(enumParam31):
                    var6 = enumParam31;
                case Perk(enumParam32):
                    var6 = enumParam32;
                case Skin(enumParam33):
                    var6 = enumParam33;
                case Head(enumParam34):
                    var6 = enumParam34;
                case Aspect(enumParam35):
                    var6 = enumParam35;
                case BossRushStatueUnlock(enumParam36):
                    var6 = enumParam36;
            }
            var8 = var6 == "FlaskRefill";
        } else {
            var8 = false;
        }
        if (var8 && this.get_healings() >= this.get_maxHealings()) {
            return false;
        }
        return super.isItemUseful(item);
    }

    public override function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
        this.updateHealingTimers();
    }

    public function addHealingFlaskUnit(k: String): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (this.get_healings() < this.get_maxHealings()) {
            (cast this : tool.mainSkills.Heal).set_healings(this.get_healings() + 1);
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de santé +1", null), 16744461, Assets.getItem(k), null);
        }
        HUD.ME.setHealings(this.get_healings(), this.get_maxHealings());
        var audio = Audio.ME;
        audio.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
    }

    public function updateHealingTimers(): Void {
        this.duration = this.skillInfos.duration / this.getHealingSpeedMul();
    }

    public function getHealingSpeedMul(): Float {
        if (this.hero.inventory.hasItem("P_QuickHeal")) {
            return cast((cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.prct, Float);
        }
        return 1.0;
    }

    public function setFlaskGlow(): Void {
        this.hero.setGlowColor(13006047, null, null, null);
    }
}
