// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class DamageBuff extends Power {
    @:s public var color: Int = 8859647;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        super.setDurationS(d + super.getModifiedDuration(cast(itemData.props.duration, Float)));
        (cast this.owner : en.Hero).lockControlsS(d + 0.03);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, d * this.cd.baseFps, false);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            var duration: Float = super.getModifiedDuration(cast(itemData.props.duration, Float));
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            var dmgPrct: Float = cast(itemData2.props.prct2, Float) * (1.0 + this.item.getDamageBonus());
            this.owner.setAffectS(95, duration, dmgPrct, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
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
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this.owner._level.fx.customMask(this.color, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
            var value: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                flag = true;
            } else {
                var value2: Float;
                cd2._setF(423624704, value, false);
                flag = false;
            }
            if (!flag) {
                this.owner._level.fx.superPower(this.owner, 9726645);
            }
        }
    }
}
