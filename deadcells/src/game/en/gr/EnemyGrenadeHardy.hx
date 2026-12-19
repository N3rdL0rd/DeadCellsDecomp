// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class EnemyGrenadeHardy extends en.Grenade {
    public static var __eclids: Array<Int> = [18843, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.EnemyGrenadeHardy);

    public var tHardy: en.mob.ThrowableMushroom;
    public var skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };

    public function new(source: Entity, hardy: en.mob.ThrowableMushroom, target: Entity, skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) {
        super(source, null);
        this.tHardy = hardy;
        this.skillInf = skillInf;
        this.triggerOnWall = true;
        this.triggerOnGround = true;
        this.triggerOnTouchOpponent = false;
        this.explodeSound = null;
        this.onTrigger = () -> this.tHardy.finishedLaunchAt(this.cx, this.cy, true, target);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "hardyShield") {
            spr2.groupName = "hardyShield";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var50: LibGroup;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        var var20: String = "";
        var var62: Bool;
        var tHardy2: en.mob.ThrowableMushroom;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var var31: Float;
        var tHardy3: Entity;
        var tHardy4: en.mob.ThrowableMushroom;
        var var107: Int;
        var itemKind4: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var hero: en.Hero = pr.Game.ME.hero;
        this.tHardy.finishedLaunchAt(this.cx, this.cy, false, null);
        if (hero != null) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var itemKind: tool.InventItemKind;
                itemKind = item.kind;
                switch (itemKind) {
                    case Weapon(enumParam151):
                        var20 = enumParam151;
                    case Active(enumParam152):
                        var20 = enumParam152;
                    case Talisman(enumParam153):
                        var20 = enumParam153;
                    case BagItem(enumParam154):
                        var20 = enumParam154;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam155):
                        var20 = enumParam155;
                    case PreciousLoot(enumParam156):
                        var20 = enumParam156;
                    case Meta(enumParam157):
                        var20 = enumParam157;
                    case Perk(enumParam158):
                        var20 = enumParam158;
                    case Skin(enumParam159):
                        var20 = enumParam159;
                    case Head(enumParam160):
                        var20 = enumParam160;
                    case Aspect(enumParam161):
                        var20 = enumParam161;
                    case BossRushStatueUnlock(enumParam162):
                        var20 = enumParam162;
                }
                item._itemData = dataItem.byId.get(var20);
            }
            var var54: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
            var62 = (var54.group == 4 || var54.group == 5 || var54.group == 6) && item.hasTag("Shield");
        } else {
            var62 = false;
        }
        if (var62) {
            tool.atk.AttackUtils.createFromMobAndHit(this.tHardy, this.skillInf.power, null, hero);
        } else {
            var itemKind3: tool.InventItemKind = item.kind;
            switch (itemKind3) {
                case Weapon(enumParam163):
                    var20 = enumParam163;
                case Active(enumParam164):
                    var20 = enumParam164;
                case Talisman(enumParam165):
                    var20 = enumParam165;
                case BagItem(enumParam166):
                    var20 = enumParam166;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam167):
                    var20 = enumParam167;
                case PreciousLoot(enumParam168):
                    var20 = enumParam168;
                case Meta(enumParam169):
                    var20 = enumParam169;
                case Perk(enumParam170):
                    var20 = enumParam170;
                case Skin(enumParam171):
                    var20 = enumParam171;
                case Head(enumParam172):
                    var20 = enumParam172;
                case Aspect(enumParam173):
                    var20 = enumParam173;
                case BossRushStatueUnlock(enumParam174):
                    var20 = enumParam174;
            }
            var var21: String = "ParryBlade";
            if (var20 == "ParryBlade") {
                tier = hero.getRelevantTierFor(item);
                tHardy2 = this.tHardy;
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    itemKind2 = item.kind;
                    switch (itemKind2) {
                        case Weapon(enumParam175):
                            var21 = enumParam175;
                        case Active(enumParam176):
                            var21 = enumParam176;
                        case Talisman(enumParam177):
                            var21 = enumParam177;
                        case BagItem(enumParam178):
                            var21 = enumParam178;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam179):
                            var21 = enumParam179;
                        case PreciousLoot(enumParam180):
                            var21 = enumParam180;
                        case Meta(enumParam181):
                            var21 = enumParam181;
                        case Perk(enumParam182):
                            var21 = enumParam182;
                        case Skin(enumParam183):
                            var21 = enumParam183;
                        case Head(enumParam184):
                            var21 = enumParam184;
                        case Aspect(enumParam185):
                            var21 = enumParam185;
                        case BossRushStatueUnlock(enumParam186):
                            var21 = enumParam186;
                    }
                    item._itemData = dataItem2.byId.get(var21);
                }
                var31 = Const.scaleHeroValueToTier(item._itemData.props.power2, tier);
                var31 *= 1.0 + item.getDamageBonus();
                tHardy2.setAffectS(104, 0.66, var31, null);
                tHardy3 = this.tHardy;
                tHardy4 = this.tHardy;
                if (tHardy3 == null) {
                    var107 = hero.dir;
                } else {
                    var107 = ((tHardy3.cx + tHardy3.xr) * 24.0 < (hero.cx + hero.xr) * 24.0 ? -1 : 1);
                }
                tHardy4.bump(var107 * 1.0, -0.2, null);
            } else {
                itemKind4 = item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam187):
                        var21 = enumParam187;
                    case Active(enumParam188):
                        var21 = enumParam188;
                    case Talisman(enumParam189):
                        var21 = enumParam189;
                    case BagItem(enumParam190):
                        var21 = enumParam190;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam191):
                        var21 = enumParam191;
                    case PreciousLoot(enumParam192):
                        var21 = enumParam192;
                    case Meta(enumParam193):
                        var21 = enumParam193;
                    case Perk(enumParam194):
                        var21 = enumParam194;
                    case Skin(enumParam195):
                        var21 = enumParam195;
                    case Head(enumParam196):
                        var21 = enumParam196;
                    case Aspect(enumParam197):
                        var21 = enumParam197;
                    case BossRushStatueUnlock(enumParam198):
                        var21 = enumParam198;
                }
                if (var21 == "BubbleShieldPower") {
                    atk = tool.atk.AttackUtils.createFromHeroItem(hero, item, (cast Data.item.byId.get("BubbleShieldPower") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.power);
                    tool.atk.AttackUtils.hit(atk, this.tHardy);
                }
            }
        }
        super.destroy();
        return ([] : Array<Entity>);
    }

    public override function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        super.throwUsingFakePhysics(cx, cy);
        var dist: Float = (this.cy - cy) / 13.0;
        var ratio: Float = (dist < 0.0 ? 0.0 : (dist > 1.0 ? 1.0 : dist));
        var mul: Float = 1.2 + 2.3 * ratio;
        this.curvePow *= mul;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyGrenadeHardy.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.EnemyGrenadeHardy.__clid;
    }
}
