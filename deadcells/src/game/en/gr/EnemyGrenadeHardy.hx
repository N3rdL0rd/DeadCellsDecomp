// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.SpriteLib;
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
        var tHardy3: Entity;
        var atk: tool.atk.AttackData;
        var hero: en.Hero = pr.Game.ME.hero;
        this.tHardy.finishedLaunchAt(this.cx, this.cy, false, null);
        if (hero != null) {
            var itemData: Rows.ItemRow2 = (cast item.getItemData());
            flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && item.hasTag("Shield");
        } else {
            flag = false;
        }
        if (flag) {
            tool.atk.AttackUtils.createFromMobAndHit(this.tHardy, this.skillInf.power, null, hero);
        } else {
            enumParam = item.getKindId();
            var enumParam2: String = "ParryBlade";
            if (enumParam == "ParryBlade") {
                var tier: Int = hero.getRelevantTierFor(item);
                tHardy2 = this.tHardy;
                tHardy2.setAffectS(104, 0.66, Const.scaleHeroValueToTier(item.getItemData().props.power2, tier) * (1.0 + item.getDamageBonus()), null);
                tHardy3 = this.tHardy;
                this.tHardy.bump((tHardy3 == null ? hero.dir : ((hero.cx + hero.xr) * 24.0 > (tHardy3.cx + tHardy3.xr) * 24.0 ? -1 : 1)) * 1.0, -0.2, null);
            } else {
                if (item.getKindId() == "BubbleShieldPower") {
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
