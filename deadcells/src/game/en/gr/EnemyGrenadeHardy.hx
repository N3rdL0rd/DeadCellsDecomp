// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class EnemyGrenadeHardy extends en.Grenade {
    public static var __eclids: Array<Int> = [18843, 27931, 38538];

    public var tHardy: en.mob.ThrowableMushroom;
    public var skillInf: Rows.MobSkillRow;

    public function new(source: Entity, hardy: en.mob.ThrowableMushroom, target: Entity, skillInf: Rows.MobSkillRow) {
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
                spr2.set(null, "hardyShield");
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        var var20: String;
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
            var var54: Rows.ItemRow2 = (cast item._itemData);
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
                var tier2: Int = hero.getRelevantTierFor(item);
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
                tHardy2.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item._itemData.props.power2, tier2) * (1.0 + item.getDamageBonus()), null);
                tHardy3 = this.tHardy;
                this.tHardy.bump((tHardy3 == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (tHardy3.cx + tHardy3.xr) * 24.0 ? -1 : 1)) * 1.0, -0.2, null);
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
                    atk = tool.atk.AttackUtils.createFromHeroItem(hero, item, (cast Data.item.byId.get("BubbleShieldPower") : Rows.ItemRow2).props.power);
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
}
