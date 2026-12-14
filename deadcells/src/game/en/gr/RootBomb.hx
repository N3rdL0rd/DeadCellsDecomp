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
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_root.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var32: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        var var29: Float = var4 + this.radius * this.dir;
        if (this.spr != null) {
            var32 = this.spr.y;
        } else {
            var32 = (this.cy + this.yr) * 24.0;
        }
        fx2.sparkBomb(var29, var32 - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            var var45: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
            if (get2 == null || var45 >= get2.frames || !false) {
                if (var45 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var45;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(364904448, var45);
                        cd2.fastCheck.set(364904448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
        var var16: String = "";
        var var107: Null<Float>;
        var item8: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var149: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration4: Null<Float>;
        var var155: Float;
        var parent2: en.Hero;
        var item4: tool.InventItem;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var178: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var dps3: Dynamic;
        var dotDmg: Float;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var203: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration5: Null<Float>;
        var fx2: Fx;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var230: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration6: Null<Float>;
        var atk: tool.atk.AttackData;
        var var273: Null<Float>;
        var var304: Float;
        var var416: String;
        var var62: Array<Float>;
        var var320: Float;
        var var65: Float;
        var var330: Float;
        var var342: Float;
        var var355: Float;
        var var373: Float;
        var var389: Float;
        var var397: Float;
        var var435: Bool;
        var var468: Float;
        var var470: Float;
        var var480: Float;
        var var493: Float;
        var var499: Float;
        var var501: Bool;
        var var565: Null<Float>;
        var var640: Null<Float>;
        var c: Int = 5290069;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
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
        var commonPropsExplosionRange: Float = cast(item3._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var107 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var107 = cast 1;
        }
        th.filterByGrenadeDistance(commonPropsExplosionRange * cast(var107, Float), null);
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
            item8 = this.item;
            if (item8._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item8.kind;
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
            var149 = item8._itemData;
            props2 = item8._itemData.props;
            duration4 = props2.duration;
            var155 = cast(props2.duration, Float) * e.getDiminishingFactor(17, 5, 15, null);
            e.setAffectS(15, var155, 0.0, null);
            parent2 = (cast this.parent : en.Hero);
            item4 = this.item;
            item5 = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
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
            var178 = item5._itemData;
            props3 = item5._itemData.props;
            dps3 = props3.dps;
            dotDmg = parent2.getDoTValue(item4, props3.dps, e, null);
            item6 = this.item;
            if (item6._itemData == null) {
                dataItem4 = Data.item;
                kind5 = item6.kind;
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
            var203 = item6._itemData;
            props4 = item6._itemData.props;
            duration5 = props4.duration;
            e.setAffectS(102, cast(props4.duration, Float), dotDmg, null);
            e.cancelVelocities();
            fx2 = this._level.fx;
            item7 = this.item;
            if (item7._itemData == null) {
                dataItem5 = Data.item;
                kind6 = item7.kind;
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
            var230 = item7._itemData;
            props5 = item7._itemData.props;
            duration6 = props5.duration;
            fx2.roots(e, cast(props5.duration, Float), c);
            atk = tool.atk.AttackUtils.createFromHeroGrenade(this, 1);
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
        var commonPropsExplosionRange2: Float = cast(item9._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var273 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var273 = cast 1;
        }
        var var277: Float = commonPropsExplosionRange2 * cast(var273, Float);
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
        if (propsPower == null) {
            var304 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var304 = cast(propsPower, Float);
                case TBool:
                    var304 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var59):
                    if (var59 != hl.types.ArrayBase) {
                        if (var59 != String) {
                            var304 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var416 = null;
                            } else {
                                var416 = Std.string(propsPower);
                            }
                            var16 = var416.substr(1, 999);
                            var304 = cast(Std.parseInt("0x" + var16), Int);
                        }
                    } else {
                        var62 = propsPower;
                        if (var62.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var320 = var62[0];
                                if (null == null) {
                                    var65 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var330 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var330;
                                    var65 = 0.9 + ((Std.int(var330) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var342 = var320 * var65;
                                if (Type.typeof(var62[0]) == Type.ValueType.TInt) {
                                    var355 = Std.int((var342 > 0.0 ? var342 + 0.5 : (var342 < 0.0 ? var342 - 0.5 : 0.0)));
                                } else {
                                    var355 = var342;
                                }
                                var304 = var355;
                            } else {
                                var304 = var62[0];
                            }
                        } else {
                            if (false) {
                                var304 = (var62[0] + var62[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var373 = var62[0];
                                    var304 = var373 + Math.random() * (var62[1] - var373);
                                } else {
                                    var389 = var62[0];
                                    var397 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var397;
                                    var304 = var389 + ((Std.int(var397) & 1073741823) : Int) % 10007 / 10007.0 * (var62[1] - var389);
                                }
                            }
                        }
                    }
                default:
                    var304 = 0.0;
            }
        }
        if (!(0.0 >= var304) && this._level != null) {
            var var72: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var435 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var435 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var72 != null) {
                        var435 = infosFlagsProps.gameplayFlags & 1 << cast(var72, Int) != 0;
                    } else {
                        if (null != null) {
                            var435 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var435 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var435) {
                for (var464 in this._level.listCurrentQuadElements) {
                    if (var464 == null) {
                        var468 = 99999.0;
                    } else {
                        if (var464 == null) {
                            var470 = 99999.0;
                        } else {
                            var480 = this.cx + this.xr - (var464.cx + var464.xr);
                            var493 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var464.cy + var464.yr - 0.020833333333333332 * var464.hei);
                            var470 = var480 * var480 + var493 * var493;
                        }
                        var468 = Math.sqrt(var470);
                    }
                    if (var468 < var277) {
                        var499 = var304 * super.getIntensityFromDist(var464, var277);
                        if (var499 <= 0.0) {
                            continue;
                        }
                        var501 = true;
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
        var var516: Float = this.cx + this.xr;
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
        var commonPropsExplosionRange3: Float = cast(item11._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var565 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var565 = cast 1;
        }
        fx3.rootNova(var516 * 24.0, var528, commonPropsExplosionRange3 * cast(var565, Float) * 24.0, c);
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
        var var590: Float = this.cx + this.xr;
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
        var commonPropsExplosionRange4: Float = cast(item12._itemData.commonProps.explosionRange, Float);
        if (this.item.hasAffix("BiggerExplosion")) {
            var640 = (cast Data.affix.byId.get("BiggerExplosion") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct;
        } else {
            var640 = cast 1;
        }
        FlashLight.create(var586, var590 * 24.0, var602, c, 24.0 * (commonPropsExplosionRange4 * cast(var640, Float)), 1.5, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
