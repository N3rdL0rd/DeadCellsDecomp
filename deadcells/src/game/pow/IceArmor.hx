// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import libs.heaps.slib.AnimManager;
import libs.misc.Bresenham;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class IceArmor extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.IceArmor);

    public var aff: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var var7: Array<pow.IceArmor> = ([] : Array<pow.IceArmor>);
        for (var17 in o._level.getRunningPowers(pow.IceArmor, o, i, ([] : Array<Power>))) {
            if (var17 != this) {
                var7.push(cast(var17, pow.IceArmor));
            }
        }
        var runningPowers: Array<pow.IceArmor> = var7;
        if (runningPowers.length > 0) {
            for (p in runningPowers) {
                if (!p.destroyed) {
                    p.destroyed = true;
                    if (!p.owner.destroyed && p.owner._level != null) {
                        p.onEnd();
                    }
                }
            }
        } else {
            var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            var var25: String;
            if (this.item == null) {
                var20 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam196):
                            var25 = enumParam196;
                        case Active(enumParam197):
                            var25 = enumParam197;
                        case Talisman(enumParam198):
                            var25 = enumParam198;
                        case BagItem(enumParam199):
                            var25 = enumParam199;
                        case __D_Passive:
                            var25 = null;
                        case Consumable(enumParam200):
                            var25 = enumParam200;
                        case PreciousLoot(enumParam201):
                            var25 = enumParam201;
                        case Meta(enumParam202):
                            var25 = enumParam202;
                        case Perk(enumParam203):
                            var25 = enumParam203;
                        case Skin(enumParam204):
                            var25 = enumParam204;
                        case Head(enumParam205):
                            var25 = enumParam205;
                        case Aspect(enumParam206):
                            var25 = enumParam206;
                        case BossRushStatueUnlock(enumParam207):
                            var25 = enumParam207;
                    }
                    item3._itemData = dataItem.byId.get(var25);
                }
                var20 = item3._itemData;
            }
            var castTime: Null<Float> = var20.props.castTime;
            if (castTime != null && !(0.0 >= cast(castTime, Float))) {
                this.owner.spr.get_anim().play("headPopStart", null, null);
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                var var102: Float;
                var102 = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = var102;
                }
                this.owner.setAffectS(5, cast(castTime, Float));
                (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var125: Float;
                var125 = Math.ffloor(cast(castTime, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(-1969225728);
                if (get2 != null && var125 < get2.frames && false) {
                } else {
                    if (var125 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var125;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(-1969225728, var125);
                            cd2.fastCheck.set(-1969225728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var lAudio2: LevelAudio;
                lAudio2 = this.owner._level.lAudio;
                var loadCache2: hxd.res.Sound;
                loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/active/magic_cast1.wav", hxd.res.Sound) : hxd.res.Sound);
                var owner3: Entity;
                owner3 = this.owner;
                var owner2: Entity;
                owner2 = this.owner;
                lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, null, null, null);
            } else {
                this.setArmor();
            }
            var var162: Float;
            if (this.item.hasAffix("WhiteWalker")) {
                var162 = 99999.0;
            } else {
                var var55: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var55 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        var kind3: tool.InventItemKind;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam208):
                                var25 = enumParam208;
                            case Active(enumParam209):
                                var25 = enumParam209;
                            case Talisman(enumParam210):
                                var25 = enumParam210;
                            case BagItem(enumParam211):
                                var25 = enumParam211;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam212):
                                var25 = enumParam212;
                            case PreciousLoot(enumParam213):
                                var25 = enumParam213;
                            case Meta(enumParam214):
                                var25 = enumParam214;
                            case Perk(enumParam215):
                                var25 = enumParam215;
                            case Skin(enumParam216):
                                var25 = enumParam216;
                            case Head(enumParam217):
                                var25 = enumParam217;
                            case Aspect(enumParam218):
                                var25 = enumParam218;
                            case BossRushStatueUnlock(enumParam219):
                                var25 = enumParam219;
                        }
                        item4._itemData = dataItem2.byId.get(var25);
                    }
                    var55 = item4._itemData;
                }
                var162 = cast(castTime, Float) + super.getModifiedDuration(cast(var55.props.duration2, Float));
            }
            super.setDurationS(var162);
            (cast this.owner : en.Hero).resetCooldownForItem(i);
        }
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "setArmor") {
            this.setArmor();
        }
    }

    public function setArmor(): Void {
        this.owner.removeAllAffects(90);
        var owner6: Entity = this.owner;
        var owner2: Entity = this.owner;
        this.owner._level.fx.frostExplosionVertical((owner6.cx + owner6.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, 24.0, 14540287, true);
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/spell_ice_release.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner7: Entity = this.owner;
        var owner3: Entity = this.owner;
        lAudio2.playEventAt(loadCache2, (owner7.cx + owner7.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, null, null, null);
        var lAudio3: LevelAudio = this.owner._level.lAudio;
        var loadCache3: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/spell_ice_hit.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner8: Entity = this.owner;
        var owner4: Entity = this.owner;
        lAudio3.playEventAt(loadCache3, (owner8.cx + owner8.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0, null, null, null);
        var owner5: Entity = this.owner;
        var var87: Float;
        if (this.item.hasAffix("WhiteWalker")) {
            var87 = 99999.0;
        } else {
            var var30: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var30 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    var var34: String;
                    switch (kind2) {
                        case Weapon(enumParam117):
                            var34 = enumParam117;
                        case Active(enumParam118):
                            var34 = enumParam118;
                        case Talisman(enumParam119):
                            var34 = enumParam119;
                        case BagItem(enumParam120):
                            var34 = enumParam120;
                        case __D_Passive:
                            var34 = null;
                        case Consumable(enumParam121):
                            var34 = enumParam121;
                        case PreciousLoot(enumParam122):
                            var34 = enumParam122;
                        case Meta(enumParam123):
                            var34 = enumParam123;
                        case Perk(enumParam124):
                            var34 = enumParam124;
                        case Skin(enumParam125):
                            var34 = enumParam125;
                        case Head(enumParam126):
                            var34 = enumParam126;
                        case Aspect(enumParam127):
                            var34 = enumParam127;
                        case BossRushStatueUnlock(enumParam128):
                            var34 = enumParam128;
                    }
                    item3._itemData = dataItem.byId.get(var34);
                }
                var30 = item3._itemData;
            }
            var87 = super.getModifiedDuration(cast(var30.props.duration2, Float));
        }
        owner5.setAffectS(124, var87, this.item.permanentId, null);
        this.aff = this.owner.getAffect(124, (this.item.permanentId : Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.aff != null) {
            this.owner.removeAllAffects(90);
            var ice: en.gr.Ice = new en.gr.Ice((cast this.owner : en.Hero), this.item);
            ice.init();
            if (ice.canTrigger() && !ice.destroyed && !ice.cd.fastCheck.exists(973078528)) {
                var cd2: tool.Cooldown;
                cd2 = ice.cd;
                var var77: Float;
                var77 = Math.ffloor(99999.0 * ice.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(973078528);
                if (get2 != null && var77 < get2.frames && false) {
                } else {
                    if (var77 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var77;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(973078528, var77);
                            cd2.fastCheck.set(973078528, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                ice.onTrigger();
                if (ice.hasReceivedAffix("OilDeploy")) {
                    var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                    get3 = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (ice.sightCheckCase(inf, var2, false, null)) {
            ice._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
                }
                if (ice.hasReceivedAffix("PoisonDeploy")) {
                    var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                    get5 = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(ice.cx, ice.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (ice.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = ice._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (ice.brutalityTier + ice.survivalTier + ice.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * ice.dmgMul, null);
        }
        return;
    });
                }
                if (ice.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float)) {
                    var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    get4 = Data.mob.byId.get("S_HeroChicken");
                    var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                    get6 = Data.affix.byId.get("MiracleOfLife");
                    var propsPower: Dynamic;
                    propsPower = get6.props.power;
                    var var141: Float;
                    if (propsPower == null) {
                        var141 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var141 = cast(propsPower, Float);
                            case TBool:
                                var141 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(var40):
                                if (var40 != hl.types.ArrayBase) {
                                    if (var40 != String) {
                                        var141 = 0.0;
                                    } else {
                                        var var52: String;
                                        if (propsPower == null) {
                                            var52 = null;
                                        } else {
                                            var52 = Std.string(propsPower);
                                        }
                                        var141 = cast(Std.parseInt("0x" + var52.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var43: Array<Float>;
                                    var43 = propsPower;
                                    if (var43.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var157: Float;
                                            var157 = var43[0];
                                            var var163: Float;
                                            if (null == null) {
                                                var163 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var168: Float;
                                                var168 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var168;
                                                var163 = 0.9 + ((Std.int(var168) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var180: Float;
                                            var180 = var157 * var163;
                                            var var193: Float;
                                            if (Type.typeof(var43[0]) == Type.ValueType.TInt) {
                                                var193 = Std.int((var180 > 0.0 ? var180 + 0.5 : (var180 < 0.0 ? var180 - 0.5 : 0.0)));
                                            } else {
                                                var193 = var180;
                                            }
                                            var141 = var193;
                                        } else {
                                            var141 = var43[0];
                                        }
                                    } else {
                                        if (false) {
                                            var141 = (var43[0] + var43[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var211: Float;
                                                var211 = var43[0];
                                                var141 = var211 + Math.random() * (var43[1] - var211);
                                            } else {
                                                var var227: Float;
                                                var227 = var43[0];
                                                var var235: Float;
                                                var235 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var235;
                                                var141 = var227 + ((Std.int(var235) & 1073741823) : Int) % 10007 / 10007.0 * (var43[1] - var227);
                                            }
                                        }
                                    }
                                }
                            default:
                                var141 = 0.0;
                        }
                    }
                    var var266: Int;
                    var266 = Std.int((var141 > 0.0 ? var141 + 0.5 : (var141 < 0.0 ? var141 - 0.5 : 0.0)));
                    var hero2: en.Hero;
                    hero2 = pr.Game.ME.hero;
                    var var268: Int;
                    var268 = 0;
                    while (var268 < var266) {
                        var268++;
                        var create2: en.mob.S_HeroChicken;
                        create2 = (cast en.Mob.create(get4.id, ice._level, ice.cx, ice.cy, Std.int((ice.brutalityTier + ice.survivalTier + ice.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero2.addSideKick(create2);
                        create2.set_team(hero2._team);
                        create2.parent = hero2;
                        create2.dx = 0.2 * hero2.dir;
                        create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                    }
                }
                if (ice.explodeSound != null) {
                    ice._level.lAudio.playEventAt(ice.explodeSound, (ice.cx + ice.xr) * 24.0, (ice.cy + ice.yr) * 24.0 - ice.hei * 0.5, null, null, null);
                }
                ice.destroy();
            }
            (cast this.owner : en.Hero).removeAffects(this.aff);
            (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        }
    }

    public override function getCLID(): Int {
        return pow.IceArmor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var v: { var a: Int; var t: Float; var uniqId: Int; var val: Float; } = this.aff;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            var var20: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            var vA: Int = v.a;
            if (vA >= 0 && vA < 128) {
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out6.b);
                var pos5: Int;
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = vA;
            } else {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), vA);
                @:privateAccess out8.pos += 4;
            }
            var vT: Float = v.t;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            if ((@:privateAccess out9.pos) & 3 == 0) {
                (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), vT);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vT);
                ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out9.pos += 4;
            var vUniqId: Int = v.uniqId;
            if (vUniqId >= 0 && vUniqId < 128) {
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out10.b);
                var pos7: Int;
                pos7 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos7 + 1;
                b7[pos7] = vUniqId;
            } else {
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out11.b);
                var pos8: Int;
                pos8 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos8 + 1;
                b8[pos8] = 128;
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), vUniqId);
                @:privateAccess out12.pos += 4;
            }
            var vVal: Float = v.val;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            if ((@:privateAccess out13.pos) & 3 == 0) {
                (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), vVal);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vVal);
                ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out13.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("aff");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "a", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "uniqId", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[3] = cast { name: "val", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.IceArmor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = v;
        if (v == 0) {
            this.aff = null;
        } else {
            fbits--;
            var v1: Int = __ctx.input.get(__ctx.inPos++);
            if (v1 == 128) {
                v1 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var a: Int = v1;
            var t: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var uniqId: Int = __ctx.input.get(__ctx.inPos++);
            if (uniqId == 128) {
                uniqId = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var val: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.aff = { a: a, t: t, uniqId: uniqId, val: val };
        }
    }
}
