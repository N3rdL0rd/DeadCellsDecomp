// This file has been completely decompiled.
package pow;

class RichterCross extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.RichterCross);

    public var throwHeight: Float;

    public function new(o: Entity, i: tool.InventItem) {
        var var6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String;
        super(o, i);
        if (this.item == null) {
            var6 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam67):
                        var12 = enumParam67;
                    case Active(enumParam68):
                        var12 = enumParam68;
                    case Talisman(enumParam69):
                        var12 = enumParam69;
                    case BagItem(enumParam70):
                        var12 = enumParam70;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam71):
                        var12 = enumParam71;
                    case PreciousLoot(enumParam72):
                        var12 = enumParam72;
                    case Meta(enumParam73):
                        var12 = enumParam73;
                    case Perk(enumParam74):
                        var12 = enumParam74;
                    case Skin(enumParam75):
                        var12 = enumParam75;
                    case Head(enumParam76):
                        var12 = enumParam76;
                    case Aspect(enumParam77):
                        var12 = enumParam77;
                    case BossRushStatueUnlock(enumParam78):
                        var12 = enumParam78;
                }
                item3._itemData = dataItem.byId.get(var12);
            }
            var6 = item3._itemData;
        }
        this.throwHeight = cast(var6.props.height, Float);
        this.owner.spr.get_anim().play("throw", null, null);
        var d: Float = this.owner.spr.get_anim().getDurationS(60.0);
        (cast this.owner : en.Hero).lockControlsS(d);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/weapon/purpleDLC_Cross.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var crossEntity: en.CrossEntity = new en.CrossEntity(this.owner, null, this.item, this.get_shootX(), this.get_shootY(), this.owner.dir);
        crossEntity.init();
    }

    public function get_shootX(): Float {
        return this.owner.get_shootX();
    }

    public function get_shootY(): Float {
        var owner2: Entity = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - this.throwHeight;
    }

    public override function getCLID(): Int {
        return pow.RichterCross.__clid;
    }
}
