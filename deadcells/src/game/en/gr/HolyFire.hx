// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.Weapon;
import en.Active;
class HolyFire extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.HolyFire);
    public static var __eclids: Array<Int> = [50492, 38538];

    public var item: tool.InventItem;
    public var tickRate: Float;

    public function new(parent: Entity, item: tool.InventItem, lvl: pr.Level, px: Float, py: Float) {
        var var17: String = "";
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, Std.int(px * 0.041666666666666664), Std.int(py * 0.041666666666666664));
        this.item = item;
        this.parent = parent;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam110):
                    var17 = enumParam110;
                case Active(enumParam111):
                    var17 = enumParam111;
                case Talisman(enumParam112):
                    var17 = enumParam112;
                case BagItem(enumParam113):
                    var17 = enumParam113;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam114):
                    var17 = enumParam114;
                case PreciousLoot(enumParam115):
                    var17 = enumParam115;
                case Meta(enumParam116):
                    var17 = enumParam116;
                case Perk(enumParam117):
                    var17 = enumParam117;
                case Skin(enumParam118):
                    var17 = enumParam118;
                case Head(enumParam119):
                    var17 = enumParam119;
                case Aspect(enumParam120):
                    var17 = enumParam120;
                case BossRushStatueUnlock(enumParam121):
                    var17 = enumParam121;
            }
            item._itemData = dataItem.byId.get(var17);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        this.hei = cast(itemInf.props.height, Float) * 24.0;
        this.radius = cast(itemInf.props.width, Float) * 24.0;
        super.setPosPixel(px, py);
        super.set_team(parent._team);
        var cd2: tool.Cooldown = this.cd;
        var var76: Float = Math.ffloor(cast(itemInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(52428800);
        if (get2 == null || !(var76 < get2.frames) || !false) {
            if (var76 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var76;
                } else {
                    cdInst = new tool.Cooldown.CdInst(52428800, var76);
                    cd2.fastCheck.set(52428800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/purpleDLC_HolyWater_Loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null).holdWhile(() -> this.destroyed == false, true, 0.0, null);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        var var9: String = "";
        super.init();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam42):
                    var9 = enumParam42;
                case Active(enumParam43):
                    var9 = enumParam43;
                case Talisman(enumParam44):
                    var9 = enumParam44;
                case BagItem(enumParam45):
                    var9 = enumParam45;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam46):
                    var9 = enumParam46;
                case PreciousLoot(enumParam47):
                    var9 = enumParam47;
                case Meta(enumParam48):
                    var9 = enumParam48;
                case Perk(enumParam49):
                    var9 = enumParam49;
                case Skin(enumParam50):
                    var9 = enumParam50;
                case Head(enumParam51):
                    var9 = enumParam51;
                case Aspect(enumParam52):
                    var9 = enumParam52;
                case BossRushStatueUnlock(enumParam53):
                    var9 = enumParam53;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        this.tickRate = cast(itemInf.props.tick, Float);
        super.createLight(1129841, 2.0, cast(itemInf.props.height, Float) * 1.5, 0.75);
    }

    public override function initGfx(): Void {
        var var9: String = "";
        var cdInst: tool.Cooldown.CdInst;
        super.initGfx();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam97):
                    var9 = enumParam97;
                case Active(enumParam98):
                    var9 = enumParam98;
                case Talisman(enumParam99):
                    var9 = enumParam99;
                case BagItem(enumParam100):
                    var9 = enumParam100;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam101):
                    var9 = enumParam101;
                case PreciousLoot(enumParam102):
                    var9 = enumParam102;
                case Meta(enumParam103):
                    var9 = enumParam103;
                case Perk(enumParam104):
                    var9 = enumParam104;
                case Skin(enumParam105):
                    var9 = enumParam105;
                case Head(enumParam106):
                    var9 = enumParam106;
                case Aspect(enumParam107):
                    var9 = enumParam107;
                case BossRushStatueUnlock(enumParam108):
                    var9 = enumParam108;
            }
            item3._itemData = dataItem.byId.get(var9);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        super.initSprite(Assets.fx, "fxHolyWaterFireStart", 0.5, 0.75, null, null, null, null);
        this.spr.get_anim().play("fxHolyWaterFireStart", null, null).play("fxHolyWaterFireLoop", 99999, true);
        this.spr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.5);
        var endDuration: Float = (this.spr.lib.groups.get("fxHolyWaterFireEnd") : LibGroup).anim.length / 30.0;
        var cd2: tool.Cooldown = this.cd;
        var var78: Float = Math.ffloor((cast(itemInf.props.duration, Float) - endDuration) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1872756736);
        if (get2 == null || !(var78 < get2.frames) || !false) {
            if (var78 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var78;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1872756736, var78);
                    cd2.fastCheck.set(-1872756736, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "endAnim") {
            this.spr.get_anim().play("fxHolyWaterFireEnd", null, null);
            this.tickRate = 99999.0;
        } else {
            if (k == "destroy") {
                super.destroy();
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var10: String = "";
        var eCd: tool.Cooldown;
        var var79: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var39: Bool;
        var var83: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var dotDmg: Float;
        super.fixedUpdate();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam110):
                    var10 = enumParam110;
                case Active(enumParam111):
                    var10 = enumParam111;
                case Talisman(enumParam112):
                    var10 = enumParam112;
                case BagItem(enumParam113):
                    var10 = enumParam113;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam114):
                    var10 = enumParam114;
                case PreciousLoot(enumParam115):
                    var10 = enumParam115;
                case Meta(enumParam116):
                    var10 = enumParam116;
                case Perk(enumParam117):
                    var10 = enumParam117;
                case Skin(enumParam118):
                    var10 = enumParam118;
                case Head(enumParam119):
                    var10 = enumParam119;
                case Aspect(enumParam120):
                    var10 = enumParam120;
                case BossRushStatueUnlock(enumParam121):
                    var10 = enumParam121;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        var area: tool.Area = new tool.Area(this.radius, this.hei);
        area.setRelativePos(this, 0.0, 0.0);
        if (area != null && ui.Console.ME.flags.exists("area")) {
            this._level.fx.debugArea(area, null);
        }
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterByArea(area);
        var var25: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var25.push(var32.e);
            }
        }
        var targets: Array<Entity> = var25;
        for (e in targets) {
            eCd = e.cd;
            var79 = cast(itemInf.props.duration2, Float) * e.cd.baseFps;
            fastCheck2 = eCd.fastCheck;
            if (eCd.fastCheck.exists(-1870659584)) {
                var39 = true;
            } else {
                var83 = Math.ffloor(var79 * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-1870659584);
                if (get2 == null || !(var83 < get2.frames) || !false) {
                    if (var83 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var83;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1870659584, var83);
                            eCd.fastCheck.set(-1870659584, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
                var39 = false;
            }
            if (!var39) {
                dotDmg = (cast this.parent : en.Hero).getDoTValue(this.item, itemInf.props.dps2, e, null);
                e.setAffectS(88, cast(itemInf.props.duration2, Float), dotDmg, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = this.tickRate * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1868562432)) {
            var9 = true;
        } else {
            var var21: Float = Math.ffloor(var18 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1868562432);
            if (get2 == null || !(var21 < get2.frames) || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1868562432, var21);
                        cd2.fastCheck.set(-1868562432, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.holyFire((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.hei);
        }
    }

    public override function getCLID(): Int {
        return en.gr.HolyFire.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.gr.HolyFire.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.HolyFire.__eclids;
    }
}
