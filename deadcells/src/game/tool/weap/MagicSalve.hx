// This file has been completely decompiled.
package tool.weap;

import tool.Cooldown.Weapon;
import en.Active;
class MagicSalve extends tool.Cooldown.Weapon {
    public var recentAng: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.recentAng = 0.0;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        var var7: Float = owner2.cy + owner2.yr;
        var cycle: Int = super.get_cycle();
        var var5: Int = switch (cycle) {
            case 0: 7;
            case 1: -3;
            case 2: 0;
            case 3: 4;
            case 4: -8;
            default: 0;
        }
        return var7 * 24.0 - 36.0 + var5;
    }

    public override function onExecute(): Bool {
        var var11: String;
        var var87: Float;
        var ang: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam256):
                    var11 = enumParam256;
                case Active(enumParam257):
                    var11 = enumParam257;
                case Talisman(enumParam258):
                    var11 = enumParam258;
                case BagItem(enumParam259):
                    var11 = enumParam259;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam260):
                    var11 = enumParam260;
                case PreciousLoot(enumParam261):
                    var11 = enumParam261;
                case Meta(enumParam262):
                    var11 = enumParam262;
                case Perk(enumParam263):
                    var11 = enumParam263;
                case Skin(enumParam264):
                    var11 = enumParam264;
                case Head(enumParam265):
                    var11 = enumParam265;
                case Aspect(enumParam266):
                    var11 = enumParam266;
                case BossRushStatueUnlock(enumParam267):
                    var11 = enumParam267;
            }
            item3._itemData = dataItem.byId.get(var11);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var range: Float = (cast 11) * cast(inf.props.range, Float);
        super.consumeAmmo();
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.filterUntargetables();
        th.filterByDistance(range + 3.0, null, null);
        th.filterBySight(null, false, null);
        th.removeBreakables();
        th.closestTo(th.owner, range, 1.0);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        th.is(en.Mob, cast 5);
        var e: Entity = th.getBest();
        if (e != null) {
            var owner3: en.Hero = this.owner;
            if (e == null) {
                var87 = 0.0;
            } else {
                var87 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0);
            }
            ang = var87;
        } else {
            ang = super.getBowTargetAng(cast 11, 0.4, null);
        }
        if (e == null && this.owner.cd.fastCheck.exists(1444937728)) {
            ang = this.recentAng + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        if (e != null) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var151: Float = Math.ffloor(0.5 * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1444937728);
            if (get2 == null || !(var151 < get2.frames) || !false) {
                if (var151 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var151;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1444937728, var151);
                        ownerCd.fastCheck.set(1444937728, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.recentAng = ang;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam268):
                    var11 = enumParam268;
                case Active(enumParam269):
                    var11 = enumParam269;
                case Talisman(enumParam270):
                    var11 = enumParam270;
                case BagItem(enumParam271):
                    var11 = enumParam271;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam272):
                    var11 = enumParam272;
                case PreciousLoot(enumParam273):
                    var11 = enumParam273;
                case Meta(enumParam274):
                    var11 = enumParam274;
                case Perk(enumParam275):
                    var11 = enumParam275;
                case Skin(enumParam276):
                    var11 = enumParam276;
                case Head(enumParam277):
                    var11 = enumParam277;
                case Aspect(enumParam278):
                    var11 = enumParam278;
                case BossRushStatueUnlock(enumParam279):
                    var11 = enumParam279;
            }
            item4._itemData = dataItem2.byId.get(var11);
        }
        inf = item4._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.MagicSalve = new en.bu.MagicSalve(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var207: Null<Float> = cast 2;
        if (var207 == null) {
            var207 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var207, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return false;
    }
}
