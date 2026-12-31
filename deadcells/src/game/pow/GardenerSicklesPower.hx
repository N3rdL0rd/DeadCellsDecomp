// This file has been completely decompiled.
package pow;

import ui.HUD;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class GardenerSicklesPower extends Power {
    @:s public var leftSickle: en.bu.GardenerSickleBullet;
    @:s public var rightSickle: en.bu.GardenerSickleBullet;
    @:s public var leftSickle2: en.bu.GardenerSickleBullet;
    @:s public var rightSickle2: en.bu.GardenerSickleBullet;
    public var delayer: Delayer;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        this.delayer = new Delayer(60.0);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        var castTime: Null<Float> = itemData.props.castTime;
        this.owner.spr.get_anim().play("smokeBombAtk", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var speed: Float = this.owner.spr.get_anim().getDurationS(60.0) / cast(castTime, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
        this.owner.setAffectS(5, cast(castTime, Float));
        this.owner.setAffectS(4, cast(castTime, Float));
        (cast this.owner : en.Hero).lockControlsS(cast(castTime, Float));
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-2000683008, cast(castTime, Float) * this.cd.baseFps, false);
        super.setDurationS(99999.0);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_sickle_use.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        HUD.ME.setSkillFade(this.item, true);
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!pr.Game.ME.hasCinematic()) {
            (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        }
        HUD.ME.setSkillFade(this.item, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "cast") {
            this.finishCast();
        }
    }

    public function throwSickle(dir: Int): en.bu.GardenerSickleBullet {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = (cast item4.getItemData());
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, itemData.props.power);
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float = Math.PI * 0.5 + dir * Math.PI * 0.25;
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData2 = (cast item5.getItemData());
        }
        var b: en.bu.GardenerSickleBullet = new en.bu.GardenerSickleBullet(owner3, atk, ang, cast(itemData2.props.bonus, Float), dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = true;
        b.maxDist = 2399976.0;
        var bCd: tool.Cooldown = b.cd;
        var bCd2: tool.Cooldown = b.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData3 = (cast item6.getItemData());
        }
        bCd._setF(-1998585856, cast(itemData3.props.lock, Float) * bCd2.baseFps, false);
        return b;
    }

    public function finishCast(): Void {
        this.leftSickle = this.throwSickle(-1);
        this.rightSickle = this.throwSickle(1);
        this.leftSickle.setOtherSickle(this.rightSickle);
        this.rightSickle.setOtherSickle(this.leftSickle);
        if (this.item.hasAffix("DoubleBullets")) {
            this.delayer.addS(null, function() {
        this.leftSickle2 = this.throwSickle(-1);
        this.rightSickle2 = this.throwSickle(1);
        this.leftSickle2.setOtherSickle(this.rightSickle2);
        this.rightSickle2.setOtherSickle(this.leftSickle2);
    }, 0.15);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null) {
            this.delayer.update(this.owner._level.tmod);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd != null && this.cd.fastCheck.exists(-2000683008)) {
            return;
        }
        if ((this.leftSickle == null || this.leftSickle.destroyed) && (this.rightSickle == null || this.rightSickle.destroyed) && (this.leftSickle2 == null || this.leftSickle2.destroyed) && (this.rightSickle2 == null || this.rightSickle2.destroyed) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }
}
