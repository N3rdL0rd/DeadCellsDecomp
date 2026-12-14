// This file has been completely decompiled.
package pow;

import ui.ScoreTip;

class ComboMult extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.ComboMult);

    public var col: Int;

    public function new(o: Entity, i: tool.InventItem) {
        var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        this.col = 895743;
        super(o, i);
        var h: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam143):
                        var13 = enumParam143;
                    case Active(enumParam144):
                        var13 = enumParam144;
                    case Talisman(enumParam145):
                        var13 = enumParam145;
                    case BagItem(enumParam146):
                        var13 = enumParam146;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam147):
                        var13 = enumParam147;
                    case PreciousLoot(enumParam148):
                        var13 = enumParam148;
                    case Meta(enumParam149):
                        var13 = enumParam149;
                    case Perk(enumParam150):
                        var13 = enumParam150;
                    case Skin(enumParam151):
                        var13 = enumParam151;
                    case Head(enumParam152):
                        var13 = enumParam152;
                    case Aspect(enumParam153):
                        var13 = enumParam153;
                    case BossRushStatueUnlock(enumParam154):
                        var13 = enumParam154;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var8 = item3._itemData;
        }
        h.setAffectS(103, cast(var8.props.duration, Float), cast 0, null);
        this.owner._level.fx.pickUpUpgrade(h, this.col, null);
        h.setHeadMode(tool.HeadMode.Electric(this.col, this.col), 0.5, null);
        var var68: Null<Float> = 0.2;
        if (var68 == null) {
            var68 = 0.35;
        }
        this.owner._level.fx.customMask(this.col, cast(var68, Float), 0.04, 0.1, 0.15000000000000002, null);
        FlashLight.create(this.owner._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, this.col, 192.0, cast 2, cast 2, null);
        this.owner._level.fx.heroHeadPopFinal(h, this.col, null, null);
        this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        this.owner._level.fx.dispShockWave((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 10.0, null, null);
        new ScoreTip(h, null, null, true);
        this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getCLID(): Int {
        return pow.ComboMult.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var col2: Int = this.col;
        if (col2 >= 0 && col2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = col2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), col2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("col");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.ComboMult.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.col = 895743;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.col = var8;
    }
}
