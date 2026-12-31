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
        var enumParam: String;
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
                            enumParam = enumParam205;
                        case Active(enumParam206):
                            enumParam = enumParam206;
                        case Talisman(enumParam207):
                            enumParam = enumParam207;
                        case BagItem(enumParam208):
                            enumParam = enumParam208;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam209):
                            enumParam = enumParam209;
                        case PreciousLoot(enumParam210):
                            enumParam = enumParam210;
                        case Meta(enumParam211):
                            enumParam = enumParam211;
                        case Perk(enumParam212):
                            enumParam = enumParam212;
                        case Skin(enumParam213):
                            enumParam = enumParam213;
                        case Head(enumParam214):
                            enumParam = enumParam214;
                        case Aspect(enumParam215):
                            enumParam = enumParam215;
                        case BossRushStatueUnlock(enumParam216):
                            enumParam = enumParam216;
                    }
                    i._itemData = dataItem.byId.get(enumParam);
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
        var isDown: Bool;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent: tool.Controller = heroController.parent;
            if (!parent.padIsDown(parent.get_bindings().padA[inputBinding]) && !parent.padIsDown(parent.get_bindings().padB[inputBinding]) && !parent.padIsDown(parent.get_bindings().padC[inputBinding])) {
                var primary: Int = parent.get_bindings().primary[inputBinding];
                var isDown2: Bool;
                if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(primary);
                }
                if (!isDown2) {
                    var secondary: Int = parent.get_bindings().secondary[inputBinding];
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isDown = false;
                    } else {
                        isDown = hxd.Key.isDown(secondary);
                    }
                } else {
                    isDown = true;
                }
                if (!isDown) {
                    var third: Int = parent.get_bindings().third[inputBinding];
                    var isDown3: Bool;
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                        isDown3 = false;
                    } else {
                        isDown3 = hxd.Key.isDown(third);
                    }
                    isDown = isDown3;
                } else {
                    isDown = true;
                }
            } else {
                isDown = true;
            }
        } else {
            isDown = false;
        }
        var flag: Bool;
        if (isDown) {
            var hero: en.Hero = this.hero;
            if (hero._level != null && (hero._level == null ? null : hero._level.map) != null) {
                var groundMap: LevelMap = (hero._level == null ? null : hero._level.map);
                var groundX: Int = hero.cx;
                var groundY: Int = hero.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0)) {
                    if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero._level == null ? null : hero._level.map);
                        var slopeX: Int = hero.cx;
                        var slopeY: Int = hero.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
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
        var enumParam: String;
        switch (iKind) {
            case Weapon(enumParam37):
                enumParam = enumParam37;
            case Active(enumParam38):
                enumParam = enumParam38;
            case Talisman(enumParam39):
                enumParam = enumParam39;
            case BagItem(enumParam40):
                enumParam = enumParam40;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam41):
                enumParam = enumParam41;
            case PreciousLoot(enumParam42):
                enumParam = enumParam42;
            case Meta(enumParam43):
                enumParam = enumParam43;
            case Perk(enumParam44):
                enumParam = enumParam44;
            case Skin(enumParam45):
                enumParam = enumParam45;
            case Head(enumParam46):
                enumParam = enumParam46;
            case Aspect(enumParam47):
                enumParam = enumParam47;
            case BossRushStatueUnlock(enumParam48):
                enumParam = enumParam48;
        }
        if (enumParam != null) {
            var enumParam2: String = "FlaskRefill";
            if (enumParam == "FlaskRefill") {
                var iKind2: tool.InventItemKind;
                iKind2 = i.kind;
                switch (iKind2) {
                    case Weapon(enumParam49):
                        enumParam2 = enumParam49;
                    case Active(enumParam50):
                        enumParam2 = enumParam50;
                    case Talisman(enumParam51):
                        enumParam2 = enumParam51;
                    case BagItem(enumParam52):
                        enumParam2 = enumParam52;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam53):
                        enumParam2 = enumParam53;
                    case PreciousLoot(enumParam54):
                        enumParam2 = enumParam54;
                    case Meta(enumParam55):
                        enumParam2 = enumParam55;
                    case Perk(enumParam56):
                        enumParam2 = enumParam56;
                    case Skin(enumParam57):
                        enumParam2 = enumParam57;
                    case Head(enumParam58):
                        enumParam2 = enumParam58;
                    case Aspect(enumParam59):
                        enumParam2 = enumParam59;
                    case BossRushStatueUnlock(enumParam60):
                        enumParam2 = enumParam60;
                }
                this.addHealingFlaskUnit(enumParam2);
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
            var value: Float = cast(inf.props.count, Int) * Math.pow(cast(inf.props.frict, Float), this.hero._level.game.hero.getRelevantPerkTier(inf.id) - 1);
            var propsLimit2: Float = (value < propsLimit ? propsLimit : value);
            if (propsLimit2 > 0.0) {
                var n: Int;
                n = Std.int(propsLimit2 + 0.5);
                max = (n < propsLimit2 ? n + 1 : n);
            } else {
                if (propsLimit2 < 0.0) {
                    var n2: Int;
                    n2 = Std.int(propsLimit2 - 0.5);
                    max = (n2 < propsLimit2 ? n2 + 1 : n2);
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
        var result: Bool;
        if (this.isEnabled() && Std.is(inter, en.inter.Fountain)) {
            result = this.get_healings() < this.get_maxHealings();
        } else {
            return super.canUseInteractive(inter);
        }
        return result;
    }

    public override function isItemUseful(item: tool.InventItem): Bool {
        var flag: Bool;
        if (this.isEnabled()) {
            var itemKind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (itemKind) {
                case Weapon(enumParam25):
                    enumParam = enumParam25;
                case Active(enumParam26):
                    enumParam = enumParam26;
                case Talisman(enumParam27):
                    enumParam = enumParam27;
                case BagItem(enumParam28):
                    enumParam = enumParam28;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam29):
                    enumParam = enumParam29;
                case PreciousLoot(enumParam30):
                    enumParam = enumParam30;
                case Meta(enumParam31):
                    enumParam = enumParam31;
                case Perk(enumParam32):
                    enumParam = enumParam32;
                case Skin(enumParam33):
                    enumParam = enumParam33;
                case Head(enumParam34):
                    enumParam = enumParam34;
                case Aspect(enumParam35):
                    enumParam = enumParam35;
                case BossRushStatueUnlock(enumParam36):
                    enumParam = enumParam36;
            }
            flag = enumParam == "FlaskRefill";
        } else {
            flag = false;
        }
        if (flag && this.get_healings() >= this.get_maxHealings()) {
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
