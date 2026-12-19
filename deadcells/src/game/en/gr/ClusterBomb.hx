// This file has been completely decompiled.
package en.gr;

class ClusterBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.ClusterBomb);
    public static var __eclids: Array<Int> = [26001, 27854, 27931, 38538];

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "clusterBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function getCLID(): Int {
        return en.gr.ClusterBomb.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ClusterBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var16: String;
        var var104: Null<Float>;
        var var133: Float;
        var var244: String;
        var var38: Array<Float>;
        var var148: Float;
        var var42: Float;
        var seed2: Float;
        var var158: Float;
        var var170: Float;
        var var183: Float;
        var var201: Float;
        var var217: Float;
        var seed3: Float;
        var var225: Float;
        var atk: tool.atk.AttackData;
        var var280: Int;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var284: Float;
        var e11Cx: Int;
        var e11Cx2: Float;
        var e11Xr: Float;
        var var334: Null<Float>;
        var var367: Float;
        var var496: String;
        var var379: Array<Float>;
        var var392: Float;
        var var401: Float;
        var var406: Float;
        var var419: Float;
        var var435: Float;
        var var453: Float;
        var var469: Float;
        var var477: Float;
        var var513: Bool;
        var var544: Float;
        var var546: Float;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var551: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var556: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var560: Float;
        var hei2: Float;
        var var562: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var566: Float;
        var hei3: Float;
        var var569: Float;
        var var575: Float;
        var var577: Bool;
        var parent3: Entity;
        var var67: en.Hero;
        var item17: tool.InventItem;
        var item7: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var var662: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsCastTime: Null<Float>;
        var item8: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var byId7: haxe.ds.StringMap<Dynamic>;
        var var685: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration4: Null<Float>;
        var var689: Float;
        var item9: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var byId8: haxe.ds.StringMap<Dynamic>;
        var var711: Float;
        var var712: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var count2: Null<Int>;
        var e1: en.gr.ClusterBombSub;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var723: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var734: Float;
        var var738: Float;
        var var739: Float;
        var item10: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var byId9: haxe.ds.StringMap<Dynamic>;
        var var762: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var count3: Null<Int>;
        var item11: tool.InventItem;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var80: tool.Team = this._team;
            e = var80.opponentsIterator.reset(var80);
        }
        while (e.hasNext()) {
            var e11: Entity = e.next();
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam820):
                        var16 = enumParam820;
                    case Active(enumParam821):
                        var16 = enumParam821;
                    case Talisman(enumParam822):
                        var16 = enumParam822;
                    case BagItem(enumParam823):
                        var16 = enumParam823;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam824):
                        var16 = enumParam824;
                    case PreciousLoot(enumParam825):
                        var16 = enumParam825;
                    case Meta(enumParam826):
                        var16 = enumParam826;
                    case Perk(enumParam827):
                        var16 = enumParam827;
                    case Skin(enumParam828):
                        var16 = enumParam828;
                    case Head(enumParam829):
                        var16 = enumParam829;
                    case Aspect(enumParam830):
                        var16 = enumParam830;
                    case BossRushStatueUnlock(enumParam831):
                        var16 = enumParam831;
                }
                var byId2: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                item4._itemData = dataItem2.byId.get(var16);
            }
            var var96: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item4._itemData);
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = item4._itemData.commonProps;
            var explosionRange3: Null<Float> = commonProps2.explosionRange;
            var explosionRange2: Float = cast(commonProps2.explosionRange, Float);
            var item5: tool.InventItem = this.item;
            if (this.item.hasAffix("BiggerExplosion")) {
                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                var byId3: haxe.ds.StringMap<Dynamic> = dataAffix.byId;
                var104 = (cast dataAffix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            } else {
                var104 = cast 1;
            }
            var ratio: Float = super.getIntensityFromDist(e11, explosionRange2 * cast(var104, Float));
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item12.kind;
                switch (kind4) {
                    case Weapon(enumParam832):
                        var16 = enumParam832;
                    case Active(enumParam833):
                        var16 = enumParam833;
                    case Talisman(enumParam834):
                        var16 = enumParam834;
                    case BagItem(enumParam835):
                        var16 = enumParam835;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam836):
                        var16 = enumParam836;
                    case PreciousLoot(enumParam837):
                        var16 = enumParam837;
                    case Meta(enumParam838):
                        var16 = enumParam838;
                    case Perk(enumParam839):
                        var16 = enumParam839;
                    case Skin(enumParam840):
                        var16 = enumParam840;
                    case Head(enumParam841):
                        var16 = enumParam841;
                    case Aspect(enumParam842):
                        var16 = enumParam842;
                    case BossRushStatueUnlock(enumParam843):
                        var16 = enumParam843;
                }
                var byId4: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                item12._itemData = dataItem3.byId.get(var16);
            }
            var var130: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item12._itemData);
            var propsPower: Dynamic = item12._itemData.props.power;
            if (propsPower == null) {
                var133 = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var133 = cast(propsPower, Float);
                    case TBool:
                        var133 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var35):
                        if (var35 != hl.types.ArrayBase) {
                            if (var35 != String) {
                                var133 = 0.0;
                            } else {
                                if (propsPower == null) {
                                    var244 = null;
                                } else {
                                    var244 = Std.string(propsPower);
                                }
                                var16 = var244.substr(1, 999);
                                var133 = cast(Std.parseInt("0x" + var16), Int);
                            }
                        } else {
                            var38 = propsPower;
                            if (var38.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var148 = var38[0];
                                    if (null == null) {
                                        var42 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        seed2 = null.seed;
                                        var158 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var158;
                                        var42 = 0.9 + ((Std.int(var158) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var170 = var148 * var42;
                                    if (Type.typeof(var38[0]) == Type.ValueType.TInt) {
                                        var183 = Std.int((var170 > 0.0 ? var170 + 0.5 : (var170 < 0.0 ? var170 - 0.5 : 0.0)));
                                    } else {
                                        var183 = var170;
                                    }
                                    var133 = var183;
                                } else {
                                    var133 = var38[0];
                                }
                            } else {
                                if (false) {
                                    var133 = (var38[0] + var38[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var201 = var38[0];
                                        var133 = var201 + Math.random() * (var38[1] - var201);
                                    } else {
                                        var217 = var38[0];
                                        seed3 = null.seed;
                                        var225 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var225;
                                        var133 = var217 + ((Std.int(var225) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var217);
                                    }
                                }
                            }
                        }
                    default:
                        var133 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroGrenade(this, var133 * ratio);
            tool.atk.AttackUtils.hit(atk, e11);
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam844):
                        var16 = enumParam844;
                    case Active(enumParam845):
                        var16 = enumParam845;
                    case Talisman(enumParam846):
                        var16 = enumParam846;
                    case BagItem(enumParam847):
                        var16 = enumParam847;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam848):
                        var16 = enumParam848;
                    case PreciousLoot(enumParam849):
                        var16 = enumParam849;
                    case Meta(enumParam850):
                        var16 = enumParam850;
                    case Perk(enumParam851):
                        var16 = enumParam851;
                    case Skin(enumParam852):
                        var16 = enumParam852;
                    case Head(enumParam853):
                        var16 = enumParam853;
                    case Aspect(enumParam854):
                        var16 = enumParam854;
                    case BossRushStatueUnlock(enumParam855):
                        var16 = enumParam855;
                }
                var byId5: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                item6._itemData = dataItem4.byId.get(var16);
            }
            var var274: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item6._itemData);
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = item6._itemData.props;
            var bonus2: Null<Float> = props2.bonus;
            atk.breachBonus = cast(props2.bonus, Float);
            if (atk.isSuccess()) {
                if (e11 == null) {
                    var280 = this.dir;
                } else {
                    cx2 = this.cx;
                    cx3 = this.cx;
                    xr2 = this.xr;
                    var284 = cx3 + this.xr;
                    e11Cx = e11.cx;
                    e11Cx2 = e11.cx;
                    e11Xr = e11.xr;
                    var280 = ((e11Cx2 + e11.xr) * 24.0 < var284 * 24.0 ? -1 : 1);
                }
                e11.bump(0.1 * var280 * ratio, ratio * -0.05, null);
            }
        }
        var item13: tool.InventItem = this.item;
        if (item13._itemData == null) {
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind6: tool.InventItemKind = item13.kind;
            switch (kind6) {
                case Weapon(enumParam856):
                    var16 = enumParam856;
                case Active(enumParam857):
                    var16 = enumParam857;
                case Talisman(enumParam858):
                    var16 = enumParam858;
                case BagItem(enumParam859):
                    var16 = enumParam859;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam860):
                    var16 = enumParam860;
                case PreciousLoot(enumParam861):
                    var16 = enumParam861;
                case Meta(enumParam862):
                    var16 = enumParam862;
                case Perk(enumParam863):
                    var16 = enumParam863;
                case Skin(enumParam864):
                    var16 = enumParam864;
                case Head(enumParam865):
                    var16 = enumParam865;
                case Aspect(enumParam866):
                    var16 = enumParam866;
                case BossRushStatueUnlock(enumParam867):
                    var16 = enumParam867;
            }
            item13._itemData = dataItem5.byId.get(var16);
        }
        var commonPropsExplosionRange: Float = cast(item13._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var334 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
        } else {
            var334 = cast 1;
        }
        var var338: Float = commonPropsExplosionRange * cast(var334, Float);
        var item14: tool.InventItem = this.item;
        if (item14._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item14.kind;
            switch (kind7) {
                case Weapon(enumParam868):
                    var16 = enumParam868;
                case Active(enumParam869):
                    var16 = enumParam869;
                case Talisman(enumParam870):
                    var16 = enumParam870;
                case BagItem(enumParam871):
                    var16 = enumParam871;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam872):
                    var16 = enumParam872;
                case PreciousLoot(enumParam873):
                    var16 = enumParam873;
                case Meta(enumParam874):
                    var16 = enumParam874;
                case Perk(enumParam875):
                    var16 = enumParam875;
                case Skin(enumParam876):
                    var16 = enumParam876;
                case Head(enumParam877):
                    var16 = enumParam877;
                case Aspect(enumParam878):
                    var16 = enumParam878;
                case BossRushStatueUnlock(enumParam879):
                    var16 = enumParam879;
            }
            item14._itemData = dataItem6.byId.get(var16);
        }
        var propsPower2: Dynamic = item14._itemData.props.power;
        if (propsPower2 == null) {
            var367 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(propsPower2);
            switch (typeof3) {
                case TInt, TFloat:
                    var367 = cast(propsPower2, Float);
                case TBool:
                    var367 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                case TClass(var375):
                    if (var375 != hl.types.ArrayBase) {
                        if (var375 != String) {
                            var367 = 0.0;
                        } else {
                            if (propsPower2 == null) {
                                var496 = null;
                            } else {
                                var496 = Std.string(propsPower2);
                            }
                            var16 = var496.substr(1, 999);
                            var367 = cast(Std.parseInt("0x" + var16), Int);
                        }
                    } else {
                        var379 = propsPower2;
                        if (var379.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var392 = var379[0];
                                if (null == null) {
                                    var401 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var406 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var406;
                                    var401 = 0.9 + ((Std.int(var406) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var419 = var392 * var401;
                                if (Type.typeof(var379[0]) == Type.ValueType.TInt) {
                                    var435 = Std.int((var419 > 0.0 ? var419 + 0.5 : (var419 < 0.0 ? var419 - 0.5 : 0.0)));
                                } else {
                                    var435 = var419;
                                }
                                var367 = var435;
                            } else {
                                var367 = var379[0];
                            }
                        } else {
                            if (false) {
                                var367 = (var379[0] + var379[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var453 = var379[0];
                                    var367 = var453 + Math.random() * (var379[1] - var453);
                                } else {
                                    var469 = var379[0];
                                    var477 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var477;
                                    var367 = var469 + ((Std.int(var477) & 1073741823) : Int) % 10007 / 10007.0 * (var379[1] - var469);
                                }
                            }
                        }
                    }
                default:
                    var367 = 0.0;
            }
        }
        if (!(0.0 >= var367) && this._level != null) {
            var var54: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var513 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var513 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var54 != null) {
                        var513 = infosFlagsProps.gameplayFlags & 1 << cast(var54, Int) != 0;
                    } else {
                        if (null != null) {
                            var513 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var513 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var513) {
                for (var7 in this._level.listCurrentQuadElements) {
                    if (var7 == null) {
                        var544 = 99999.0;
                    } else {
                        if (var7 == null) {
                            var546 = 99999.0;
                        } else {
                            cx4 = this.cx;
                            cx5 = this.cx;
                            xr3 = this.xr;
                            var551 = cx5 + this.xr;
                            cx6 = var7.cx;
                            cx7 = var7.cx;
                            xr4 = var7.xr;
                            var556 = var551 - (cx7 + var7.xr);
                            cy2 = this.cy;
                            cy3 = this.cy;
                            yr2 = this.yr;
                            var560 = cy3 + this.yr;
                            hei2 = this.hei;
                            var562 = var560 - 0.020833333333333332 * this.hei;
                            cy4 = var7.cy;
                            cy5 = var7.cy;
                            yr3 = var7.yr;
                            var566 = cy5 + var7.yr;
                            hei3 = var7.hei;
                            var569 = var562 - (var566 - 0.020833333333333332 * var7.hei);
                            var546 = var556 * var556 + var569 * var569;
                        }
                        var544 = Math.sqrt(var546);
                    }
                    if (var544 < var338) {
                        var575 = var367 * super.getIntensityFromDist(var7, var338);
                        if (var575 <= 0.0) {
                            continue;
                        }
                        var577 = true;
                        if (this.parent != null) {
                            var577 = Std.is(this.parent, en.Hero);
                        }
                        if (var577) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var575, null, var7);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var575, null, var7);
                        }
                    }
                }
            }
        }
        var item15: tool.InventItem = this.item;
        if (item15._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item15.kind;
            switch (kind8) {
                case Weapon(enumParam880):
                    var16 = enumParam880;
                case Active(enumParam881):
                    var16 = enumParam881;
                case Talisman(enumParam882):
                    var16 = enumParam882;
                case BagItem(enumParam883):
                    var16 = enumParam883;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam884):
                    var16 = enumParam884;
                case PreciousLoot(enumParam885):
                    var16 = enumParam885;
                case Meta(enumParam886):
                    var16 = enumParam886;
                case Perk(enumParam887):
                    var16 = enumParam887;
                case Skin(enumParam888):
                    var16 = enumParam888;
                case Head(enumParam889):
                    var16 = enumParam889;
                case Aspect(enumParam890):
                    var16 = enumParam890;
                case BossRushStatueUnlock(enumParam891):
                    var16 = enumParam891;
            }
            item15._itemData = dataItem7.byId.get(var16);
        }
        var throwPow: Null<Float> = item15._itemData.props.bump;
        var item16: tool.InventItem = this.item;
        if (item16._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item16.kind;
            switch (kind9) {
                case Weapon(enumParam892):
                    var16 = enumParam892;
                case Active(enumParam893):
                    var16 = enumParam893;
                case Talisman(enumParam894):
                    var16 = enumParam894;
                case BagItem(enumParam895):
                    var16 = enumParam895;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam896):
                    var16 = enumParam896;
                case PreciousLoot(enumParam897):
                    var16 = enumParam897;
                case Meta(enumParam898):
                    var16 = enumParam898;
                case Perk(enumParam899):
                    var16 = enumParam899;
                case Skin(enumParam900):
                    var16 = enumParam900;
                case Head(enumParam901):
                    var16 = enumParam901;
                case Aspect(enumParam902):
                    var16 = enumParam902;
                case BossRushStatueUnlock(enumParam903):
                    var16 = enumParam903;
            }
            item16._itemData = dataItem8.byId.get(var16);
        }
        var propsCount: Null<Int> = item16._itemData.props.count;
        for (i in 0...cast(propsCount, Int)) {
            parent3 = this.parent;
            var67 = Std.downcast(parent3, en.Hero);
            item17 = this.item;
            item7 = this.item;
            if (item7._itemData == null) {
                dataItem9 = Data.item;
                kind10 = item7.kind;
                switch (kind10) {
                    case Weapon(enumParam904):
                        var16 = enumParam904;
                    case Active(enumParam905):
                        var16 = enumParam905;
                    case Talisman(enumParam906):
                        var16 = enumParam906;
                    case BagItem(enumParam907):
                        var16 = enumParam907;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam908):
                        var16 = enumParam908;
                    case PreciousLoot(enumParam909):
                        var16 = enumParam909;
                    case Meta(enumParam910):
                        var16 = enumParam910;
                    case Perk(enumParam911):
                        var16 = enumParam911;
                    case Skin(enumParam912):
                        var16 = enumParam912;
                    case Head(enumParam913):
                        var16 = enumParam913;
                    case Aspect(enumParam914):
                        var16 = enumParam914;
                    case BossRushStatueUnlock(enumParam915):
                        var16 = enumParam915;
                }
                byId6 = dataItem9.byId;
                item7._itemData = dataItem9.byId.get(var16);
            }
            var662 = (cast item7._itemData);
            propsCastTime = item7._itemData.props.castTime;
            item8 = this.item;
            if (item8._itemData == null) {
                dataItem10 = Data.item;
                kind11 = item8.kind;
                switch (kind11) {
                    case Weapon(enumParam916):
                        var16 = enumParam916;
                    case Active(enumParam917):
                        var16 = enumParam917;
                    case Talisman(enumParam918):
                        var16 = enumParam918;
                    case BagItem(enumParam919):
                        var16 = enumParam919;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam920):
                        var16 = enumParam920;
                    case PreciousLoot(enumParam921):
                        var16 = enumParam921;
                    case Meta(enumParam922):
                        var16 = enumParam922;
                    case Perk(enumParam923):
                        var16 = enumParam923;
                    case Skin(enumParam924):
                        var16 = enumParam924;
                    case Head(enumParam925):
                        var16 = enumParam925;
                    case Aspect(enumParam926):
                        var16 = enumParam926;
                    case BossRushStatueUnlock(enumParam927):
                        var16 = enumParam927;
                }
                byId7 = dataItem10.byId;
                item8._itemData = dataItem10.byId.get(var16);
            }
            var685 = (cast item8._itemData);
            props3 = item8._itemData.props;
            duration4 = props3.duration;
            var689 = cast(props3.duration, Float) * i;
            item9 = this.item;
            if (item9._itemData == null) {
                dataItem11 = Data.item;
                kind12 = item9.kind;
                switch (kind12) {
                    case Weapon(enumParam928):
                        var16 = enumParam928;
                    case Active(enumParam929):
                        var16 = enumParam929;
                    case Talisman(enumParam930):
                        var16 = enumParam930;
                    case BagItem(enumParam931):
                        var16 = enumParam931;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam932):
                        var16 = enumParam932;
                    case PreciousLoot(enumParam933):
                        var16 = enumParam933;
                    case Meta(enumParam934):
                        var16 = enumParam934;
                    case Perk(enumParam935):
                        var16 = enumParam935;
                    case Skin(enumParam936):
                        var16 = enumParam936;
                    case Head(enumParam937):
                        var16 = enumParam937;
                    case Aspect(enumParam938):
                        var16 = enumParam938;
                    case BossRushStatueUnlock(enumParam939):
                        var16 = enumParam939;
                }
                byId8 = dataItem11.byId;
                item9._itemData = dataItem11.byId.get(var16);
            }
            var711 = cast(propsCastTime, Float);
            var712 = (cast item9._itemData);
            props4 = item9._itemData.props;
            count2 = props4.count;
            e1 = new en.gr.ClusterBombSub(var67, item17, var711 + var689 / ((cast(props4.count, Int) : Int) - 1));
            e1.init();
            cx8 = this.cx;
            cx9 = this.cx;
            xr5 = this.xr;
            var723 = cx9 + this.xr;
            cy6 = this.cy;
            cy7 = this.cy;
            yr4 = this.yr;
            e1.setPosPixel(var723 * 24.0, (cy7 + this.yr) * 24.0 - 1.0);
            var734 = cast(throwPow, Float);
            var738 = cast(throwPow, Float);
            var739 = i;
            item10 = this.item;
            if (item10._itemData == null) {
                dataItem12 = Data.item;
                kind13 = item10.kind;
                switch (kind13) {
                    case Weapon(enumParam940):
                        var16 = enumParam940;
                    case Active(enumParam941):
                        var16 = enumParam941;
                    case Talisman(enumParam942):
                        var16 = enumParam942;
                    case BagItem(enumParam943):
                        var16 = enumParam943;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam944):
                        var16 = enumParam944;
                    case PreciousLoot(enumParam945):
                        var16 = enumParam945;
                    case Meta(enumParam946):
                        var16 = enumParam946;
                    case Perk(enumParam947):
                        var16 = enumParam947;
                    case Skin(enumParam948):
                        var16 = enumParam948;
                    case Head(enumParam949):
                        var16 = enumParam949;
                    case Aspect(enumParam950):
                        var16 = enumParam950;
                    case BossRushStatueUnlock(enumParam951):
                        var16 = enumParam951;
                }
                byId9 = dataItem12.byId;
                item10._itemData = dataItem12.byId.get(var16);
            }
            var762 = (cast item10._itemData);
            props5 = item10._itemData.props;
            count3 = props5.count;
            e1.throwFree(-var734 * 0.5 + var738 * var739 / ((cast(props5.count, Int) : Int) - 1) + Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.29999999999999993));
            item11 = this.item;
            if (this.item.hasAffix("Echo")) {
                e1.onExplode = () -> {
        var kind3: String = "";
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var item2: tool.InventItem = this.item;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam60):
                    kind3 = enumParam60;
                case Active(enumParam61):
                    kind3 = enumParam61;
                case Talisman(enumParam62):
                    kind3 = enumParam62;
                case BagItem(enumParam63):
                    kind3 = enumParam63;
                case __D_Passive:
                    kind3 = null;
                case Consumable(enumParam64):
                    kind3 = enumParam64;
                case PreciousLoot(enumParam65):
                    kind3 = enumParam65;
                case Meta(enumParam66):
                    kind3 = enumParam66;
                case Perk(enumParam67):
                    kind3 = enumParam67;
                case Skin(enumParam68):
                    kind3 = enumParam68;
                case Head(enumParam69):
                    kind3 = enumParam69;
                case Aspect(enumParam70):
                    kind3 = enumParam70;
                case BossRushStatueUnlock(enumParam71):
                    kind3 = enumParam71;
            }
            item3._itemData = dataItem.byId.get(kind3);
        }
        var echoGr: en.gr.ClusterBombSub = new en.gr.ClusterBombSub(parent2, item2, cast(item3._itemData.props.duration, Float));
        echoGr.init();
        echoGr.setPosPixel((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0);
        echoGr.throwFree(0.0, -(0.4 + Math.random() * 0.29999999999999993));
        return;
    };
            }
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, 48.0, 1.5, 1.5, null);
    }
}
