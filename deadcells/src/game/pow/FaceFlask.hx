// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class FaceFlask extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        super(o, i);
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        owner.setAffectS(63, cast(itemData.props.duration, Float));
        this.startPrepare();
    }

    public function startPrepare(): Void {
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        super.setDurationS(cast(itemData.props.duration, Float) + 0.1);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        owner2.lockControlsS(cast(itemData2.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        var frames: Float = Math.ffloor(cast(itemData3.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2017460224);
        if (get2 == null || !(frames < get2.frames)) {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(-2017460224, frames);
                    cd2.fastCheck.set(-2017460224, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (cast this.owner : en.Hero).spr.get_anim().play("AtkBlasphemousFlaskA", null, null).onEnd(function() {
        var arg0Owner: en.Hero = (cast this.owner : en.Hero);
        var arg0Owner2: en.Hero = (cast this.owner : en.Hero);
        this.owner._level.fx.playAnimOld("fxBlasphemousFlask", (arg0Owner.cx + arg0Owner.xr) * 24.0, (arg0Owner2.cy + arg0Owner2.yr) * 24.0, (cast this.owner : en.Hero).dir, null, null, null);
        (cast this.owner : en.Hero).spr.get_anim().play("AtkBlasphemousFlaskB", null, null);
    });
        var owner3: en.Hero = (cast this.owner : en.Hero);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        owner3.setGlowColor(cast(itemData4.props.color, Int), null, null, null);
    }

    public function playFlaskEffect(): Void {
        var owner2: Entity = this.owner;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        var flaskSelfAttack: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner2, itemData.props.power, 1);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        if (!cast(itemData2.props.triggerOnHit, Bool)) {
            flaskSelfAttack.addTag(11);
        }
        flaskSelfAttack.addTag(4);
        flaskSelfAttack.addTag(7);
        flaskSelfAttack.addTag(16);
        flaskSelfAttack.addTag(9);
        flaskSelfAttack.addTag(10);
        flaskSelfAttack.addTag(27);
        var life: Int = (cast this.owner : en.Hero).life;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        if (life - (cast(itemData3.props.power, Int) : Int) <= 0 && !this.owner._level.game.user.itemMeta.hasRevealedItem("Blasphemous") && !this.owner._level.game.hero.hasBlueprint("Blasphemous")) {
            this.owner._level.game.user.itemMeta.unlockItem("Blasphemous");
            (cast this.owner : en.Hero).setLifeAndRally(1, 1);
            this.owner._level.game.log.blueprint("Blasphemous", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.7, 0.7, 0.4);
            Boot.ME.slowMo(1.0, 0.4, true, null);
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var owner3: en.Hero = (cast this.owner : en.Hero);
            this.owner._level.fx.dust((owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 48.0, 60, 16711680);
            var value: Null<Float> = 0.2;
            var value2: Null<Float> = cast 1;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            this.owner._level.fx.globalShield((cast this.owner : en.Hero), 16711680, 5.0, false, null);
        } else {
            this.owner._level.viewport.shakeS(0.2, 0.7, 0.4);
            tool.atk.AttackUtils.hit(flaskSelfAttack, this.owner);
        }
        if (this.item.hasAffix("MegaShield")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("MegaShield");
            (cast this.owner : en.Hero).setAffectS(125, cast(inf.props.duration, Float), (cast this.owner : en.Hero).maxLife * cast(inf.props.prct, Float), null);
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_flask_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner5: en.Hero = (cast this.owner : en.Hero);
        var owner6: en.Hero = (cast this.owner : en.Hero);
        lAudio.playEventAt(loadCache, (owner5.cx + owner5.xr) * 24.0, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare") {
            this.playFlaskEffect();
        }
    }
}
