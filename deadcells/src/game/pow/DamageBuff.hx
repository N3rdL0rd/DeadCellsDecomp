// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class DamageBuff extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DamageBuff);

    public var color: Int;

    public function new(o: Entity, i: tool.InventItem) {
        this.color = 8859647;
        super(o, i);
        var spd: Float = 3.0;
        var play2: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        var var24: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
        var cdInst: tool.Cooldown.CdInst;
        if (this.item == null) {
            var24 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var var28: String;
                switch (kind2) {
                    case Weapon(enumParam111):
                        var28 = enumParam111;
                    case Active(enumParam112):
                        var28 = enumParam112;
                    case Talisman(enumParam113):
                        var28 = enumParam113;
                    case BagItem(enumParam114):
                        var28 = enumParam114;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam115):
                        var28 = enumParam115;
                    case PreciousLoot(enumParam116):
                        var28 = enumParam116;
                    case Meta(enumParam117):
                        var28 = enumParam117;
                    case Perk(enumParam118):
                        var28 = enumParam118;
                    case Skin(enumParam119):
                        var28 = enumParam119;
                    case Head(enumParam120):
                        var28 = enumParam120;
                    case Aspect(enumParam121):
                        var28 = enumParam121;
                    case BossRushStatueUnlock(enumParam122):
                        var28 = enumParam122;
                }
                item3._itemData = dataItem.byId.get(var28);
            }
            var24 = (cast item3._itemData);
        }
        super.setDurationS(d + super.getModifiedDuration(cast(var24.props.duration, Float)));
        (cast this.owner : en.Hero).lockControlsS(d + 0.03);
        var cd2: tool.Cooldown = this.cd;
        var var88: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(257949696);
        if (get2 != null && var88 < get2.frames && false) {
        } else {
            if (var88 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var88;
                } else {
                    cdInst = new tool.Cooldown.CdInst(257949696, var88);
                    cd2.fastCheck.set(257949696, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var var6: String = "casting";
        if (k == "casting") {
            var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var8 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam154):
                            var6 = enumParam154;
                        case Active(enumParam155):
                            var6 = enumParam155;
                        case Talisman(enumParam156):
                            var6 = enumParam156;
                        case BagItem(enumParam157):
                            var6 = enumParam157;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam158):
                            var6 = enumParam158;
                        case PreciousLoot(enumParam159):
                            var6 = enumParam159;
                        case Meta(enumParam160):
                            var6 = enumParam160;
                        case Perk(enumParam161):
                            var6 = enumParam161;
                        case Skin(enumParam162):
                            var6 = enumParam162;
                        case Head(enumParam163):
                            var6 = enumParam163;
                        case Aspect(enumParam164):
                            var6 = enumParam164;
                        case BossRushStatueUnlock(enumParam165):
                            var6 = enumParam165;
                    }
                    item3._itemData = dataItem.byId.get(var6);
                }
                var8 = (cast item3._itemData);
            }
            var duration: Float = super.getModifiedDuration(cast(var8.props.duration, Float));
            var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var17 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam166):
                            var6 = enumParam166;
                        case Active(enumParam167):
                            var6 = enumParam167;
                        case Talisman(enumParam168):
                            var6 = enumParam168;
                        case BagItem(enumParam169):
                            var6 = enumParam169;
                        case __D_Passive:
                            var6 = null;
                        case Consumable(enumParam170):
                            var6 = enumParam170;
                        case PreciousLoot(enumParam171):
                            var6 = enumParam171;
                        case Meta(enumParam172):
                            var6 = enumParam172;
                        case Perk(enumParam173):
                            var6 = enumParam173;
                        case Skin(enumParam174):
                            var6 = enumParam174;
                        case Head(enumParam175):
                            var6 = enumParam175;
                        case Aspect(enumParam176):
                            var6 = enumParam176;
                        case BossRushStatueUnlock(enumParam177):
                            var6 = enumParam177;
                    }
                    item4._itemData = dataItem2.byId.get(var6);
                }
                var17 = (cast item4._itemData);
            }
            var dmgPrct: Float = cast(var17.props.prct2, Float) * (1.0 + this.item.getDamageBonus());
            this.owner.setAffectS(95, duration, dmgPrct, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames2: Float = super.secToFrames(0.2);
            if (secToFrames2 > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames2;
                }
            }
            (cast this.owner : en.Hero).setHeadMode(tool.HeadMode.Electric(this.color, this.color), duration, null);
            this.owner._level.fx.customMask(this.color, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner3: Entity = this.owner;
            var owner2: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.color, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, null, null);
            this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var var3: Null<Float> = 0.2;
        var var4: Null<Float> = 0.5;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var3 == null) {
            var3 = 0.35;
        }
        this.owner._level.fx.customMask(this.color, cast(var3, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
        this.owner._level.fx.headDotsExplosion(this.owner.get_headX(), this.owner.get_headY(), this.color);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_orb.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
        if (!this.cd.fastCheck.exists(257949696)) {
            var cd2: tool.Cooldown = this.cd;
            var var22: Float = 0.06 * this.cd.baseFps;
            var var10: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                var10 = true;
            } else {
                var var28: Float;
                var28 = Math.ffloor(var22 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 != null && var28 < get2.frames && false) {
                } else {
                    if (var28 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var28;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(423624704, var28);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            if (!var10) {
                this.owner._level.fx.superPower(this.owner, 9726645);
            }
        }
    }

    public override function getCLID(): Int {
        return pow.DamageBuff.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.DamageBuff.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 8859647;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var v: Int = __ctx.input.get(__ctx.inPos++);
        if (v == 128) {
            v = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = v;
    }
}
