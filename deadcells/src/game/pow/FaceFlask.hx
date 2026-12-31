// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class FaceFlask extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super(o, i);
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam38):
                        enumParam = enumParam38;
                    case Active(enumParam39):
                        enumParam = enumParam39;
                    case Talisman(enumParam40):
                        enumParam = enumParam40;
                    case BagItem(enumParam41):
                        enumParam = enumParam41;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam42):
                        enumParam = enumParam42;
                    case PreciousLoot(enumParam43):
                        enumParam = enumParam43;
                    case Meta(enumParam44):
                        enumParam = enumParam44;
                    case Perk(enumParam45):
                        enumParam = enumParam45;
                    case Skin(enumParam46):
                        enumParam = enumParam46;
                    case Head(enumParam47):
                        enumParam = enumParam47;
                    case Aspect(enumParam48):
                        enumParam = enumParam48;
                    case BossRushStatueUnlock(enumParam49):
                        enumParam = enumParam49;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        owner.setAffectS(63, cast(itemData.props.duration, Float));
        this.startPrepare();
    }

    public function startPrepare(): Void {
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam158):
                        enumParam = enumParam158;
                    case Active(enumParam159):
                        enumParam = enumParam159;
                    case Talisman(enumParam160):
                        enumParam = enumParam160;
                    case BagItem(enumParam161):
                        enumParam = enumParam161;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam162):
                        enumParam = enumParam162;
                    case PreciousLoot(enumParam163):
                        enumParam = enumParam163;
                    case Meta(enumParam164):
                        enumParam = enumParam164;
                    case Perk(enumParam165):
                        enumParam = enumParam165;
                    case Skin(enumParam166):
                        enumParam = enumParam166;
                    case Head(enumParam167):
                        enumParam = enumParam167;
                    case Aspect(enumParam168):
                        enumParam = enumParam168;
                    case BossRushStatueUnlock(enumParam169):
                        enumParam = enumParam169;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        super.setDurationS(cast(itemData.props.duration, Float) + 0.1);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam170):
                        enumParam = enumParam170;
                    case Active(enumParam171):
                        enumParam = enumParam171;
                    case Talisman(enumParam172):
                        enumParam = enumParam172;
                    case BagItem(enumParam173):
                        enumParam = enumParam173;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam174):
                        enumParam = enumParam174;
                    case PreciousLoot(enumParam175):
                        enumParam = enumParam175;
                    case Meta(enumParam176):
                        enumParam = enumParam176;
                    case Perk(enumParam177):
                        enumParam = enumParam177;
                    case Skin(enumParam178):
                        enumParam = enumParam178;
                    case Head(enumParam179):
                        enumParam = enumParam179;
                    case Aspect(enumParam180):
                        enumParam = enumParam180;
                    case BossRushStatueUnlock(enumParam181):
                        enumParam = enumParam181;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        owner2.lockControlsS(cast(itemData2.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam182):
                        enumParam = enumParam182;
                    case Active(enumParam183):
                        enumParam = enumParam183;
                    case Talisman(enumParam184):
                        enumParam = enumParam184;
                    case BagItem(enumParam185):
                        enumParam = enumParam185;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam186):
                        enumParam = enumParam186;
                    case PreciousLoot(enumParam187):
                        enumParam = enumParam187;
                    case Meta(enumParam188):
                        enumParam = enumParam188;
                    case Perk(enumParam189):
                        enumParam = enumParam189;
                    case Skin(enumParam190):
                        enumParam = enumParam190;
                    case Head(enumParam191):
                        enumParam = enumParam191;
                    case Aspect(enumParam192):
                        enumParam = enumParam192;
                    case BossRushStatueUnlock(enumParam193):
                        enumParam = enumParam193;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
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
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam194):
                        enumParam = enumParam194;
                    case Active(enumParam195):
                        enumParam = enumParam195;
                    case Talisman(enumParam196):
                        enumParam = enumParam196;
                    case BagItem(enumParam197):
                        enumParam = enumParam197;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam198):
                        enumParam = enumParam198;
                    case PreciousLoot(enumParam199):
                        enumParam = enumParam199;
                    case Meta(enumParam200):
                        enumParam = enumParam200;
                    case Perk(enumParam201):
                        enumParam = enumParam201;
                    case Skin(enumParam202):
                        enumParam = enumParam202;
                    case Head(enumParam203):
                        enumParam = enumParam203;
                    case Aspect(enumParam204):
                        enumParam = enumParam204;
                    case BossRushStatueUnlock(enumParam205):
                        enumParam = enumParam205;
                }
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
        }
        owner3.setGlowColor(cast(itemData4.props.color, Int), null, null, null);
    }

    public function playFlaskEffect(): Void {
        var owner2: Entity = this.owner;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam254):
                        enumParam = enumParam254;
                    case Active(enumParam255):
                        enumParam = enumParam255;
                    case Talisman(enumParam256):
                        enumParam = enumParam256;
                    case BagItem(enumParam257):
                        enumParam = enumParam257;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam258):
                        enumParam = enumParam258;
                    case PreciousLoot(enumParam259):
                        enumParam = enumParam259;
                    case Meta(enumParam260):
                        enumParam = enumParam260;
                    case Perk(enumParam261):
                        enumParam = enumParam261;
                    case Skin(enumParam262):
                        enumParam = enumParam262;
                    case Head(enumParam263):
                        enumParam = enumParam263;
                    case Aspect(enumParam264):
                        enumParam = enumParam264;
                    case BossRushStatueUnlock(enumParam265):
                        enumParam = enumParam265;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var flaskSelfAttack: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner2, itemData.props.power, 1);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam266):
                        enumParam = enumParam266;
                    case Active(enumParam267):
                        enumParam = enumParam267;
                    case Talisman(enumParam268):
                        enumParam = enumParam268;
                    case BagItem(enumParam269):
                        enumParam = enumParam269;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam270):
                        enumParam = enumParam270;
                    case PreciousLoot(enumParam271):
                        enumParam = enumParam271;
                    case Meta(enumParam272):
                        enumParam = enumParam272;
                    case Perk(enumParam273):
                        enumParam = enumParam273;
                    case Skin(enumParam274):
                        enumParam = enumParam274;
                    case Head(enumParam275):
                        enumParam = enumParam275;
                    case Aspect(enumParam276):
                        enumParam = enumParam276;
                    case BossRushStatueUnlock(enumParam277):
                        enumParam = enumParam277;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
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
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam278):
                        enumParam = enumParam278;
                    case Active(enumParam279):
                        enumParam = enumParam279;
                    case Talisman(enumParam280):
                        enumParam = enumParam280;
                    case BagItem(enumParam281):
                        enumParam = enumParam281;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam282):
                        enumParam = enumParam282;
                    case PreciousLoot(enumParam283):
                        enumParam = enumParam283;
                    case Meta(enumParam284):
                        enumParam = enumParam284;
                    case Perk(enumParam285):
                        enumParam = enumParam285;
                    case Skin(enumParam286):
                        enumParam = enumParam286;
                    case Head(enumParam287):
                        enumParam = enumParam287;
                    case Aspect(enumParam288):
                        enumParam = enumParam288;
                    case BossRushStatueUnlock(enumParam289):
                        enumParam = enumParam289;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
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
