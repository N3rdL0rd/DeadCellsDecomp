// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.Cooldown.Weapon;
class DeltaCell implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Active.DeltaCell);

    public var e: Entity;
    public var dx: Int;
    public var dy: Int;
    public var __uid: Int;

    public function new(dx: Int, dy: Int, e: Entity) {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
        this.e = e;
        this.dx = dx;
        this.dy = dy;
    }

    public function getCLID(): Int {
        return en.Active.DeltaCell.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.e);
        var dx2: Int = this.dx;
        if (dx2 >= 0 && dx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = dx2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), dx2);
            @:privateAccess out4.pos += 4;
        }
        var dy2: Int = this.dy;
        if (dy2 >= 0 && dy2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = dy2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), dy2);
            @:privateAccess out7.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("e");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("dx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Active.DeltaCell.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.e = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var var14: Int = __ctx.input.get(__ctx.inPos++);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dx = var14;
        var var25: Int = __ctx.input.get(__ctx.inPos++);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.dy = var25;
    }
}

class Active extends Entity {
    public static function create(from: en.Hero, g: en.Grenade, ii: tool.InventItem): en.Active {
        var var11: String = "";
        var e: en.Active;
        var cannon: en.active.Cannon;
        var ceilTurret: en.active.CeilTurret;
        var crusher: en.active.Crusher;
        var fireTurret: en.active.FireTurret;
        var groundSaw: en.active.GroundSaw;
        var heavyTurret: en.active.HeavyTurret;
        var horizontalTurret: en.active.HorizontalTurret;
        var rootTrap: en.active.RootTrap;
        var standardTurret: en.active.StandardTurret;
        var teslaCoil: en.active.TeslaCoil;
        g.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/barrel_break1.wav", hxd.res.Sound) : hxd.res.Sound);
        var iiKind: tool.InventItemKind = ii.kind;
        switch (iiKind) {
            case Weapon(enumParam65):
                var11 = enumParam65;
            case Active(enumParam66):
                var11 = enumParam66;
            case Talisman(enumParam67):
                var11 = enumParam67;
            case BagItem(enumParam68):
                var11 = enumParam68;
            case __D_Passive:
                var11 = null;
            case Consumable(enumParam69):
                var11 = enumParam69;
            case PreciousLoot(enumParam70):
                var11 = enumParam70;
            case Meta(enumParam71):
                var11 = enumParam71;
            case Perk(enumParam72):
                var11 = enumParam72;
            case Skin(enumParam73):
                var11 = enumParam73;
            case Head(enumParam74):
                var11 = enumParam74;
            case Aspect(enumParam75):
                var11 = enumParam75;
            case BossRushStatueUnlock(enumParam76):
                var11 = enumParam76;
        }
        if (var11 == null) {
            e = null;
        } else {
            switch (var11) {
                case "Cannon":
                    cannon = new en.active.Cannon(from, g.cx, g.cy, ii);
                    cannon.init();
                    e = cannon;
                case "CeilTurret":
                    ceilTurret = new en.active.CeilTurret(from, g.cx, g.cy, ii);
                    ceilTurret.init();
                    e = ceilTurret;
                case "Crusher":
                    crusher = new en.active.Crusher(from, g.cx, g.cy, ii);
                    crusher.init();
                    e = crusher;
                case "FireTurret":
                    fireTurret = new en.active.FireTurret(from, g.cx, g.cy, ii);
                    fireTurret.init();
                    e = fireTurret;
                case "GroundSaw":
                    groundSaw = new en.active.GroundSaw(from, g.cx, g.cy, ii);
                    groundSaw.init();
                    e = groundSaw;
                case "HeavyTurret":
                    heavyTurret = new en.active.HeavyTurret(from, g.cx, g.cy, ii);
                    heavyTurret.init();
                    e = heavyTurret;
                case "HorizontalTurret":
                    horizontalTurret = new en.active.HorizontalTurret(from, g.cx, g.cy, ii);
                    horizontalTurret.init();
                    e = horizontalTurret;
                case "RootTrap":
                    rootTrap = new en.active.RootTrap(from, g.cx, g.cy, ii);
                    rootTrap.init();
                    e = rootTrap;
                case "StandardTurret":
                    standardTurret = new en.active.StandardTurret(from, g.cx, g.cy, ii);
                    standardTurret.init();
                    e = standardTurret;
                case "TeslaCoil":
                    teslaCoil = new en.active.TeslaCoil(from, g.cx, g.cy, ii);
                    teslaCoil.init();
                    e = teslaCoil;
                default:
                    e = null;
            }
        }
        if (e == null) {
            throw "Unknown active entity: " + Std.string(ii);
        }
        e.initStats();
        e.deploy();
        return e;
    }
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Active);

    public var item: tool.InventItem;
    public var deployPoint: tool.CPoint;
    public var activeCells: haxe.ds.IntMap<en.Active.DeltaCell>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var19: String = "";
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var25: Bool;
        var var79: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var27: Bool;
        var var126: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var154: Float;
        super(h._level, cx, cy);
        this.parent = h;
        super.set_team(this.parent._team);
        this.item = i;
        var relevantTierFor: Int = h.getRelevantTierFor(this.item);
        super.setBrutalityTier(relevantTierFor);
        super.setSurvivalTier(relevantTierFor);
        super.setTacticTier(relevantTierFor);
        this.baseWeight = 0.0;
        this.isObstructingTrap = true;
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var14 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam164):
                        var19 = enumParam164;
                    case Active(enumParam165):
                        var19 = enumParam165;
                    case Talisman(enumParam166):
                        var19 = enumParam166;
                    case BagItem(enumParam167):
                        var19 = enumParam167;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam168):
                        var19 = enumParam168;
                    case PreciousLoot(enumParam169):
                        var19 = enumParam169;
                    case Meta(enumParam170):
                        var19 = enumParam170;
                    case Perk(enumParam171):
                        var19 = enumParam171;
                    case Skin(enumParam172):
                        var19 = enumParam172;
                    case Head(enumParam173):
                        var19 = enumParam173;
                    case Aspect(enumParam174):
                        var19 = enumParam174;
                    case BossRushStatueUnlock(enumParam175):
                        var19 = enumParam175;
                }
                item3._itemData = dataItem.byId.get(var19);
            }
            var14 = item3._itemData;
        }
        if (var14 != null) {
            if (this.item == null) {
                var22 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam176):
                            var19 = enumParam176;
                        case Active(enumParam177):
                            var19 = enumParam177;
                        case Talisman(enumParam178):
                            var19 = enumParam178;
                        case BagItem(enumParam179):
                            var19 = enumParam179;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam180):
                            var19 = enumParam180;
                        case PreciousLoot(enumParam181):
                            var19 = enumParam181;
                        case Meta(enumParam182):
                            var19 = enumParam182;
                        case Perk(enumParam183):
                            var19 = enumParam183;
                        case Skin(enumParam184):
                            var19 = enumParam184;
                        case Head(enumParam185):
                            var19 = enumParam185;
                        case Aspect(enumParam186):
                            var19 = enumParam186;
                        case BossRushStatueUnlock(enumParam187):
                            var19 = enumParam187;
                    }
                    item4._itemData = dataItem2.byId.get(var19);
                }
                var22 = item4._itemData;
            }
            var25 = cast(var22.commonProps.targetable, Bool);
        } else {
            var25 = false;
        }
        super.set_targetable(var25);
        if (this.item == null) {
            var79 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam188):
                        var19 = enumParam188;
                    case Active(enumParam189):
                        var19 = enumParam189;
                    case Talisman(enumParam190):
                        var19 = enumParam190;
                    case BagItem(enumParam191):
                        var19 = enumParam191;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam192):
                        var19 = enumParam192;
                    case PreciousLoot(enumParam193):
                        var19 = enumParam193;
                    case Meta(enumParam194):
                        var19 = enumParam194;
                    case Perk(enumParam195):
                        var19 = enumParam195;
                    case Skin(enumParam196):
                        var19 = enumParam196;
                    case Head(enumParam197):
                        var19 = enumParam197;
                    case Aspect(enumParam198):
                        var19 = enumParam198;
                    case BossRushStatueUnlock(enumParam199):
                        var19 = enumParam199;
                }
                item5._itemData = dataItem3.byId.get(var19);
            }
            var79 = item5._itemData;
        }
        if (var79 != null) {
            if (this.item == null) {
                var26 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem4 = Data.item;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam200):
                            var19 = enumParam200;
                        case Active(enumParam201):
                            var19 = enumParam201;
                        case Talisman(enumParam202):
                            var19 = enumParam202;
                        case BagItem(enumParam203):
                            var19 = enumParam203;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam204):
                            var19 = enumParam204;
                        case PreciousLoot(enumParam205):
                            var19 = enumParam205;
                        case Meta(enumParam206):
                            var19 = enumParam206;
                        case Perk(enumParam207):
                            var19 = enumParam207;
                        case Skin(enumParam208):
                            var19 = enumParam208;
                        case Head(enumParam209):
                            var19 = enumParam209;
                        case Aspect(enumParam210):
                            var19 = enumParam210;
                        case BossRushStatueUnlock(enumParam211):
                            var19 = enumParam211;
                    }
                    item6._itemData = dataItem4.byId.get(var19);
                }
                var26 = item6._itemData;
            }
            var27 = var26.props.life != null;
        } else {
            var27 = false;
        }
        if (var27) {
            if (this.item == null) {
                var126 = null;
            } else {
                item7 = this.item;
                if (item7._itemData == null) {
                    dataItem5 = Data.item;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam212):
                            var19 = enumParam212;
                        case Active(enumParam213):
                            var19 = enumParam213;
                        case Talisman(enumParam214):
                            var19 = enumParam214;
                        case BagItem(enumParam215):
                            var19 = enumParam215;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam216):
                            var19 = enumParam216;
                        case PreciousLoot(enumParam217):
                            var19 = enumParam217;
                        case Meta(enumParam218):
                            var19 = enumParam218;
                        case Perk(enumParam219):
                            var19 = enumParam219;
                        case Skin(enumParam220):
                            var19 = enumParam220;
                        case Head(enumParam221):
                            var19 = enumParam221;
                        case Aspect(enumParam222):
                            var19 = enumParam222;
                        case BossRushStatueUnlock(enumParam223):
                            var19 = enumParam223;
                    }
                    item7._itemData = dataItem5.byId.get(var19);
                }
                var126 = item7._itemData;
            }
            var154 = Const.scaleHeroLifeToTier(cast(var126.props.life, Int), null, h.brutalityTier, h.tacticTier, h.survivalTier);
        } else {
            var154 = 1.0;
        }
        super.initLife(var154, null);
        this.activeCells = new haxe.ds.IntMap<en.Active.DeltaCell>();
        if (this.item != null && this.item.hasTag("NeedPower")) {
            this.setAffectS(36, 99999.0);
        }
    }

    public static var __eclids: Array<Int> = [30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
        super.set_easeSpritePos(true);
        super.enableBar(16763904, false);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineActivesColor;
        if (Main.ME.options.outlineActives) {
            super.enableOutline();
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.triggerOnDestroyAffixes();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_depop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275, 8672070, 0.7);
    }

    public function triggerOnDestroyAffixes(): Void {
        if (this.item == null) {
            return;
        }
        var var63: LevelMap;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var cx12: Float;
        var e1Cx8: Int;
        var cy11: Float;
        var hei6: Float;
        var var456: Float;
        var is2: Bool;
        var cy12: Int;
        var wid18: Int;
        var var598: Int;
        var var88: Bool;
        var var701: Array<Int>;
        var var704: Int;
        var var751: LevelMap;
        var var761: SpotFlags;
        var var765: Int;
        var var779: Bool;
        var var812: Bool;
        var var880: LevelMap;
        var var952: Int;
        var var956: Int;
        if (this.item.hasAffix("GrenadeOnDestroy")) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("GrenadeOnDestroy");
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, inf.props.power);
            a.dmgType = DamageType.ExtraDamage;
            a.breachBonus = -1.0;
            a.addTag(12);
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            g.color = 13674063;
            var gSpr: HSprite = g.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (gSpr.allocated && gSpr.lib != null) {
                    gSpr.lib.removeChild(gSpr);
                }
                gSpr.lib = null;
                if (gSpr.allocated) {
                    gSpr.lib.addChild(gSpr);
                }
                if (gSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = gSpr.pivot;
                    pivot2.centerFactorX = gSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = gSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (gSpr.groupName != "alchemyGrenade") {
                gSpr.groupName = "alchemyGrenade";
            }
            var lib3: SpriteLib;
            var lib2: SpriteLib;
            var var144: LibGroup;
            if (!gSpr.destroyed && gSpr.lib != null && gSpr.groupName != null) {
                lib3 = gSpr.lib;
                var groupName2: String;
                groupName2 = gSpr.groupName;
                var var29: LibGroup;
                if (groupName2 == null) {
                    var29 = lib3.currentGroup;
                } else {
                    var29 = lib3.groups.get(groupName2);
                }
                gSpr.group = var29;
                lib2 = gSpr.lib;
                var groupName3: String;
                groupName3 = gSpr.groupName;
                if (groupName3 == null) {
                    var144 = lib2.currentGroup;
                } else {
                    var144 = lib2.groups.get(groupName3);
                }
                var var33: FrameData;
                if (var144 == null) {
                    var33 = null;
                } else {
                    var33 = var144.frames[0];
                }
                gSpr.frameData = var33;
                if (gSpr.frameData == null) {
                    throw 'Unknown frame: ${gSpr.groupName}(${0})';
                }
                if (gSpr.rawTile == null) {
                    gSpr.rawTile = gSpr.lib.pages[gSpr.frameData.page].clone();
                } else {
                    gSpr.rawTile.setTexture(gSpr.lib.pages[gSpr.frameData.page].innerTex);
                }
                if (gSpr.lastPage != gSpr.frameData.page && gSpr.onPageChange != null) {
                    gSpr.onPageChange();
                }
                gSpr.lastPage = gSpr.frameData.page;
                gSpr.setFrame(0);
            } else {
                gSpr.setEmptyTexture();
            }
            g.isMinorGrenade = true;
            var gCd: tool.Cooldown = g.cd;
            var var189: Float = Math.ffloor(cast(inf.props.duration, Float) * g.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
            var cdInst: tool.Cooldown.CdInst;
            if (get2 == null || !(var189 < get2.frames) || !false) {
                if (var189 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        gCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        gCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var189;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(369098752, var189);
                        gCd.fastCheck.set(369098752, cdInst);
                        gCd.cdList.push(cdInst);
                    }
                }
            }
            g.triggerOnTouchOpponent = true;
            g.throwFree(0.0, -0.5);
            g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var var126: Float;
        var var128: Float;
        var var130: en.Grenade;
        var cx2: Int;
        var cx3: Float;
        var var133: en.Grenade;
        var xr2: Float;
        var var134: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var138: Float;
        var lib3: en.Grenade;
        var cy2: Int;
        var cy3: Float;
        var var142: en.Grenade;
        var yr2: Float;
        var var144: Float;
        var var145: en.Grenade;
        var hei2: Float;
        var var147: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr: Float;
        var var151: Float;
        var e1Hei: Float;
        var var153: Float;
        var var26: Bool;
        var var32: Bool;
        var lib2: LevelMap;
        var e1Cx3: Int;
        var e1Cy: Int;
        var wid2: Int;
        var var183: en.Grenade;
        var e1Cx4: Int;
        var var186: Int;
        var e1Cy4: Int;
        var sightCheckCase2: Bool;
        var var188: en.Grenade;
        var e1Cx5: Int;
        var var191: Int;
        var e1Cy5: Int;
        var var196: Bool;
        var var197: Bool;
        var var198: en.Grenade;
        var cx4: Int;
        var cx5: Float;
        var var201: en.Grenade;
        var xr3: Float;
        var var208: Int;
        var var209: en.Grenade;
        var cy4: Int;
        var cy5: Float;
        var var212: en.Grenade;
        var yr3: Float;
        var var216: Float;
        var var217: en.Grenade;
        var hei5: Float;
        var var224: Int;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr2: Float;
        var var233: Int;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr2: Float;
        var var239: Float;
        var e1Hei2: Float;
        var var246: Int;
        var var247: Int;
        var gCd: Int;
        var var43: Int;
        var var44: Int;
        var var249: LevelMap;
        var wid3: Int;
        var var268: Bool;
        var wid5: Int;
        var var35: LevelMap;
        var var50: Bool;
        var var335: LevelMap;
        var var337: Int;
        var wid6: Int;
        var var340: Int;
        var var53: Bool;
        var fastSpots2: Array<Dynamic>;
        var var54: SpotFlags;
        var var345: Int;
        var var351: LevelMap;
        var wid7: Int;
        var var373: Bool;
        var wid8: Int;
        var cdInst: LevelMap;
        var var57: Bool;
        var var442: LevelMap;
        var cx12: Int;
        var wid9: Int;
        var e1Cx8: Int;
        var var58: Bool;
        var fastSpots3: Array<Dynamic>;
        var cy11: SpotFlags;
        var var456: Int;
        var var461: Bool;
        var var464: Int;
        var var465: Int;
        var var467: Int;
        var var469: Int;
        var var470: Bool;
        var var471: Int;
        var var472: Int;
        var var473: Int;
        var var474: Int;
        var var476: Int;
        var var480: Int;
        var var62: Int;
        var var63: Int;
        var var481: Bool;
        var var65: Int;
        var var484: LevelMap;
        var wid4: Int;
        var var503: Bool;
        var wid10: Int;
        var cy12: LevelMap;
        var hei6: Bool;
        var var571: LevelMap;
        var var573: Int;
        var wid11: Int;
        var wid18: Int;
        var is2: Bool;
        var fastSpots4: Array<Dynamic>;
        var var581: SpotFlags;
        var var585: Int;
        var var591: Int;
        var var597: Int;
        var var600: LevelMap;
        var wid12: Int;
        var var622: Bool;
        var wid13: Int;
        var var636: LevelMap;
        var var691: Bool;
        var var693: LevelMap;
        var var695: Int;
        var wid14: Int;
        var var698: Int;
        var var701: Bool;
        var fastSpots5: Array<Dynamic>;
        var var704: SpotFlags;
        var var708: Int;
        var var714: Int;
        var var718: Int;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var74: ((Int, Int) -> Bool);
        var var727: Int;
        var var728: Int;
        var var730: Int;
        var var732: Int;
        var var733: Bool;
        var var734: Int;
        var var735: Int;
        var var736: Int;
        var var737: Int;
        var var741: Int;
        var var745: Int;
        var var746: Int;
        var var747: Int;
        var var748: Bool;
        var var751: Int;
        var var755: Int;
        var var761: Int;
        var var765: Int;
        var var779: Float;
        var var87: String;
        var var83: Array<Float>;
        var var798: Float;
        var var807: Float;
        var var812: Float;
        var var825: Float;
        var var838: Float;
        var var856: Float;
        var var872: Float;
        var var880: Float;
        var var921: Bool;
        var var956: Float;
        var var958: Float;
        var var960: en.Grenade;
        var cx6: Int;
        var cx7: Float;
        var var963: en.Grenade;
        var xr4: Float;
        var var965: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var970: Float;
        var var971: en.Grenade;
        var cy6: Int;
        var cy7: Float;
        var var974: en.Grenade;
        var yr4: Float;
        var var976: Float;
        var var977: en.Grenade;
        var hei3: Float;
        var var979: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var983: Float;
        var hei4: Float;
        var var985: Float;
        var intensityFromDist: Float;
        var var993: Float;
        var var995: Bool;
        var var997: en.Grenade;
        var parent3: Entity;
        this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.radius, Float) * 24.0, cast(g.color, Int), 0.3);
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var120: tool.Team = parent2._team;
            e = var120.opponentsIterator.reset(var120);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
                if (e1 == null) {
                    var126 = 99999.0;
                } else {
                    if (e1 == null) {
                        var128 = 99999.0;
                    } else {
                        var130 = g;
                        cx2 = var130.cx;
                        cx3 = var130.cx;
                        var133 = g;
                        xr2 = var133.xr;
                        var134 = cx3 + var133.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var138 = var134 - (e1Cx2 + e1.xr);
                        lib3 = g;
                        cy2 = lib3.cy;
                        cy3 = lib3.cy;
                        var142 = g;
                        yr2 = var142.yr;
                        var144 = cy3 + var142.yr;
                        var145 = g;
                        hei2 = var145.hei;
                        var147 = var144 - 0.020833333333333332 * var145.hei;
                        e1Cy2 = e1.cy;
                        e1Cy3 = e1.cy;
                        e1Yr = e1.yr;
                        var151 = e1Cy3 + e1.yr;
                        e1Hei = e1.hei;
                        var153 = var151 - 0.020833333333333332 * e1.hei;
                        var128 = var138 * var138 + (var147 - var153) * (var147 - var153);
                    }
                    var126 = Math.sqrt(var128);
                }
                var var159: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = inf;
                var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; } = var159.props;
                var26 = var126 <= cast(var159.props.radius, Float);
            } else {
                var26 = false;
            }
            if (var26) {
                var var21: Entity = g;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var32 = false;
                } else {
                    if (g._level == null) {
                        lib2 = null;
                    } else {
                        lib2 = g._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < lib2.wid && e1Cy >= 0 && e1Cy < lib2.hei) {
                        wid2 = lib2.wid;
                        var32 = lib2.collisions[e1Cx3 + e1Cy * lib2.wid] & 1 != 0;
                    } else {
                        var32 = true;
                    }
                }
                if (var32) {
                    var183 = g;
                    e1Cx4 = e1.cx;
                    var186 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    sightCheckCase2 = var183.sightCheckCase(var186, e1.cy, false, null);
                    if (!sightCheckCase2) {
                        var188 = g;
                        e1Cx5 = e1.cx;
                        var191 = e1.cx + 1;
                        e1Cy5 = e1.cy;
                        var196 = var188.sightCheckCase(var191, e1.cy, false, null);
                    } else {
                        var196 = true;
                    }
                    var197 = var196;
                } else {
                    var198 = g;
                    cx4 = var198.cx;
                    cx5 = var198.cx;
                    var201 = g;
                    xr3 = var201.xr;
                    var208 = Std.int((cx5 + var201.xr) * 24.0 / 24.0);
                    var209 = g;
                    cy4 = var209.cy;
                    cy5 = var209.cy;
                    var212 = g;
                    yr3 = var212.yr;
                    var216 = (cy5 + var212.yr) * 24.0;
                    var217 = g;
                    hei5 = var217.hei;
                    var224 = Std.int((var216 - var217.hei * 0.5) / 24.0);
                    e1Cx6 = e1.cx;
                    e1Cx7 = e1.cx;
                    e1Xr2 = e1.xr;
                    var233 = Std.int((e1Cx7 + e1.xr) * 24.0 / 24.0);
                    e1Cy6 = e1.cy;
                    e1Cy7 = e1.cy;
                    e1Yr2 = e1.yr;
                    var239 = (e1Cy7 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var246 = Std.int((var239 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var247 = var208;
                        gCd = var224;
                        var43 = var233;
                        var44 = var246;
                        if (var21._level == null) {
                            var249 = null;
                        } else {
                            var249 = var21._level.map;
                        }
                        if (var208 >= 0 && var208 < var249.wid && var224 >= 0 && var224 < var249.hei) {
                            if (var208 >= 0 && var208 < var249.wid && var224 >= 0 && var224 < var249.hei) {
                                wid3 = var249.wid;
                                var268 = var249.collisions[var208 + var224 * var249.wid] & 1 != 0;
                            } else {
                                var268 = true;
                            }
                            if (var268) {
                                wid5 = var249.wid;
                                if (var249.collisions[var208 + var224 * var249.wid] & 4 == 0) {
                                    if (false) {
                                        if (var21._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = var21._level.map;
                                        }
                                        if (var208 >= 0 && var208 < var35.wid && var224 >= 0 && var224 < var35.hei) {
                                            if (var35.collisions[var208 + var224 * var35.wid] & 8 != 0) {
                                                if (var208 < 0 || var208 >= var35.wid || var224 + 1 < 0 || var224 + 1 >= var35.hei || var35.collisions[var208 + (var224 + 1) * var35.wid] & 1 != 0) {
                                                    var50 = var208 >= 0 && var208 < var35.wid && var224 - 1 >= 0 && var224 - 1 < var35.hei && var35.collisions[var208 + (var224 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var50 = true;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (var21._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = var21._level.map;
                                }
                                if (var208 >= 0 && var208 < var35.wid && var224 >= 0 && var224 < var35.hei) {
                                    if (var35.collisions[var208 + var224 * var35.wid] & 8 != 0) {
                                        if (var208 < 0 || var208 >= var35.wid || var224 + 1 < 0 || var224 + 1 >= var35.hei || var35.collisions[var208 + (var224 + 1) * var35.wid] & 1 != 0) {
                                            var50 = var208 >= 0 && var208 < var35.wid && var224 - 1 >= 0 && var224 - 1 < var35.hei && var35.collisions[var208 + (var224 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        if (!var50) {
                            if (var21._level == null) {
                                var335 = null;
                            } else {
                                var335 = var21._level.map;
                            }
                            var337 = cast(null, Int);
                            wid6 = var335.wid;
                            var340 = var208 + var224 * var335.wid;
                            if (var340 >= var335.fastSpots.length) {
                                var53 = false;
                            } else {
                                fastSpots2 = var335.fastSpots;
                                var54 = var335.fastSpots[var340];
                                if (var54 != null) {
                                    if (var337 > 31) {
                                        var345 = var54.high;
                                    } else {
                                        var345 = var54.low;
                                    }
                                    var53 = var345 & 1 << var337 != 0;
                                } else {
                                    var53 = false;
                                }
                            }
                        } else {
                            var53 = true;
                        }
                        if (var53) {
                            if (var21._level == null) {
                                var351 = null;
                            } else {
                                var351 = var21._level.map;
                            }
                            if (var233 >= 0 && var233 < var351.wid && var246 >= 0 && var246 < var351.hei) {
                                if (var233 >= 0 && var233 < var351.wid && var246 >= 0 && var246 < var351.hei) {
                                    wid7 = var351.wid;
                                    var373 = var351.collisions[var233 + var246 * var351.wid] & 1 != 0;
                                } else {
                                    var373 = true;
                                }
                                if (var373) {
                                    wid8 = var351.wid;
                                    if (var351.collisions[var233 + var246 * var351.wid] & 4 == 0) {
                                        if (false) {
                                            if (var21._level == null) {
                                                cdInst = null;
                                            } else {
                                                cdInst = var21._level.map;
                                            }
                                            if (var233 >= 0 && var233 < cdInst.wid && var246 >= 0 && var246 < cdInst.hei) {
                                                if (cdInst.collisions[var233 + var246 * cdInst.wid] & 8 != 0) {
                                                    if (var233 < 0 || var233 >= cdInst.wid || var246 + 1 < 0 || var246 + 1 >= cdInst.hei || cdInst.collisions[var233 + (var246 + 1) * cdInst.wid] & 1 != 0) {
                                                        var57 = var233 >= 0 && var233 < cdInst.wid && var246 - 1 >= 0 && var246 - 1 < cdInst.hei && cdInst.collisions[var233 + (var246 - 1) * cdInst.wid] & 512 != 0;
                                                    } else {
                                                        var57 = true;
                                                    }
                                                } else {
                                                    var57 = false;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = true;
                                    }
                                } else {
                                    var57 = true;
                                }
                            } else {
                                if (false) {
                                    if (var21._level == null) {
                                        cdInst = null;
                                    } else {
                                        cdInst = var21._level.map;
                                    }
                                    if (var233 >= 0 && var233 < cdInst.wid && var246 >= 0 && var246 < cdInst.hei) {
                                        if (cdInst.collisions[var233 + var246 * cdInst.wid] & 8 != 0) {
                                            if (var233 < 0 || var233 >= cdInst.wid || var246 + 1 < 0 || var246 + 1 >= cdInst.hei || cdInst.collisions[var233 + (var246 + 1) * cdInst.wid] & 1 != 0) {
                                                var57 = var233 >= 0 && var233 < cdInst.wid && var246 - 1 >= 0 && var246 - 1 < cdInst.hei && cdInst.collisions[var233 + (var246 - 1) * cdInst.wid] & 512 != 0;
                                            } else {
                                                var57 = true;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            }
                            if (!var57) {
                                if (var21._level == null) {
                                    var442 = null;
                                } else {
                                    var442 = var21._level.map;
                                }
                                cx12 = cast(null, Int);
                                wid9 = var442.wid;
                                e1Cx8 = var233 + var246 * var442.wid;
                                if (e1Cx8 >= var442.fastSpots.length) {
                                    var58 = false;
                                } else {
                                    fastSpots3 = var442.fastSpots;
                                    cy11 = var442.fastSpots[e1Cx8];
                                    if (cy11 != null) {
                                        if (cx12 > 31) {
                                            var456 = cy11.high;
                                        } else {
                                            var456 = cy11.low;
                                        }
                                        var58 = var456 & 1 << cx12 != 0;
                                    } else {
                                        var58 = false;
                                    }
                                }
                            } else {
                                var58 = true;
                            }
                            var461 = !var58;
                        } else {
                            var461 = true;
                        }
                        if (var461) {
                            var197 = false;
                        } else {
                            var464 = var246 - var224;
                            var465 = var233 - var208;
                            var467 = (var464 < 0 ? -var464 : var464);
                            var469 = (var465 < 0 ? -var465 : var465);
                            var470 = var467 > var469;
                            if (var467 > var469) {
                                var247 = var224;
                                gCd = var208;
                                var43 = var246;
                                var44 = var233;
                            }
                            if (var43 < var247) {
                                var471 = var247;
                                var247 = var43;
                                var43 = var471;
                                var472 = gCd;
                                gCd = var44;
                                var44 = var472;
                            }
                            var473 = var43 - var247;
                            var474 = var44 - gCd;
                            var476 = Math.floor((var44 - gCd < 0 ? -var474 : var474));
                            var480 = Math.floor(var473 / 2.0);
                            var62 = gCd;
                            var63 = (gCd < var44 ? 1 : -1);
                            var481 = true;
                            if (var470) {
                                var65 = var43 + 1;
                                for (var482 in var247...var65) {
                                    if (var21._level == null) {
                                        var484 = null;
                                    } else {
                                        var484 = var21._level.map;
                                    }
                                    if (var62 >= 0 && var62 < var484.wid && var482 >= 0 && var482 < var484.hei) {
                                        if (var62 >= 0 && var62 < var484.wid && var482 >= 0 && var482 < var484.hei) {
                                            wid4 = var484.wid;
                                            var503 = var484.collisions[var62 + var482 * var484.wid] & 1 != 0;
                                        } else {
                                            var503 = true;
                                        }
                                        if (var503) {
                                            wid10 = var484.wid;
                                            if (var484.collisions[var62 + var482 * var484.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var21._level == null) {
                                                        cy12 = null;
                                                    } else {
                                                        cy12 = var21._level.map;
                                                    }
                                                    if (var62 >= 0 && var62 < cy12.wid && var482 >= 0 && var482 < cy12.hei) {
                                                        if (cy12.collisions[var62 + var482 * cy12.wid] & 8 != 0) {
                                                            if (var62 < 0 || var62 >= cy12.wid || var482 + 1 < 0 || var482 + 1 >= cy12.hei || cy12.collisions[var62 + (var482 + 1) * cy12.wid] & 1 != 0) {
                                                                hei6 = var62 >= 0 && var62 < cy12.wid && var482 - 1 >= 0 && var482 - 1 < cy12.hei && cy12.collisions[var62 + (var482 - 1) * cy12.wid] & 512 != 0;
                                                            } else {
                                                                hei6 = true;
                                                            }
                                                        } else {
                                                            hei6 = false;
                                                        }
                                                    } else {
                                                        hei6 = false;
                                                    }
                                                } else {
                                                    hei6 = false;
                                                }
                                            } else {
                                                hei6 = true;
                                            }
                                        } else {
                                            hei6 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var21._level == null) {
                                                cy12 = null;
                                            } else {
                                                cy12 = var21._level.map;
                                            }
                                            if (var62 >= 0 && var62 < cy12.wid && var482 >= 0 && var482 < cy12.hei) {
                                                if (cy12.collisions[var62 + var482 * cy12.wid] & 8 != 0) {
                                                    if (var62 < 0 || var62 >= cy12.wid || var482 + 1 < 0 || var482 + 1 >= cy12.hei || cy12.collisions[var62 + (var482 + 1) * cy12.wid] & 1 != 0) {
                                                        hei6 = var62 >= 0 && var62 < cy12.wid && var482 - 1 >= 0 && var482 - 1 < cy12.hei && cy12.collisions[var62 + (var482 - 1) * cy12.wid] & 512 != 0;
                                                    } else {
                                                        hei6 = true;
                                                    }
                                                } else {
                                                    hei6 = false;
                                                }
                                            } else {
                                                hei6 = false;
                                            }
                                        } else {
                                            hei6 = false;
                                        }
                                    }
                                    if (!hei6) {
                                        if (var21._level == null) {
                                            var571 = null;
                                        } else {
                                            var571 = var21._level.map;
                                        }
                                        var573 = cast(null, Int);
                                        wid11 = var571.wid;
                                        wid18 = var62 + var482 * var571.wid;
                                        if (wid18 >= var571.fastSpots.length) {
                                            is2 = false;
                                        } else {
                                            fastSpots4 = var571.fastSpots;
                                            var581 = var571.fastSpots[wid18];
                                            if (var581 != null) {
                                                if (var573 > 31) {
                                                    var585 = var581.high;
                                                } else {
                                                    var585 = var581.low;
                                                }
                                                is2 = var585 & 1 << var573 != 0;
                                            } else {
                                                is2 = false;
                                            }
                                        }
                                    } else {
                                        is2 = true;
                                    }
                                    if (!is2) {
                                        var481 = false;
                                        break;
                                    }
                                    var591 = var480 - var476;
                                    var480 = var591;
                                    if (var591 < 0) {
                                        var62 += var63;
                                        var480 += var473;
                                    }
                                }
                            } else {
                                var597 = var43 + 1;
                                for (var598 in var247...var597) {
                                    if (var21._level == null) {
                                        var600 = null;
                                    } else {
                                        var600 = var21._level.map;
                                    }
                                    if (var598 >= 0 && var598 < var600.wid && var62 >= 0 && var62 < var600.hei) {
                                        if (var598 >= 0 && var598 < var600.wid && var62 >= 0 && var62 < var600.hei) {
                                            wid12 = var600.wid;
                                            var622 = var600.collisions[var598 + var62 * var600.wid] & 1 != 0;
                                        } else {
                                            var622 = true;
                                        }
                                        if (var622) {
                                            wid13 = var600.wid;
                                            if (var600.collisions[var598 + var62 * var600.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var21._level == null) {
                                                        var636 = null;
                                                    } else {
                                                        var636 = var21._level.map;
                                                    }
                                                    if (var598 >= 0 && var598 < var636.wid && var62 >= 0 && var62 < var636.hei) {
                                                        if (var636.collisions[var598 + var62 * var636.wid] & 8 != 0) {
                                                            if (var598 < 0 || var598 >= var636.wid || var62 + 1 < 0 || var62 + 1 >= var636.hei || var636.collisions[var598 + (var62 + 1) * var636.wid] & 1 != 0) {
                                                                var691 = var598 >= 0 && var598 < var636.wid && var62 - 1 >= 0 && var62 - 1 < var636.hei && var636.collisions[var598 + (var62 - 1) * var636.wid] & 512 != 0;
                                                            } else {
                                                                var691 = true;
                                                            }
                                                        } else {
                                                            var691 = false;
                                                        }
                                                    } else {
                                                        var691 = false;
                                                    }
                                                } else {
                                                    var691 = false;
                                                }
                                            } else {
                                                var691 = true;
                                            }
                                        } else {
                                            var691 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var21._level == null) {
                                                var636 = null;
                                            } else {
                                                var636 = var21._level.map;
                                            }
                                            if (var598 >= 0 && var598 < var636.wid && var62 >= 0 && var62 < var636.hei) {
                                                if (var636.collisions[var598 + var62 * var636.wid] & 8 != 0) {
                                                    if (var598 < 0 || var598 >= var636.wid || var62 + 1 < 0 || var62 + 1 >= var636.hei || var636.collisions[var598 + (var62 + 1) * var636.wid] & 1 != 0) {
                                                        var691 = var598 >= 0 && var598 < var636.wid && var62 - 1 >= 0 && var62 - 1 < var636.hei && var636.collisions[var598 + (var62 - 1) * var636.wid] & 512 != 0;
                                                    } else {
                                                        var691 = true;
                                                    }
                                                } else {
                                                    var691 = false;
                                                }
                                            } else {
                                                var691 = false;
                                            }
                                        } else {
                                            var691 = false;
                                        }
                                    }
                                    if (!var691) {
                                        if (var21._level == null) {
                                            var693 = null;
                                        } else {
                                            var693 = var21._level.map;
                                        }
                                        var695 = cast(null, Int);
                                        wid14 = var693.wid;
                                        var698 = var598 + var62 * var693.wid;
                                        if (var698 >= var693.fastSpots.length) {
                                            var701 = false;
                                        } else {
                                            fastSpots5 = var693.fastSpots;
                                            var704 = var693.fastSpots[var698];
                                            if (var704 != null) {
                                                if (var695 > 31) {
                                                    var708 = var704.high;
                                                } else {
                                                    var708 = var704.low;
                                                }
                                                var701 = var708 & 1 << var695 != 0;
                                            } else {
                                                var701 = false;
                                            }
                                        }
                                    } else {
                                        var701 = true;
                                    }
                                    if (!var701) {
                                        var481 = false;
                                        break;
                                    }
                                    var714 = var480 - var476;
                                    var480 = var714;
                                    if (var714 < 0) {
                                        var62 += var63;
                                        var480 += var473;
                                    }
                                }
                            }
                            var197 = var481;
                        }
                    } else {
                        var718 = var208;
                        var719 = var224;
                        var720 = var233;
                        var721 = var246;
                        if (false) {
                            var74 = g.isPositionEmptyWithoutOneWay;
                        } else {
                            var74 = g.isPositionEmpty;
                        }
                        if (var74(var208, var224) && var74(var233, var246)) {
                            var727 = var246 - var224;
                            var728 = var233 - var208;
                            var730 = (var727 < 0 ? -var727 : var727);
                            var732 = (var728 < 0 ? -var728 : var728);
                            var733 = var730 > var732;
                            if (var730 > var732) {
                                var718 = var224;
                                var719 = var208;
                                var720 = var246;
                                var721 = var233;
                            }
                            if (var720 < var718) {
                                var734 = var718;
                                var718 = var720;
                                var720 = var734;
                                var735 = var719;
                                var719 = var721;
                                var721 = var735;
                            }
                            var736 = var720 - var718;
                            var737 = var721 - var719;
                            var741 = Math.floor((var721 - var719 < 0 ? -var737 : var737));
                            var745 = Math.floor(var736 / 2.0);
                            var746 = var719;
                            var747 = (var719 < var721 ? 1 : -1);
                            var748 = true;
                            if (var733) {
                                var751 = var720 + 1;
                                for (var752 in var718...var751) {
                                    if (!var74(var746, var752)) {
                                        var748 = false;
                                        break;
                                    }
                                    var755 = var745 - var741;
                                    var745 = var755;
                                    if (var755 < 0) {
                                        var746 += var747;
                                        var745 += var736;
                                    }
                                }
                            } else {
                                var761 = var720 + 1;
                                for (var762 in var718...var761) {
                                    if (!var74(var762, var746)) {
                                        var748 = false;
                                        break;
                                    }
                                    var765 = var745 - var741;
                                    var745 = var765;
                                    if (var765 < 0) {
                                        var746 += var747;
                                        var745 += var736;
                                    }
                                }
                            }
                            var197 = var748;
                        } else {
                            var197 = false;
                        }
                    }
                }
            } else {
                var197 = false;
            }
            if (var197) {
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        var propsRadius: Float = cast(inf.props.radius, Float);
        var propsPower: Dynamic = inf.props.power;
        if (propsPower == null) {
            var779 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var779 = cast(propsPower, Float);
                case TBool:
                    var779 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var80):
                    if (var80 != hl.types.ArrayBase) {
                        if (var80 != String) {
                            var779 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var87 = null;
                            } else {
                                var87 = Std.string(propsPower);
                            }
                            var779 = cast(Std.parseInt("0x" + var87.substr(1, 999)), Int);
                        }
                    } else {
                        var83 = propsPower;
                        if (var83.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var798 = var83[0];
                                if (null == null) {
                                    var807 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var812 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var812;
                                    var807 = 0.9 + ((Std.int(var812) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var825 = var798 * var807;
                                if (Type.typeof(var83[0]) == Type.ValueType.TInt) {
                                    var838 = Std.int((var825 > 0.0 ? var825 + 0.5 : (var825 < 0.0 ? var825 - 0.5 : 0.0)));
                                } else {
                                    var838 = var825;
                                }
                                var779 = var838;
                            } else {
                                var779 = var83[0];
                            }
                        } else {
                            if (false) {
                                var779 = (var83[0] + var83[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var856 = var83[0];
                                    var779 = var856 + Math.random() * (var83[1] - var856);
                                } else {
                                    var872 = var83[0];
                                    var880 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var880;
                                    var779 = var872 + ((Std.int(var880) & 1073741823) : Int) % 10007 / 10007.0 * (var83[1] - var872);
                                }
                            }
                        }
                    }
                default:
                    var779 = 0.0;
            }
        }
        if (!(0.0 >= var779) && g._level != null) {
            var var88: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
            if (null != null) {
                var921 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var921 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var88 != null) {
                        var921 = infosFlagsProps.gameplayFlags & 1 << cast(var88, Int) != 0;
                    } else {
                        if (null != null) {
                            var921 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var921 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var921) {
                for (var952 in g._level.listCurrentQuadElements) {
                    if (var952 == null) {
                        var956 = 99999.0;
                    } else {
                        if (var952 == null) {
                            var958 = 99999.0;
                        } else {
                            var960 = g;
                            cx6 = var960.cx;
                            cx7 = var960.cx;
                            var963 = g;
                            xr4 = var963.xr;
                            var965 = cx7 + var963.xr;
                            cx8 = var952.cx;
                            cx9 = var952.cx;
                            xr5 = var952.xr;
                            var970 = var965 - (cx9 + var952.xr);
                            var971 = g;
                            cy6 = var971.cy;
                            cy7 = var971.cy;
                            var974 = g;
                            yr4 = var974.yr;
                            var976 = cy7 + var974.yr;
                            var977 = g;
                            hei3 = var977.hei;
                            var979 = var976 - 0.020833333333333332 * var977.hei;
                            cy8 = var952.cy;
                            cy9 = var952.cy;
                            yr5 = var952.yr;
                            var983 = cy9 + var952.yr;
                            hei4 = var952.hei;
                            var985 = var983 - 0.020833333333333332 * var952.hei;
                            var958 = var970 * var970 + (var979 - var985) * (var979 - var985);
                        }
                        var956 = Math.sqrt(var958);
                    }
                    if (var956 < propsRadius) {
                        intensityFromDist = g.getIntensityFromDist(var952, propsRadius);
                        var993 = var779 * intensityFromDist;
                        if (var779 * intensityFromDist <= 0.0) {
                            continue;
                        }
                        var995 = true;
                        if (g.parent != null) {
                            var997 = g;
                            parent3 = var997.parent;
                            var995 = Std.is(var997.parent, en.Hero);
                        }
                        if (var995) {
                            tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var993, null, var952);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit(g.parent, var993, null, var952);
                        }
                    }
                }
            }
        }
        return;
    };
        }
        if (this.item.hasAffix("ArrowsOnDestroy")) {
            var inf1: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("ArrowsOnDestroy");
            var h: Int = 20;
            var n: Null<Int> = inf1.props.count;
            var var219: Int = 0;
            while (true) {
                if (var219 >= cast(n, Int)) {
                    break;
                }
                var i: Int;
                i = var219;
                var219++;
                var curAng: Float;
                curAng = -(Math.PI / (cast(n, Int) - 1)) * i;
                var inf1Props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                inf1Props = inf1.props;
                var a1: tool.atk.AttackData;
                a1 = tool.atk.AttackUtils.createFromHeroItem(this.parent, this.item, inf1.props.power);
                a1.breachBonus = -1.0;
                a1.addTag(12);
                var random2: Float;
                random2 = Math.random();
                var var237: Null<Float>;
                var237 = 1.2 + random2 * 0.30000000000000004;
                if (var237 == null) {
                    var237 = 1.0;
                }
                var b: en.Bullet;
                b = new en.Bullet(this, a1, curAng, var237, "smallArrow");
                b.init();
                var bSpr: HSprite;
                bSpr = b.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (bSpr.allocated && bSpr.lib != null) {
                        bSpr.lib.removeChild(bSpr);
                    }
                    bSpr.lib = null;
                    if (bSpr.allocated) {
                        bSpr.lib.addChild(bSpr);
                    }
                    if (bSpr.pivot.isUndefined) {
                        var pivot3: SpritePivot;
                        pivot3 = bSpr.pivot;
                        var lib4: SpriteLib;
                        lib4 = bSpr.lib;
                        pivot3.centerFactorX = bSpr.lib.defaultCenterX;
                        var lib5: SpriteLib;
                        lib5 = bSpr.lib;
                        pivot3.centerFactorY = bSpr.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (bSpr.groupName != "magicArrow") {
                    bSpr.groupName = "magicArrow";
                }
                if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                    var lib6: SpriteLib;
                    lib6 = bSpr.lib;
                    var groupName4: String;
                    groupName4 = bSpr.groupName;
                    var var271: LibGroup;
                    if (groupName4 == null) {
                        var271 = lib6.currentGroup;
                    } else {
                        var groups2: haxe.ds.StringMap<Dynamic>;
                        groups2 = lib6.groups;
                        var271 = lib6.groups.get(groupName4);
                    }
                    bSpr.group = var271;
                    var lib7: SpriteLib;
                    lib7 = bSpr.lib;
                    var groupName5: String;
                    groupName5 = bSpr.groupName;
                    var var276: LibGroup;
                    if (groupName5 == null) {
                        var276 = lib7.currentGroup;
                    } else {
                        var groups3: haxe.ds.StringMap<Dynamic>;
                        groups3 = lib7.groups;
                        var276 = lib7.groups.get(groupName5);
                    }
                    var var279: FrameData;
                    if (var276 == null) {
                        var279 = null;
                    } else {
                        var279 = var276.frames[0];
                    }
                    bSpr.frameData = var279;
                    if (bSpr.frameData == null) {
                        var groupName6: String;
                        groupName6 = bSpr.groupName;
                        throw 'Unknown frame: ${bSpr.groupName}(${0})';
                    }
                    if (bSpr.rawTile == null) {
                        var lib8: SpriteLib;
                        lib8 = bSpr.lib;
                        var libPages: Array<h2d.Tile>;
                        libPages = cast bSpr.lib.pages;
                        var frameData2: FrameData;
                        frameData2 = bSpr.frameData;
                        bSpr.rawTile = libPages[bSpr.frameData.page].clone();
                    } else {
                        var lib9: SpriteLib;
                        lib9 = bSpr.lib;
                        var libPages2: Array<h2d.Tile>;
                        libPages2 = cast bSpr.lib.pages;
                        var frameData3: FrameData;
                        frameData3 = bSpr.frameData;
                        bSpr.rawTile.setTexture(libPages2[bSpr.frameData.page].innerTex);
                    }
                    if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                        bSpr.onPageChange();
                    }
                    var frameData4: FrameData;
                    frameData4 = bSpr.frameData;
                    bSpr.lastPage = bSpr.frameData.page;
                    bSpr.setFrame(0);
                } else {
                    bSpr.setEmptyTexture();
                }
                var random3: Float;
                random3 = Math.random();
                var random4: Int;
                random4 = Std.random(2);
                var var334: Float;
                var334 = random3 * 8.0 * (random4 * 2 - 1);
                var random5: Float;
                random5 = Math.random();
                b.offsetOrigin(var334, h * (random5 * 0.5) * (i % 2 == 0 ? -1 : 1));
                var var59: en.BulletTail;
                var59 = en.BulletTail.Line(33023, 0.7, null);
                b.tail = var59;
                var random6: Float;
                random6 = Math.random();
                var var350: Float;
                var350 = random6 * 0.02;
                b.bulletDelayF = (var350 <= 0.0 ? 0.0 : 60.0 * var350);
            }
        }
        if (this.item.hasAffix("FireOnDestroy")) {
            var inf2: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("FireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf2.props.radius, Float)), (inf, x) -> {
        if (this.sightCheckCase(inf, x, false, null)) {
            var dmg: Float = Const.scaleHeroValueToTier(inf2.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            this._level.addAreaAffectS(inf, x, cast(inf2.props.aoeDuration, Float), 88, cast(inf2.props.duration, Float), dmg, null);
        }
        return;
    });
        }
        if (this.item.hasAffix("OilAndFireOnDestroy")) {
            var inf3: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("OilAndFireOnDestroy");
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf3.props.radius, Float)), (inf, x) -> this._level.addAreaAffectS(inf, x, cast(inf3.props.aoeDuration, Float), 94, cast(inf3.props.aoeDuration, Float), 0.0, null));
            var dmg: Float = Const.scaleHeroValueToTier(inf3.props.dps, this.parent.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus());
            var var62: pr.Level = this._level;
            var cx10: Int = this.cx;
            if (this._level == null) {
                var63 = null;
            } else {
                var63 = this._level.map;
            }
            var62.addTickAreaAffectS(cx10, var63.getGroundY(this.cx, this.cy), 88, cast(inf3.props.duration, Float), dmg);
        }
        if (this.item.hasAffix("IceOnStop")) {
            var inf4: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("IceOnStop");
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf4.props.radius, Float) * 24.0, null);
            if (this._team == null) {
                e = null;
            } else {
                var var434: tool.Team;
                var434 = this._team;
                e = var434.opponentsIterator.reset(var434);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var var439: Float;
                if (e1 == null) {
                    var439 = 99999.0;
                } else {
                    var var441: Float;
                    if (e1 == null) {
                        var441 = 99999.0;
                    } else {
                        var cx11: Int;
                        cx11 = this.cx;
                        cx12 = this.cx;
                        var xr6: Float;
                        xr6 = this.xr;
                        var var446: Float;
                        var446 = cx12 + this.xr;
                        e1Cx8 = e1.cx;
                        var e1Cx9: Float;
                        e1Cx9 = e1.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e1.xr;
                        var var450: Float;
                        var450 = var446 - (e1Cx9 + e1.xr);
                        var cy10: Int;
                        cy10 = this.cy;
                        cy11 = this.cy;
                        var yr6: Float;
                        yr6 = this.yr;
                        var var454: Float;
                        var454 = cy11 + this.yr;
                        hei6 = this.hei;
                        var456 = var454 - 0.020833333333333332 * this.hei;
                        var e1Cy8: Int;
                        e1Cy8 = e1.cy;
                        var e1Cy9: Float;
                        e1Cy9 = e1.cy;
                        var e1Yr3: Float;
                        e1Yr3 = e1.yr;
                        var var460: Float;
                        var460 = e1Cy9 + e1.yr;
                        var e1Hei3: Float;
                        e1Hei3 = e1.hei;
                        var var462: Float;
                        var462 = var460 - 0.020833333333333332 * e1.hei;
                        var441 = var450 * var450 + (var456 - var462) * (var456 - var462);
                    }
                    var439 = Math.sqrt(var441);
                }
                var inf4Props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                inf4Props = inf4.props;
                var var507: Bool;
                if (cast(inf4.props.radius, Float) >= var439) {
                    is2 = Std.is(e1, en.inter.Door);
                    var var76: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var76 = false;
                    } else {
                        var var475: LevelMap;
                        if (this._level == null) {
                            var475 = null;
                        } else {
                            var475 = this._level.map;
                        }
                        var e1Cx10: Int;
                        e1Cx10 = e1.cx;
                        var e1Cy10: Int;
                        e1Cy10 = e1.cy;
                        if (e1Cx10 >= 0 && e1Cx10 < var475.wid && e1Cy10 >= 0 && e1Cy10 < var475.hei) {
                            var wid17: Int;
                            wid17 = var475.wid;
                            var76 = var475.collisions[e1Cx10 + e1Cy10 * var475.wid] & 1 != 0;
                        } else {
                            var76 = true;
                        }
                    }
                    if (var76) {
                        var e1Cx11: Int;
                        e1Cx11 = e1.cx;
                        var var496: Int;
                        var496 = e1.cx - 1;
                        var e1Cy11: Int;
                        e1Cy11 = e1.cy;
                        var507 = super.sightCheckCase(var496, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx13: Int;
                        cx13 = this.cx;
                        var cx14: Float;
                        cx14 = this.cx;
                        var xr7: Float;
                        xr7 = this.xr;
                        var var516: Int;
                        var516 = Std.int((cx14 + this.xr) * 24.0 / 24.0);
                        cy12 = this.cy;
                        var cy13: Float;
                        cy13 = this.cy;
                        var yr7: Float;
                        yr7 = this.yr;
                        var var522: Float;
                        var522 = (cy13 + this.yr) * 24.0;
                        var hei7: Float;
                        hei7 = this.hei;
                        var var529: Int;
                        var529 = Std.int((var522 - this.hei * 0.5) / 24.0);
                        var e1Cx12: Int;
                        e1Cx12 = e1.cx;
                        var e1Cx13: Float;
                        e1Cx13 = e1.cx;
                        var e1Xr4: Float;
                        e1Xr4 = e1.xr;
                        var var538: Int;
                        var538 = Std.int((e1Cx13 + e1.xr) * 24.0 / 24.0);
                        var e1Cy12: Int;
                        e1Cy12 = e1.cy;
                        var e1Cy13: Float;
                        e1Cy13 = e1.cy;
                        var e1Yr4: Float;
                        e1Yr4 = e1.yr;
                        var var544: Float;
                        var544 = (e1Cy13 + e1.yr) * 24.0;
                        var e1Hei4: Float;
                        e1Hei4 = e1.hei;
                        var var551: Int;
                        var551 = Std.int((var544 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var552: Int;
                            var552 = var516;
                            var var553: Int;
                            var553 = var529;
                            var var81: Int;
                            var81 = var538;
                            var var82: Int;
                            var82 = var551;
                            var var555: LevelMap;
                            if (this._level == null) {
                                var555 = null;
                            } else {
                                var555 = this._level.map;
                            }
                            var var77: LevelMap;
                            var var593: Array<Int>;
                            var var594: Int;
                            var var596: Int;
                            if (var516 >= 0 && var516 < var555.wid && var529 >= 0 && var529 < var555.hei) {
                                var var574: Bool;
                                if (var516 >= 0 && var516 < var555.wid && var529 >= 0 && var529 < var555.hei) {
                                    var wid15: Int;
                                    wid15 = var555.wid;
                                    var574 = var555.collisions[var516 + var529 * var555.wid] & 1 != 0;
                                } else {
                                    var574 = true;
                                }
                                if (var574) {
                                    wid18 = var555.wid;
                                    if (var555.collisions[var516 + var529 * var555.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var77 = null;
                                            } else {
                                                var77 = this._level.map;
                                            }
                                            if (var516 >= 0 && var516 < var77.wid && var529 >= 0 && var529 < var77.hei) {
                                                var593 = var77.collisions;
                                                var594 = var77.wid;
                                                var596 = var516 + var529 * var594;
                                                var598 = var593[var596];
                                                if (var598 & 8 != 0) {
                                                    if (var516 < 0 || var516 >= var77.wid || var529 + 1 < 0 || var529 + 1 >= var77.hei || var77.collisions[var516 + (var529 + 1) * var77.wid] & 1 != 0) {
                                                        var88 = var516 >= 0 && var516 < var77.wid && var529 - 1 >= 0 && var529 - 1 < var77.hei && var77.collisions[var516 + (var529 - 1) * var77.wid] & 512 != 0;
                                                    } else {
                                                        var88 = true;
                                                    }
                                                } else {
                                                    var88 = false;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = false;
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                } else {
                                    var88 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var77 = null;
                                    } else {
                                        var77 = this._level.map;
                                    }
                                    if (var516 >= 0 && var516 < var77.wid && var529 >= 0 && var529 < var77.hei) {
                                        var593 = var77.collisions;
                                        var594 = var77.wid;
                                        var596 = var516 + var529 * var594;
                                        var598 = var593[var596];
                                        if (var598 & 8 != 0) {
                                            if (var516 < 0 || var516 >= var77.wid || var529 + 1 < 0 || var529 + 1 >= var77.hei || var77.collisions[var516 + (var529 + 1) * var77.wid] & 1 != 0) {
                                                var88 = var516 >= 0 && var516 < var77.wid && var529 - 1 >= 0 && var529 - 1 < var77.hei && var77.collisions[var516 + (var529 - 1) * var77.wid] & 512 != 0;
                                            } else {
                                                var88 = true;
                                            }
                                        } else {
                                            var88 = false;
                                        }
                                    } else {
                                        var88 = false;
                                    }
                                } else {
                                    var88 = false;
                                }
                            }
                            var var90: Bool;
                            if (!var88) {
                                var var641: LevelMap;
                                if (this._level == null) {
                                    var641 = null;
                                } else {
                                    var641 = this._level.map;
                                }
                                var var643: Int;
                                var643 = cast(null, Int);
                                var wid19: Int;
                                wid19 = var641.wid;
                                var var646: Int;
                                var646 = var516 + var529 * var641.wid;
                                if (var646 >= var641.fastSpots.length) {
                                    var90 = false;
                                } else {
                                    var fastSpots6: Array<SpotFlags>;
                                    fastSpots6 = cast var641.fastSpots;
                                    var var91: SpotFlags;
                                    var91 = var641.fastSpots[var646];
                                    if (var91 != null) {
                                        var var654: Int;
                                        if (var643 > 31) {
                                            var654 = var91.high;
                                        } else {
                                            var654 = var91.low;
                                        }
                                        var90 = var654 & 1 << var643 != 0;
                                    } else {
                                        var90 = false;
                                    }
                                }
                            } else {
                                var90 = true;
                            }
                            var var770: Bool;
                            if (var90) {
                                var var660: LevelMap;
                                if (this._level == null) {
                                    var660 = null;
                                } else {
                                    var660 = this._level.map;
                                }
                                var var86: LevelMap;
                                var var702: Int;
                                var var706: Int;
                                var var92: Bool;
                                if (var538 >= 0 && var538 < var660.wid && var551 >= 0 && var551 < var660.hei) {
                                    var var682: Bool;
                                    if (var538 >= 0 && var538 < var660.wid && var551 >= 0 && var551 < var660.hei) {
                                        var wid20: Int;
                                        wid20 = var660.wid;
                                        var682 = var660.collisions[var538 + var551 * var660.wid] & 1 != 0;
                                    } else {
                                        var682 = true;
                                    }
                                    if (var682) {
                                        var wid21: Int;
                                        wid21 = var660.wid;
                                        if (var660.collisions[var538 + var551 * var660.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var86 = null;
                                                } else {
                                                    var86 = this._level.map;
                                                }
                                                if (var538 >= 0 && var538 < var86.wid && var551 >= 0 && var551 < var86.hei) {
                                                    var701 = var86.collisions;
                                                    var702 = var86.wid;
                                                    var704 = var538 + var551 * var702;
                                                    var706 = var701[var704];
                                                    if (var706 & 8 != 0) {
                                                        if (var538 < 0 || var538 >= var86.wid || var551 + 1 < 0 || var551 + 1 >= var86.hei || var86.collisions[var538 + (var551 + 1) * var86.wid] & 1 != 0) {
                                                            var92 = var538 >= 0 && var538 < var86.wid && var551 - 1 >= 0 && var551 - 1 < var86.hei && var86.collisions[var538 + (var551 - 1) * var86.wid] & 512 != 0;
                                                        } else {
                                                            var92 = true;
                                                        }
                                                    } else {
                                                        var92 = false;
                                                    }
                                                } else {
                                                    var92 = false;
                                                }
                                            } else {
                                                var92 = false;
                                            }
                                        } else {
                                            var92 = true;
                                        }
                                    } else {
                                        var92 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var86 = null;
                                        } else {
                                            var86 = this._level.map;
                                        }
                                        if (var538 >= 0 && var538 < var86.wid && var551 >= 0 && var551 < var86.hei) {
                                            var701 = var86.collisions;
                                            var702 = var86.wid;
                                            var704 = var538 + var551 * var702;
                                            var706 = var701[var704];
                                            if (var706 & 8 != 0) {
                                                if (var538 < 0 || var538 >= var86.wid || var551 + 1 < 0 || var551 + 1 >= var86.hei || var86.collisions[var538 + (var551 + 1) * var86.wid] & 1 != 0) {
                                                    var92 = var538 >= 0 && var538 < var86.wid && var551 - 1 >= 0 && var551 - 1 < var86.hei && var86.collisions[var538 + (var551 - 1) * var86.wid] & 512 != 0;
                                                } else {
                                                    var92 = true;
                                                }
                                            } else {
                                                var92 = false;
                                            }
                                        } else {
                                            var92 = false;
                                        }
                                    } else {
                                        var92 = false;
                                    }
                                }
                                var var93: Bool;
                                if (!var92) {
                                    if (this._level == null) {
                                        var751 = null;
                                    } else {
                                        var751 = this._level.map;
                                    }
                                    var var753: Int;
                                    var753 = cast(null, Int);
                                    var wid22: Int;
                                    wid22 = var751.wid;
                                    var var756: Int;
                                    var756 = var538 + var551 * var751.wid;
                                    if (var756 >= var751.fastSpots.length) {
                                        var93 = false;
                                    } else {
                                        var fastSpots7: Array<SpotFlags>;
                                        fastSpots7 = cast var751.fastSpots;
                                        var761 = var751.fastSpots[var756];
                                        if (var761 != null) {
                                            if (var753 > 31) {
                                                var765 = var761.high;
                                            } else {
                                                var765 = var761.low;
                                            }
                                            var93 = var765 & 1 << var753 != 0;
                                        } else {
                                            var93 = false;
                                        }
                                    }
                                } else {
                                    var93 = true;
                                }
                                var770 = !var93;
                            } else {
                                var770 = true;
                            }
                            if (var770) {
                                var507 = false;
                            } else {
                                var var773: Int;
                                var773 = var551 - var529;
                                var var774: Int;
                                var774 = var538 - var516;
                                var var776: Int;
                                var776 = (var773 < 0 ? -var773 : var773);
                                var var778: Int;
                                var778 = (var774 < 0 ? -var774 : var774);
                                var779 = var776 > var778;
                                if (var776 > var778) {
                                    var552 = var529;
                                    var553 = var516;
                                    var81 = var551;
                                    var82 = var538;
                                }
                                if (var81 < var552) {
                                    var var780: Int;
                                    var780 = var552;
                                    var552 = var81;
                                    var81 = var780;
                                    var var781: Int;
                                    var781 = var553;
                                    var553 = var82;
                                    var82 = var781;
                                }
                                var var782: Int;
                                var782 = var81 - var552;
                                var var783: Int;
                                var783 = var82 - var553;
                                var var785: Int;
                                var785 = Math.floor((var82 - var553 < 0 ? -var783 : var783));
                                var var789: Int;
                                var789 = Math.floor(var782 / 2.0);
                                var var97: Int;
                                var97 = var553;
                                var var98: Int;
                                var98 = (var553 < var82 ? 1 : -1);
                                var var790: Bool;
                                var790 = true;
                                if (var779) {
                                    var var100: Int;
                                    var100 = var81 + 1;
                                    for (var791 in var552...var100) {
                                        var var793: LevelMap;
                                        if (this._level == null) {
                                            var793 = null;
                                        } else {
                                            var793 = this._level.map;
                                        }
                                        var var826: LevelMap;
                                        var var832: Array<Int>;
                                        var var833: Int;
                                        var var835: Int;
                                        var var837: Int;
                                        var var106: Bool;
                                        if (var97 >= 0 && var97 < var793.wid && var791 >= 0 && var791 < var793.hei) {
                                            if (var97 >= 0 && var97 < var793.wid && var791 >= 0 && var791 < var793.hei) {
                                                var wid16: Int;
                                                wid16 = var793.wid;
                                                var812 = var793.collisions[var97 + var791 * var793.wid] & 1 != 0;
                                            } else {
                                                var812 = true;
                                            }
                                            if (var812) {
                                                var wid23: Int;
                                                wid23 = var793.wid;
                                                if (var793.collisions[var97 + var791 * var793.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var826 = null;
                                                        } else {
                                                            var826 = this._level.map;
                                                        }
                                                        if (var97 >= 0 && var97 < var826.wid && var791 >= 0 && var791 < var826.hei) {
                                                            var832 = var826.collisions;
                                                            var833 = var826.wid;
                                                            var835 = var97 + var791 * var833;
                                                            var837 = var832[var835];
                                                            if (var837 & 8 != 0) {
                                                                if (var97 < 0 || var97 >= var826.wid || var791 + 1 < 0 || var791 + 1 >= var826.hei || var826.collisions[var97 + (var791 + 1) * var826.wid] & 1 != 0) {
                                                                    var106 = var97 >= 0 && var97 < var826.wid && var791 - 1 >= 0 && var791 - 1 < var826.hei && var826.collisions[var97 + (var791 - 1) * var826.wid] & 512 != 0;
                                                                } else {
                                                                    var106 = true;
                                                                }
                                                            } else {
                                                                var106 = false;
                                                            }
                                                        } else {
                                                            var106 = false;
                                                        }
                                                    } else {
                                                        var106 = false;
                                                    }
                                                } else {
                                                    var106 = true;
                                                }
                                            } else {
                                                var106 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var826 = null;
                                                } else {
                                                    var826 = this._level.map;
                                                }
                                                if (var97 >= 0 && var97 < var826.wid && var791 >= 0 && var791 < var826.hei) {
                                                    var832 = var826.collisions;
                                                    var833 = var826.wid;
                                                    var835 = var97 + var791 * var833;
                                                    var837 = var832[var835];
                                                    if (var837 & 8 != 0) {
                                                        if (var97 < 0 || var97 >= var826.wid || var791 + 1 < 0 || var791 + 1 >= var826.hei || var826.collisions[var97 + (var791 + 1) * var826.wid] & 1 != 0) {
                                                            var106 = var97 >= 0 && var97 < var826.wid && var791 - 1 >= 0 && var791 - 1 < var826.hei && var826.collisions[var97 + (var791 - 1) * var826.wid] & 512 != 0;
                                                        } else {
                                                            var106 = true;
                                                        }
                                                    } else {
                                                        var106 = false;
                                                    }
                                                } else {
                                                    var106 = false;
                                                }
                                            } else {
                                                var106 = false;
                                            }
                                        }
                                        var var108: Bool;
                                        if (!var106) {
                                            if (this._level == null) {
                                                var880 = null;
                                            } else {
                                                var880 = this._level.map;
                                            }
                                            var var882: Int;
                                            var882 = cast(null, Int);
                                            var wid24: Int;
                                            wid24 = var880.wid;
                                            var var885: Int;
                                            var885 = var97 + var791 * var880.wid;
                                            if (var885 >= var880.fastSpots.length) {
                                                var108 = false;
                                            } else {
                                                var fastSpots8: Array<SpotFlags>;
                                                fastSpots8 = cast var880.fastSpots;
                                                var var890: SpotFlags;
                                                var890 = var880.fastSpots[var885];
                                                if (var890 != null) {
                                                    var var894: Int;
                                                    if (var882 > 31) {
                                                        var894 = var890.high;
                                                    } else {
                                                        var894 = var890.low;
                                                    }
                                                    var108 = var894 & 1 << var882 != 0;
                                                } else {
                                                    var108 = false;
                                                }
                                            }
                                        } else {
                                            var108 = true;
                                        }
                                        if (!var108) {
                                            var790 = false;
                                            break;
                                        }
                                        var var900: Int;
                                        var900 = var789 - var785;
                                        var789 = var900;
                                        if (var900 < 0) {
                                            var97 += var98;
                                            var789 += var782;
                                        }
                                    }
                                } else {
                                    var var906: Int;
                                    var906 = var81 + 1;
                                    for (var907 in var552...var906) {
                                        var var909: LevelMap;
                                        if (this._level == null) {
                                            var909 = null;
                                        } else {
                                            var909 = this._level.map;
                                        }
                                        var var945: LevelMap;
                                        var var951: Array<Int>;
                                        var var954: Int;
                                        var var1000: Bool;
                                        if (var907 >= 0 && var907 < var909.wid && var97 >= 0 && var97 < var909.hei) {
                                            var var931: Bool;
                                            if (var907 >= 0 && var907 < var909.wid && var97 >= 0 && var97 < var909.hei) {
                                                var wid25: Int;
                                                wid25 = var909.wid;
                                                var931 = var909.collisions[var907 + var97 * var909.wid] & 1 != 0;
                                            } else {
                                                var931 = true;
                                            }
                                            if (var931) {
                                                var wid26: Int;
                                                wid26 = var909.wid;
                                                if (var909.collisions[var907 + var97 * var909.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var945 = null;
                                                        } else {
                                                            var945 = this._level.map;
                                                        }
                                                        if (var907 >= 0 && var907 < var945.wid && var97 >= 0 && var97 < var945.hei) {
                                                            var951 = var945.collisions;
                                                            var952 = var945.wid;
                                                            var954 = var907 + var97 * var952;
                                                            var956 = var951[var954];
                                                            if (var956 & 8 != 0) {
                                                                if (var907 < 0 || var907 >= var945.wid || var97 + 1 < 0 || var97 + 1 >= var945.hei || var945.collisions[var907 + (var97 + 1) * var945.wid] & 1 != 0) {
                                                                    var1000 = var907 >= 0 && var907 < var945.wid && var97 - 1 >= 0 && var97 - 1 < var945.hei && var945.collisions[var907 + (var97 - 1) * var945.wid] & 512 != 0;
                                                                } else {
                                                                    var1000 = true;
                                                                }
                                                            } else {
                                                                var1000 = false;
                                                            }
                                                        } else {
                                                            var1000 = false;
                                                        }
                                                    } else {
                                                        var1000 = false;
                                                    }
                                                } else {
                                                    var1000 = true;
                                                }
                                            } else {
                                                var1000 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var945 = null;
                                                } else {
                                                    var945 = this._level.map;
                                                }
                                                if (var907 >= 0 && var907 < var945.wid && var97 >= 0 && var97 < var945.hei) {
                                                    var951 = var945.collisions;
                                                    var952 = var945.wid;
                                                    var954 = var907 + var97 * var952;
                                                    var956 = var951[var954];
                                                    if (var956 & 8 != 0) {
                                                        if (var907 < 0 || var907 >= var945.wid || var97 + 1 < 0 || var97 + 1 >= var945.hei || var945.collisions[var907 + (var97 + 1) * var945.wid] & 1 != 0) {
                                                            var1000 = var907 >= 0 && var907 < var945.wid && var97 - 1 >= 0 && var97 - 1 < var945.hei && var945.collisions[var907 + (var97 - 1) * var945.wid] & 512 != 0;
                                                        } else {
                                                            var1000 = true;
                                                        }
                                                    } else {
                                                        var1000 = false;
                                                    }
                                                } else {
                                                    var1000 = false;
                                                }
                                            } else {
                                                var1000 = false;
                                            }
                                        }
                                        var var1010: Bool;
                                        if (!var1000) {
                                            var var1002: LevelMap;
                                            if (this._level == null) {
                                                var1002 = null;
                                            } else {
                                                var1002 = this._level.map;
                                            }
                                            var var1004: Int;
                                            var1004 = cast(null, Int);
                                            var wid27: Int;
                                            wid27 = var1002.wid;
                                            var var1007: Int;
                                            var1007 = var907 + var97 * var1002.wid;
                                            if (var1007 >= var1002.fastSpots.length) {
                                                var1010 = false;
                                            } else {
                                                var fastSpots9: Array<SpotFlags>;
                                                fastSpots9 = cast var1002.fastSpots;
                                                var var1013: SpotFlags;
                                                var1013 = var1002.fastSpots[var1007];
                                                if (var1013 != null) {
                                                    var var1017: Int;
                                                    if (var1004 > 31) {
                                                        var1017 = var1013.high;
                                                    } else {
                                                        var1017 = var1013.low;
                                                    }
                                                    var1010 = var1017 & 1 << var1004 != 0;
                                                } else {
                                                    var1010 = false;
                                                }
                                            }
                                        } else {
                                            var1010 = true;
                                        }
                                        if (!var1010) {
                                            var790 = false;
                                            break;
                                        }
                                        var var1023: Int;
                                        var1023 = var789 - var785;
                                        var789 = var1023;
                                        if (var1023 < 0) {
                                            var97 += var98;
                                            var789 += var782;
                                        }
                                    }
                                }
                                var507 = var790;
                            }
                        } else {
                            var var1027: Int;
                            var1027 = var516;
                            var var1028: Int;
                            var1028 = var529;
                            var var1029: Int;
                            var1029 = var538;
                            var var1030: Int;
                            var1030 = var551;
                            var var109: ((Int, Int) -> Bool);
                            if (false) {
                                var109 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var109 = this.isPositionEmpty;
                            }
                            if (var109(var516, var529) && var109(var538, var551)) {
                                var var1034: Int;
                                var1034 = var551 - var529;
                                var var1035: Int;
                                var1035 = var538 - var516;
                                var var1037: Int;
                                var1037 = (var1034 < 0 ? -var1034 : var1034);
                                var var1039: Int;
                                var1039 = (var1035 < 0 ? -var1035 : var1035);
                                var var1040: Bool;
                                var1040 = var1037 > var1039;
                                if (var1037 > var1039) {
                                    var1027 = var529;
                                    var1028 = var516;
                                    var1029 = var551;
                                    var1030 = var538;
                                }
                                if (var1029 < var1027) {
                                    var var1041: Int;
                                    var1041 = var1027;
                                    var1027 = var1029;
                                    var1029 = var1041;
                                    var var1042: Int;
                                    var1042 = var1028;
                                    var1028 = var1030;
                                    var1030 = var1042;
                                }
                                var var1043: Int;
                                var1043 = var1029 - var1027;
                                var var1044: Int;
                                var1044 = var1030 - var1028;
                                var var1048: Int;
                                var1048 = Math.floor((var1030 - var1028 < 0 ? -var1044 : var1044));
                                var var1052: Int;
                                var1052 = Math.floor(var1043 / 2.0);
                                var var1053: Int;
                                var1053 = var1028;
                                var var1054: Int;
                                var1054 = (var1028 < var1030 ? 1 : -1);
                                var var1055: Bool;
                                var1055 = true;
                                if (var1040) {
                                    var var1058: Int;
                                    var1058 = var1029 + 1;
                                    for (var1059 in var1027...var1058) {
                                        var var1060: Bool;
                                        var1060 = var109(var1053, var1059);
                                        if (!var1060) {
                                            var1055 = false;
                                            break;
                                        }
                                        var var1062: Int;
                                        var1062 = var1052 - var1048;
                                        var1052 = var1062;
                                        if (var1062 < 0) {
                                            var1053 += var1054;
                                            var1052 += var1043;
                                        }
                                    }
                                } else {
                                    var var1068: Int;
                                    var1068 = var1029 + 1;
                                    for (var1069 in var1027...var1068) {
                                        var var1070: Bool;
                                        var1070 = var109(var1069, var1053);
                                        if (!var1070) {
                                            var1055 = false;
                                            break;
                                        }
                                        var var1072: Int;
                                        var1072 = var1052 - var1048;
                                        var1052 = var1072;
                                        if (var1072 < 0) {
                                            var1053 += var1054;
                                            var1052 += var1043;
                                        }
                                    }
                                }
                                var507 = var1055;
                            } else {
                                var507 = false;
                            }
                        }
                    }
                } else {
                    var507 = false;
                }
                if (var507 && e1.canBeHitBy(this)) {
                    var inf4Props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
                    inf4Props2 = inf4.props;
                    e1.setAffectS(23, cast(inf4.props.duration, Float));
                }
            }
        }
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, 0.5, yr);
    }

    public function clearActiveCells(): Void {
        this.activeCells = new haxe.ds.IntMap<en.Active.DeltaCell>();
    }

    public function addActiveCell(dx: Int, dy: Int): Void {
        this.activeCells.set(Const.coordId(dx, dy), new en.Active.DeltaCell(dx, dy, this));
    }

    public function deploy(): Void {
        this.deployPoint = new tool.CPoint(this.cx, this.cy);
        this.spr.alpha = 1.0;
        this.spr.set_visible(true);
        var sprColor: h3d.Vector = this.spr.color;
        sprColor.x = 1.0;
        sprColor.y = 1.0;
        sprColor.z = 1.0;
        sprColor.w = 1.0;
    }

    public override function dispose(): Void {
        super.dispose();
        this.item = null;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function onFatalFallDamage(): Void {
        super.onFatalFallDamage();
        super.kill();
    }

    public function initStats(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        super.updateDeployedBuffs();
        if (this.item != null) {
            if (this.affects[37].length <= 0) {
                if (this.item.hasAffix("DeployedDmg")) {
                    this.parent.setAffectS(52, 0.1);
                }
                if (this.item.hasAffix("DeployedResist")) {
                    this.parent.setAffectS(53, 0.1);
                }
            }
        }
        if (ui.Console.ME.flags.exists("active")) {
            var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
            while (c.hasNext()) {
                var c1: en.Active.DeltaCell;
                c1 = c.next();
                this._level.fx.markerCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, 65535, 0.03);
            }
        }
    }

    public override function getCLID(): Int {
        return en.Active.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        __ctx.addKnownRef(this.deployPoint);
        var activeCells2: haxe.ds.IntMap<en.Active.DeltaCell> = this.activeCells;
        if (activeCells2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var12: Array<Int> = ([] : Array<Int>);
            var keys2: { function hasNext(): Bool; function next(): Int; } = activeCells2.keys();
            while (keys2.hasNext()) {
                var12.push(keys2.next());
            }
            var var33: Int = var12.length + 1;
            if (var33 >= 0 && var33 < 128) {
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
                b3[pos3] = var33;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var33);
                @:privateAccess out5.pos += 4;
            }
            for (var66 in var12) {
                if (var66 >= 0 && var66 < 128) {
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
                    b5[pos5] = var66;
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
                    (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var66);
                    @:privateAccess out8.pos += 4;
                }
                __ctx.addKnownRef(activeCells2.get(var66));
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("deployPoint");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("activeCells");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PInt : Dynamic), (hxbit.PropTypeDesc.PSerializable("en.DeltaCell") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Active.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.deployPoint = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var var25: Int = __ctx.input.get(__ctx.inPos++);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var32: Int = var25;
        var var15: haxe.ds.IntMap<en.Active.DeltaCell>;
        if (var25 == 0) {
            var15 = null;
        } else {
            var15 = new haxe.ds.IntMap<en.Active.DeltaCell>();
            while (true) {
                var32--;
                if (var32 <= 0) {
                    break;
                }
                var k0: Int;
                k0 = __ctx.input.get(__ctx.inPos++);
                if (k0 == 128) {
                    k0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var v0: en.Active.DeltaCell;
                v0 = (cast __ctx.getRef(en.Active.DeltaCell, en.Active.DeltaCell.__clid) : en.Active.DeltaCell);
                var15.set(k0, v0);
            }
        }
        this.activeCells = var15;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Active.__eclids;
    }
}
