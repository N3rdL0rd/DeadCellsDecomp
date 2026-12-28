// This file has been completely decompiled.
package en.gr;

import tool.Cooldown.Weapon;
import en.Active;
class RootBomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.RootBomb);
    public static var __eclids: Array<Int> = [55016, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_root.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        fx2.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 11665199, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getCLID(): Int {
        return en.gr.RootBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RootBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var16: String;
        var var149: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var178: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var203: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var230: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var304: Float;
        var var416: String;
        var var65: Float;
        var var355: Float;
        var var435: Bool;
        var var468: Float;
        var var470: Float;
        var c: Int = 5290069;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam661):
                    var16 = enumParam661;
                case Active(enumParam662):
                    var16 = enumParam662;
                case Talisman(enumParam663):
                    var16 = enumParam663;
                case BagItem(enumParam664):
                    var16 = enumParam664;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam665):
                    var16 = enumParam665;
                case PreciousLoot(enumParam666):
                    var16 = enumParam666;
                case Meta(enumParam667):
                    var16 = enumParam667;
                case Perk(enumParam668):
                    var16 = enumParam668;
                case Skin(enumParam669):
                    var16 = enumParam669;
                case Head(enumParam670):
                    var16 = enumParam670;
                case Aspect(enumParam671):
                    var16 = enumParam671;
                case BossRushStatueUnlock(enumParam672):
                    var16 = enumParam672;
            }
            item3._itemData = dataItem.byId.get(var16);
        }
        th.filterByGrenadeDistance(cast(item3._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var33 in th.currents) {
            if (!var33.out) {
                var26.push(var33.e);
            }
        }
        var targets: Array<Entity> = var26;
        for (e in targets) {
            if (!Std.is(e, en.Mob)) {
                continue;
            }
            e.addAllAffixesFrom(this.item);
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item8.kind;
                switch (kind3) {
                    case Weapon(enumParam673):
                        var16 = enumParam673;
                    case Active(enumParam674):
                        var16 = enumParam674;
                    case Talisman(enumParam675):
                        var16 = enumParam675;
                    case BagItem(enumParam676):
                        var16 = enumParam676;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam677):
                        var16 = enumParam677;
                    case PreciousLoot(enumParam678):
                        var16 = enumParam678;
                    case Meta(enumParam679):
                        var16 = enumParam679;
                    case Perk(enumParam680):
                        var16 = enumParam680;
                    case Skin(enumParam681):
                        var16 = enumParam681;
                    case Head(enumParam682):
                        var16 = enumParam682;
                    case Aspect(enumParam683):
                        var16 = enumParam683;
                    case BossRushStatueUnlock(enumParam684):
                        var16 = enumParam684;
                }
                item8._itemData = dataItem2.byId.get(var16);
            }
            e.setAffectS(15, cast(item8._itemData.props.duration, Float) * e.getDiminishingFactor(17, 5, 15, null));
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var item4: tool.InventItem = this.item;
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam685):
                        var16 = enumParam685;
                    case Active(enumParam686):
                        var16 = enumParam686;
                    case Talisman(enumParam687):
                        var16 = enumParam687;
                    case BagItem(enumParam688):
                        var16 = enumParam688;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam689):
                        var16 = enumParam689;
                    case PreciousLoot(enumParam690):
                        var16 = enumParam690;
                    case Meta(enumParam691):
                        var16 = enumParam691;
                    case Perk(enumParam692):
                        var16 = enumParam692;
                    case Skin(enumParam693):
                        var16 = enumParam693;
                    case Head(enumParam694):
                        var16 = enumParam694;
                    case Aspect(enumParam695):
                        var16 = enumParam695;
                    case BossRushStatueUnlock(enumParam696):
                        var16 = enumParam696;
                }
                item5._itemData = dataItem3.byId.get(var16);
            }
            var dotDmg: Float = parent2.getDoTValue(item4, item5._itemData.props.dps, e, null);
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind5: tool.InventItemKind = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam697):
                        var16 = enumParam697;
                    case Active(enumParam698):
                        var16 = enumParam698;
                    case Talisman(enumParam699):
                        var16 = enumParam699;
                    case BagItem(enumParam700):
                        var16 = enumParam700;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam701):
                        var16 = enumParam701;
                    case PreciousLoot(enumParam702):
                        var16 = enumParam702;
                    case Meta(enumParam703):
                        var16 = enumParam703;
                    case Perk(enumParam704):
                        var16 = enumParam704;
                    case Skin(enumParam705):
                        var16 = enumParam705;
                    case Head(enumParam706):
                        var16 = enumParam706;
                    case Aspect(enumParam707):
                        var16 = enumParam707;
                    case BossRushStatueUnlock(enumParam708):
                        var16 = enumParam708;
                }
                item6._itemData = dataItem4.byId.get(var16);
            }
            e.setAffectS(102, cast(item6._itemData.props.duration, Float), dotDmg, null);
            e.cancelVelocities();
            var fx2: Fx = this._level.fx;
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item7.kind;
                switch (kind6) {
                    case Weapon(enumParam709):
                        var16 = enumParam709;
                    case Active(enumParam710):
                        var16 = enumParam710;
                    case Talisman(enumParam711):
                        var16 = enumParam711;
                    case BagItem(enumParam712):
                        var16 = enumParam712;
                    case __D_Passive:
                        var16 = null;
                    case Consumable(enumParam713):
                        var16 = enumParam713;
                    case PreciousLoot(enumParam714):
                        var16 = enumParam714;
                    case Meta(enumParam715):
                        var16 = enumParam715;
                    case Perk(enumParam716):
                        var16 = enumParam716;
                    case Skin(enumParam717):
                        var16 = enumParam717;
                    case Head(enumParam718):
                        var16 = enumParam718;
                    case Aspect(enumParam719):
                        var16 = enumParam719;
                    case BossRushStatueUnlock(enumParam720):
                        var16 = enumParam720;
                }
                item7._itemData = dataItem5.byId.get(var16);
            }
            fx2.roots(e, cast(item7._itemData.props.duration, Float), c);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroGrenade(this, 1);
            tool.atk.AttackUtils.hit(atk, e);
        }
        var item9: tool.InventItem = this.item;
        if (item9._itemData == null) {
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind7: tool.InventItemKind = item9.kind;
            switch (kind7) {
                case Weapon(enumParam721):
                    var16 = enumParam721;
                case Active(enumParam722):
                    var16 = enumParam722;
                case Talisman(enumParam723):
                    var16 = enumParam723;
                case BagItem(enumParam724):
                    var16 = enumParam724;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam725):
                    var16 = enumParam725;
                case PreciousLoot(enumParam726):
                    var16 = enumParam726;
                case Meta(enumParam727):
                    var16 = enumParam727;
                case Perk(enumParam728):
                    var16 = enumParam728;
                case Skin(enumParam729):
                    var16 = enumParam729;
                case Head(enumParam730):
                    var16 = enumParam730;
                case Aspect(enumParam731):
                    var16 = enumParam731;
                case BossRushStatueUnlock(enumParam732):
                    var16 = enumParam732;
            }
            item9._itemData = dataItem6.byId.get(var16);
        }
        var var277: Float = cast(item9._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float);
        var item10: tool.InventItem = this.item;
        if (item10._itemData == null) {
            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind8: tool.InventItemKind = item10.kind;
            switch (kind8) {
                case Weapon(enumParam733):
                    var16 = enumParam733;
                case Active(enumParam734):
                    var16 = enumParam734;
                case Talisman(enumParam735):
                    var16 = enumParam735;
                case BagItem(enumParam736):
                    var16 = enumParam736;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam737):
                    var16 = enumParam737;
                case PreciousLoot(enumParam738):
                    var16 = enumParam738;
                case Meta(enumParam739):
                    var16 = enumParam739;
                case Perk(enumParam740):
                    var16 = enumParam740;
                case Skin(enumParam741):
                    var16 = enumParam741;
                case Head(enumParam742):
                    var16 = enumParam742;
                case Aspect(enumParam743):
                    var16 = enumParam743;
                case BossRushStatueUnlock(enumParam744):
                    var16 = enumParam744;
            }
            item10._itemData = dataItem7.byId.get(var16);
        }
        var propsPower: Dynamic = item10._itemData.props.power;
        var valueRnd1: libs.Rand = null;
        var valueAvg1: Bool = false;
        if (propsPower == null) {
            var304 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var304 = cast(propsPower, Float);
                case TBool:
                    var304 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var var62: Array<Float> = propsPower;
                        if (var62.length == 1) {
                            if (valueAvg1 || Cdb.NO_RANDOM) {
                                var304 = var62[0];
                            } else {
                                var var320: Float = var62[0];
                                if (valueRnd1 == null) {
                                    var65 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var65 = 0.9 + valueRnd1.rand() * 0.20000000000000007;
                                }
                                var var342: Float = var320 * var65;
                                var355 = (Type.typeof(var62[0]) == Type.ValueType.TInt ? Std.int((var342 > 0.0 ? var342 + 0.5 : (var342 < 0.0 ? var342 - 0.5 : 0.0))) : var342);
                                var304 = var355;
                            }
                        } else {
                            if (valueAvg1) {
                                var304 = (var62[0] + var62[1]) * 0.5;
                            } else {
                                if (valueRnd1 == null) {
                                    var var373: Float = var62[0];
                                    var var379: Float = var62[1];
                                    var304 = var373 + Math.random() * (var379 - var373);
                                } else {
                                    var var389: Float = var62[0];
                                    var304 = var389 + valueRnd1.rand() * (var62[1] - var389);
                                }
                            }
                        }
                case TClass(String):
                    var16 = (propsPower == null ? null : Std.string(propsPower)).substr(1, 999);
                    var304 = cast(Std.parseInt("0x" + var16), Int);
                default:
                    var304 = 0.0;
            }
        }
        if (!(0.0 >= var304) && this._level != null) {
            var genBit1: Null<Int> = null;
            var lootBit1: Null<Int> = null;
            var var72: Null<Int> = 5;
            var metaBit1: Null<Int> = null;
            var visualBit1: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            var435 = (genBit1 != null ? infosFlagsProps.genFlags & 1 << cast(genBit1, Int) != 0 : (lootBit1 != null ? infosFlagsProps.lootFlags & 1 << cast(lootBit1, Int) != 0 : (var72 != null ? infosFlagsProps.gameplayFlags & 1 << cast(var72, Int) != 0 : (metaBit1 != null ? infosFlagsProps.metaFlags & 1 << cast(metaBit1, Int) != 0 : (visualBit1 != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit1, Int) != 0 : true)))));
            if (var435) {
                for (var464 in this._level.listCurrentQuadElements) {
                    if (var464 == null) {
                        var468 = 99999.0;
                    } else {
                        if (var464 == null) {
                            var470 = 99999.0;
                        } else {
                            var var480: Float = this.cx + this.xr - (var464.cx + var464.xr);
                            var var493: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (var464.cy + var464.yr - 0.020833333333333332 * var464.hei);
                            var470 = var480 * var480 + var493 * var493;
                        }
                        var468 = Math.sqrt(var470);
                    }
                    if (var468 < var277) {
                        var var499: Float = var304 * super.getIntensityFromDist(var464, var277);
                        if (var499 <= 0.0) {
                            continue;
                        }
                        var var501: Bool = true;
                        if (this.parent != null) {
                            var501 = Std.is(this.parent, en.Hero);
                        }
                        if (var501) {
                            tool.atk.AttackUtils.createFromHeroAndHit(this.parent, var499, null, var464);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(this.parent, var499, null, var464);
                        }
                    }
                }
            }
        }
        var fx3: Fx = this._level.fx;
        var var516: Float = (this.cx + this.xr) * 24.0;
        var var528: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item11: tool.InventItem = this.item;
        if (item11._itemData == null) {
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind9: tool.InventItemKind = item11.kind;
            switch (kind9) {
                case Weapon(enumParam745):
                    var16 = enumParam745;
                case Active(enumParam746):
                    var16 = enumParam746;
                case Talisman(enumParam747):
                    var16 = enumParam747;
                case BagItem(enumParam748):
                    var16 = enumParam748;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam749):
                    var16 = enumParam749;
                case PreciousLoot(enumParam750):
                    var16 = enumParam750;
                case Meta(enumParam751):
                    var16 = enumParam751;
                case Perk(enumParam752):
                    var16 = enumParam752;
                case Skin(enumParam753):
                    var16 = enumParam753;
                case Head(enumParam754):
                    var16 = enumParam754;
                case Aspect(enumParam755):
                    var16 = enumParam755;
                case BossRushStatueUnlock(enumParam756):
                    var16 = enumParam756;
            }
            item11._itemData = dataItem8.byId.get(var16);
        }
        fx3.rootNova(var516, var528, cast(item11._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float) * 24.0, c);
        var var573: Null<Float> = 0.2;
        var var82: Null<Float> = 0.1;
        if (var82 == null) {
            var82 = 0.1;
        }
        if (var573 == null) {
            var573 = 0.35;
        }
        this._level.fx.customMask(c, cast(var573, Float), 0.04, cast(var82, Float), cast(var82, Float) * 1.5, null);
        var var586: pr.Level = this._level;
        var var590: Float = (this.cx + this.xr) * 24.0;
        var var602: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var item12: tool.InventItem = this.item;
        if (item12._itemData == null) {
            var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind10: tool.InventItemKind = item12.kind;
            switch (kind10) {
                case Weapon(enumParam757):
                    var16 = enumParam757;
                case Active(enumParam758):
                    var16 = enumParam758;
                case Talisman(enumParam759):
                    var16 = enumParam759;
                case BagItem(enumParam760):
                    var16 = enumParam760;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam761):
                    var16 = enumParam761;
                case PreciousLoot(enumParam762):
                    var16 = enumParam762;
                case Meta(enumParam763):
                    var16 = enumParam763;
                case Perk(enumParam764):
                    var16 = enumParam764;
                case Skin(enumParam765):
                    var16 = enumParam765;
                case Head(enumParam766):
                    var16 = enumParam766;
                case Aspect(enumParam767):
                    var16 = enumParam767;
                case BossRushStatueUnlock(enumParam768):
                    var16 = enumParam768;
            }
            item12._itemData = dataItem9.byId.get(var16);
        }
        FlashLight.create(var586, var590, var602, c, 24.0 * (cast(item12._itemData.commonProps.explosionRange, Float) * cast((this.item.hasAffix("BiggerExplosion") ? (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct : cast 1), Float)), 1.5, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
