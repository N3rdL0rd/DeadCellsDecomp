// This file has been completely decompiled.
package pow;

import Power;
import tool.Cooldown.Weapon;
import en.Active;
class TimeDistorsion extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.TimeDistorsion);

    public var endSfxLaunched: Bool;

    public function new(o: Entity, i: tool.InventItem) {
        this.endSfxLaunched = false;
        super(o, i);
        var var21: String;
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionStart((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        this.tick();
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam72):
                    var21 = enumParam72;
                case Active(enumParam73):
                    var21 = enumParam73;
                case Talisman(enumParam74):
                    var21 = enumParam74;
                case BagItem(enumParam75):
                    var21 = enumParam75;
                case __D_Passive:
                    var21 = null;
                case Consumable(enumParam76):
                    var21 = enumParam76;
                case PreciousLoot(enumParam77):
                    var21 = enumParam77;
                case Meta(enumParam78):
                    var21 = enumParam78;
                case Perk(enumParam79):
                    var21 = enumParam79;
                case Skin(enumParam80):
                    var21 = enumParam80;
                case Head(enumParam81):
                    var21 = enumParam81;
                case Aspect(enumParam82):
                    var21 = enumParam82;
                case BossRushStatueUnlock(enumParam83):
                    var21 = enumParam83;
            }
            item2._itemData = dataItem.byId.get(var21);
        }
        super.setDurationS(cast(item2._itemData.props.duration, Float));
        Audio.ME.fadeTimeDistortEffect(1.0);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_timedist_start.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function tick(): Void {
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var11: String;
        if (this.item == null) {
            var5 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam160):
                        var11 = enumParam160;
                    case Active(enumParam161):
                        var11 = enumParam161;
                    case Talisman(enumParam162):
                        var11 = enumParam162;
                    case BagItem(enumParam163):
                        var11 = enumParam163;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam164):
                        var11 = enumParam164;
                    case PreciousLoot(enumParam165):
                        var11 = enumParam165;
                    case Meta(enumParam166):
                        var11 = enumParam166;
                    case Perk(enumParam167):
                        var11 = enumParam167;
                    case Skin(enumParam168):
                        var11 = enumParam168;
                    case Head(enumParam169):
                        var11 = enumParam169;
                    case Aspect(enumParam170):
                        var11 = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        var11 = enumParam171;
                }
                item3._itemData = dataItem.byId.get(var11);
            }
            var5 = item3._itemData;
        }
        var var55: Float = Math.ffloor(cast(var5.props.tick, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1463812096);
        if (get2 != null && var55 < get2.frames && false) {
        } else {
            if (var55 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var55;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(1463812096, var55);
                    cd2.fastCheck.set(1463812096, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var var71: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var71 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam172):
                        var11 = enumParam172;
                    case Active(enumParam173):
                        var11 = enumParam173;
                    case Talisman(enumParam174):
                        var11 = enumParam174;
                    case BagItem(enumParam175):
                        var11 = enumParam175;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam176):
                        var11 = enumParam176;
                    case PreciousLoot(enumParam177):
                        var11 = enumParam177;
                    case Meta(enumParam178):
                        var11 = enumParam178;
                    case Perk(enumParam179):
                        var11 = enumParam179;
                    case Skin(enumParam180):
                        var11 = enumParam180;
                    case Head(enumParam181):
                        var11 = enumParam181;
                    case Aspect(enumParam182):
                        var11 = enumParam182;
                    case BossRushStatueUnlock(enumParam183):
                        var11 = enumParam183;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var71 = item4._itemData;
        }
        var d: Float = cast(var71.props.tick, Float) + 0.1;
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e.setAffectS(24, d);
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            if (e1.parent != null && Std.is(e1.parent, en.Mob)) {
                e1.setAffectS(24, d);
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (e2.parent != null && Std.is(e2.parent, en.Mob)) {
                e2.setAffectS(24, d);
            }
        }
        for (e3 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            if (e3.parent != null && Std.is(e3.parent, en.Mob)) {
                e3.setAffectS(24, d);
            }
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var owner2: Entity = this.owner;
        var owner3: Entity = this.owner;
        this.owner._level.fx.timeDistorsionEnd((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 192.0, 3591558);
        Audio.ME.fadeTimeDistortEffect(0.0);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            e.removeAllAffects(24);
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            e1.removeAllAffects(24);
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            e2.removeAllAffects(24);
        }
        for (e3 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
            e3.removeAllAffects(24);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1463812096)) {
            this.tick();
        }
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = 0.06 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var38: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 != null && var38 < get2.frames && false) {
            } else {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(423624704, var38);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this.owner._level.fx.timeDistorsion(this.owner, 5272137, 4414582);
        }
        if (!this.endSfxLaunched) {
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
            var var62: Float;
            if (get3 == null) {
                var62 = 0.0;
            } else {
                var62 = get3.frames;
            }
            var remaining: Float = var62 / this.cd.baseFps;
            var duration: Float = (cast hxd.Res.get_loader().loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound) : hxd.res.Sound).getData().get_duration();
            if (duration >= remaining) {
                var audioTmp1 = this.owner._level.lAudio;
                var loaderTmp1 = hxd.Res.get_loader();
                audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_timedist_end.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                this.endSfxLaunched = true;
            }
        }
    }

    public override function getCLID(): Int {
        return pow.TimeDistorsion.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.endSfxLaunched = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
