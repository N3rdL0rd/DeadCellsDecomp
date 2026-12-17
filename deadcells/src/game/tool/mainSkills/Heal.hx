// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import ui.HUD;
import libs.data.GetText;

class Heal extends tool.Cooldown.HeroMainSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.Heal);

    public var blackboard: tool.mainSkills.blackboards.HealBlackBoard;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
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
        var cdInst: tool.Cooldown.CdInst;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var heroInventory: tool.Inventory;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var41: String;
        var cdInst2: tool.Cooldown.CdInst;
        super.onEnd();
        var hero2: en.Hero = this.hero;
        var cd2: tool.Cooldown = hero2.cd;
        var var49: Float = Math.ffloor((cast 6) * hero2.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(673185792);
        if (get2 == null || var49 >= get2.frames) {
            if (var49 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(673185792, var49);
                    cd2.fastCheck.set(673185792, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.hero.inventory.hasItem("P_CorruptedHealing")) {
            inf = Data.item.byId.get("P_CorruptedHealing");
            this.hero.setAffectS(55, cast(inf.props.duration, Float));
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
            var shieldDuration: Null<Float> = (cast Data.item.byId.get("P_QuickHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.duration;
            this.hero.setAffectS(28, cast(shieldDuration, Float));
            var cd3: tool.Cooldown = this.cd;
            var var169: Float = Math.ffloor((cast(shieldDuration, Float) + cast((cast Data.item.byId.get("P_QuickHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.limit, Float)) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1247805440);
            if (get3 == null || !(var169 < get3.frames) || !false) {
                if (var169 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var169;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1247805440, var169);
                        cd3.fastCheck.set(1247805440, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.CdInst = heroCd.fastCheck.get(765460480);
        if (get4 != null) {
            heroCd.cdList.remove(get4);
            get4.frames = 0.0;
            heroCd.fastCheck.remove(get4.k);
        }
#if deadcells_windows
        pr.ChromaEffectPlayer.instance().play(chroma.effects.ChromaEffectList.healEffect);
#end
    }

    public override function isUsingInputs(): Bool {
        var var61: Int;
        var var69: Bool;
        var var73: Int;
        var var17: Bool;
        var var85: Int;
        var var19: Bool;
        var var95: Bool;
        var var21: LevelMap;
        var var103: LevelMap;
        var cx2: Int;
        var var108: Int;
        var yr2: Float;
        var var22: LevelMap;
        var groundYr: Float;
        var var154: Bool;
        var var136: LevelMap;
        var var138: Int;
        var var139: Int;
        if (!this.isEnabled()) {
            return false;
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent2: tool.Controller = heroController.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[7]) && !parent2.padIsDown(parent2.get_bindings().padB[7]) && !parent2.padIsDown(parent2.get_bindings().padC[7])) {
                var61 = parent2.get_bindings().primary[7];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var61 >= 0) {
                    var69 = hxd.Key.isDown(var61);
                } else {
                    var69 = false;
                }
                if (!var69) {
                    var73 = parent2.get_bindings().secondary[7];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var73 >= 0) {
                        var17 = hxd.Key.isDown(var73);
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var85 = parent2.get_bindings().third[7];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var85 >= 0) {
                        var19 = hxd.Key.isDown(var85);
                    } else {
                        var19 = false;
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
        if (var95) {
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var21 = null;
                } else {
                    var21 = hero2._level.map;
                }
                if (var21 != null) {
                    if (hero2._level == null) {
                        var103 = null;
                    } else {
                        var103 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var108 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var103.wid || var108 < 0 || var108 >= var103.hei || var103.collisions[cx2 + var108 * var103.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var22 = null;
                        } else {
                            var22 = hero2._level.map;
                        }
                        groundYr = var22.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= groundYr && hero2.dy == 0.0) {
                            var154 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var136 = null;
                                } else {
                                    var136 = hero2._level.map;
                                }
                                var138 = hero2.cx;
                                var139 = hero2.cy;
                                var154 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                            } else {
                                var154 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var136 = null;
                            } else {
                                var136 = hero2._level.map;
                            }
                            var138 = hero2.cx;
                            var139 = hero2.cy;
                            var154 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                        } else {
                            var154 = false;
                        }
                    }
                } else {
                    var154 = false;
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
        var var8: String;
        var iKind2: tool.InventItemKind;
        var iKind: tool.InventItemKind = i.kind;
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
        var var55: Float;
        var var58: Int;
        var max: Int;
        var var63: Int;
        if (!this.isEnabled()) {
            return;
        }
        if (mob != null && !mob.isTrashMob() && mob.elite && this.get_healings() < this.get_maxHealings() && this.hero.inventory.hasItem("P_CorruptedHealing")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_CorruptedHealing");
            var gameData: tool.GameData = this.hero._level.game.data;
            gameData.corruptedHealingKillCount++;
            var propsLimit: Float = cast(inf.props.limit, Float);
            var var54: Float = cast(inf.props.count, Int) * Math.pow(cast(inf.props.frict, Float), this.hero._level.game.hero.getRelevantPerkTier(inf.id) - 1);
            if (var54 < propsLimit) {
                var55 = propsLimit;
            } else {
                var55 = var54;
            }
            if (var55 > 0.0) {
                var58 = Std.int(var55 + 0.5);
                max = (var58 < var55 ? var58 + 1 : var58);
            } else {
                if (var55 < 0.0) {
                    var63 = Std.int(var55 - 0.5);
                    max = (var63 < var55 ? var63 + 1 : var63);
                } else {
                    max = 0;
                }
            }
            if (this.hero._level.game.data.corruptedHealingKillCount >= max) {
                this.hero._level.game.data.corruptedHealingKillCount = 0;
                this.addHealingFlaskUnit("P_CorruptedHealing");
                this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
        var var6: String;
        var var8: Bool;
        if (this.isEnabled()) {
            var itemKind: tool.InventItemKind = item.kind;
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
            this.set_healings(this.get_healings() + 1);
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de santé +1", null), 16744461, Assets.getItem(k), null);
        }
        HUD.ME.setHealings(this.get_healings(), this.get_maxHealings());
        var audio = Audio.ME;
        audio.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound) : hxd.res.Sound), null);
    }

    public function updateHealingTimers(): Void {
        this.duration = this.skillInfos.duration / this.getHealingSpeedMul();
    }

    public function getHealingSpeedMul(): Float {
        if (this.hero.inventory.hasItem("P_QuickHeal")) {
            return cast((cast Data.item.byId.get("P_QuickHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct, Float);
        }
        return 1.0;
    }

    public function setFlaskGlow(): Void {
        this.hero.setGlowColor(13006047, null, null, null);
    }

    public override function getCLID(): Int {
        return tool.mainSkills.Heal.__clid;
    }
}
