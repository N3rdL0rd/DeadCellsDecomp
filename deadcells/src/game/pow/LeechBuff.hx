// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class LeechBuff extends PassivePower {
    @:s public var color: Int = 11281982;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function doActive(): Void {
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("casting", d * this.cd.baseFps, false);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_dmgup, null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var itemData: Rows.ItemRow2;
        var item3: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item4: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var item6: tool.InventItem;
        var prctOfLifeToReduce: Float;
        var newLife: Int;
        var itemData5: Rows.ItemRow2;
        var item7: tool.InventItem;
        var itemData6: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData7: Rows.ItemRow2;
        var item9: tool.InventItem;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var itemData8: Rows.ItemRow2;
        var item10: tool.InventItem;
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            if (this.item == null) {
                itemData = null;
            } else {
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            var propsPrct: Null<Float> = itemData.props.prct;
            if (this.item == null) {
                itemData2 = null;
            } else {
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            var prctOfLifeToReduce2: Float = cast(propsPrct, Float) - cast(itemData2.commonProps.customScaling, Float) * (tier - 1);
            if (this.item == null) {
                itemData3 = null;
            } else {
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
            }
            var commonPropsScaledValueCap: Float = cast(itemData3.commonProps.scaledValueCap, Float);
            if (this.item == null) {
                itemData4 = null;
            } else {
                item6 = this.item;
                itemData4 = (cast item6.getItemData());
            }
            var propsPrct2: Float = cast(itemData4.props.prct, Float);
            if (prctOfLifeToReduce2 < commonPropsScaledValueCap) {
                prctOfLifeToReduce = commonPropsScaledValueCap;
            } else {
                if (propsPrct2 < prctOfLifeToReduce2) {
                    prctOfLifeToReduce = propsPrct2;
                } else {
                    prctOfLifeToReduce = prctOfLifeToReduce2;
                }
            }
            var newLife2: Int = Std.int(this.owner.life - this.owner.maxLife * prctOfLifeToReduce);
            var ownerMaxLife: Int = this.owner.maxLife;
            if (newLife2 < 1) {
                newLife = 1;
            } else {
                if (ownerMaxLife < newLife2) {
                    newLife = ownerMaxLife;
                } else {
                    newLife = newLife2;
                }
            }
            (cast this.owner : en.Hero).setLifeAndRally(newLife, newLife);
            var owner4: Entity = this.owner;
            owner4.customStatuses.remove("affectLeech");
            owner4.refreshIcons();
            owner4.customStatuses.push("affectLeech");
            owner4.refreshIcons();
            var owner5: Entity = this.owner;
            if (this.item == null) {
                itemData5 = null;
            } else {
                item7 = this.item;
                itemData5 = (cast item7.getItemData());
            }
            owner5.setAffectS(28, cast(itemData5.props.duration, Float));
            var owner2: Entity = this.owner;
            if (this.item == null) {
                itemData6 = null;
            } else {
                item8 = this.item;
                itemData6 = (cast item8.getItemData());
            }
            owner2.setAffectS(78, cast(itemData6.props.duration2, Float));
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            if (this.item == null) {
                itemData7 = null;
            } else {
                item9 = this.item;
                itemData7 = (cast item9.getItemData());
            }
            cd2.setF("LeechBuffEnd", cast(itemData7.props.duration2, Float) * cd3.baseFps, false);
            if (this.item.hasAffix("EternalHunger")) {
                cd4 = this.cd;
                cd5 = this.cd;
                if (this.item == null) {
                    itemData8 = null;
                } else {
                    item10 = this.item;
                    itemData8 = (cast item10.getItemData());
                }
                cd4.setF("checkEternalHunger", cast(itemData8.props.duration2, Float) * cd5.baseFps, false);
            }
            Boot.ME.slowMo(1.0, 0.5, null, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
                }
            }
            this.owner._level.fx.customMask(this.color, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner6: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner6.cx + owner6.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, null, null);
        }
    }

    public function onOwnerAttackResultDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (this.cd.has("checkEternalHunger") && this.item.hasAffix("EternalHunger") && target.life <= 0 && Std.is(target, en.Mob) && !(cast target : en.Mob).isTrashMob()) {
            var affInf: Rows.AffixRow = Data.affix.byId.get("EternalHunger");
            this.owner.setAffectS(78, this.owner.getHighestAffectDurationS(78) + cast(affInf.props.duration, Float));
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var toolCdInst: tool.Cooldown.ToolCdInst = (cast this.owner : en.Hero).cd.fastCheck.get(245366784);
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            cd3.setF("LeechBuffEnd", (frames / (cast this.owner : en.Hero).cd.baseFps + cast(affInf.props.duration, Float)) * cd2.baseFps, false);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var toolCdInst2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("checkEternalHunger"));
            var frames2: Float = (toolCdInst2 == null ? 0.0 : toolCdInst2.frames);
            cd4.setF("checkEternalHunger", (frames2 / this.cd.baseFps + cast(affInf.props.duration, Float)) * cd5.baseFps, false);
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, this.color, 192.0, 0.5, 0.3, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, false, null);
        }
    }

    public override function kill(onActive: Bool): Void {
        (cast this.owner : en.Hero).heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
        super.kill(onActive);
    }
}
