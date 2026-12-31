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
        var spr: HSprite = this.spr;
                spr.set(null, "hardyShield");
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        var enumParam: String;
        var flag: Bool;
        var tHardy2: en.mob.ThrowableMushroom;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        var value: Float;
        var tHardy3: Entity;
        var tHardy4: en.mob.ThrowableMushroom;
        var n: Int;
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
                        enumParam = enumParam151;
                    case Active(enumParam152):
                        enumParam = enumParam152;
                    case Talisman(enumParam153):
                        enumParam = enumParam153;
                    case BagItem(enumParam154):
                        enumParam = enumParam154;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam155):
                        enumParam = enumParam155;
                    case PreciousLoot(enumParam156):
                        enumParam = enumParam156;
                    case Meta(enumParam157):
                        enumParam = enumParam157;
                    case Perk(enumParam158):
                        enumParam = enumParam158;
                    case Skin(enumParam159):
                        enumParam = enumParam159;
                    case Head(enumParam160):
                        enumParam = enumParam160;
                    case Aspect(enumParam161):
                        enumParam = enumParam161;
                    case BossRushStatueUnlock(enumParam162):
                        enumParam = enumParam162;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = (cast item._itemData);
            flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && item.hasTag("Shield");
        } else {
            flag = false;
        }
        if (flag) {
            tool.atk.AttackUtils.createFromMobAndHit(this.tHardy, this.skillInf.power, null, hero);
        } else {
            var itemKind3: tool.InventItemKind = item.kind;
            switch (itemKind3) {
                case Weapon(enumParam163):
                    enumParam = enumParam163;
                case Active(enumParam164):
                    enumParam = enumParam164;
                case Talisman(enumParam165):
                    enumParam = enumParam165;
                case BagItem(enumParam166):
                    enumParam = enumParam166;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam167):
                    enumParam = enumParam167;
                case PreciousLoot(enumParam168):
                    enumParam = enumParam168;
                case Meta(enumParam169):
                    enumParam = enumParam169;
                case Perk(enumParam170):
                    enumParam = enumParam170;
                case Skin(enumParam171):
                    enumParam = enumParam171;
                case Head(enumParam172):
                    enumParam = enumParam172;
                case Aspect(enumParam173):
                    enumParam = enumParam173;
                case BossRushStatueUnlock(enumParam174):
                    enumParam = enumParam174;
            }
            var enumParam2: String = "ParryBlade";
            if (enumParam == "ParryBlade") {
                var tier2: Int = hero.getRelevantTierFor(item);
                tHardy2 = this.tHardy;
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    itemKind2 = item.kind;
                    switch (itemKind2) {
                        case Weapon(enumParam175):
                            enumParam2 = enumParam175;
                        case Active(enumParam176):
                            enumParam2 = enumParam176;
                        case Talisman(enumParam177):
                            enumParam2 = enumParam177;
                        case BagItem(enumParam178):
                            enumParam2 = enumParam178;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam179):
                            enumParam2 = enumParam179;
                        case PreciousLoot(enumParam180):
                            enumParam2 = enumParam180;
                        case Meta(enumParam181):
                            enumParam2 = enumParam181;
                        case Perk(enumParam182):
                            enumParam2 = enumParam182;
                        case Skin(enumParam183):
                            enumParam2 = enumParam183;
                        case Head(enumParam184):
                            enumParam2 = enumParam184;
                        case Aspect(enumParam185):
                            enumParam2 = enumParam185;
                        case BossRushStatueUnlock(enumParam186):
                            enumParam2 = enumParam186;
                    }
                    item._itemData = dataItem2.byId.get(enumParam2);
                }
                tHardy2.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item._itemData.props.power2, tier2) * (1.0 + item.getDamageBonus()), null);
                tHardy3 = this.tHardy;
                this.tHardy.bump((tHardy3 == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (tHardy3.cx + tHardy3.xr) * 24.0 ? -1 : 1)) * 1.0, -0.2, null);
            } else {
                itemKind4 = item.kind;
                switch (itemKind4) {
                    case Weapon(enumParam187):
                        enumParam2 = enumParam187;
                    case Active(enumParam188):
                        enumParam2 = enumParam188;
                    case Talisman(enumParam189):
                        enumParam2 = enumParam189;
                    case BagItem(enumParam190):
                        enumParam2 = enumParam190;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam191):
                        enumParam2 = enumParam191;
                    case PreciousLoot(enumParam192):
                        enumParam2 = enumParam192;
                    case Meta(enumParam193):
                        enumParam2 = enumParam193;
                    case Perk(enumParam194):
                        enumParam2 = enumParam194;
                    case Skin(enumParam195):
                        enumParam2 = enumParam195;
                    case Head(enumParam196):
                        enumParam2 = enumParam196;
                    case Aspect(enumParam197):
                        enumParam2 = enumParam197;
                    case BossRushStatueUnlock(enumParam198):
                        enumParam2 = enumParam198;
                }
                if (enumParam2 == "BubbleShieldPower") {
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
