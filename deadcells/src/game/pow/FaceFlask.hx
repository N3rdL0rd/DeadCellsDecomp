// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class FaceFlask extends Power {
    public function new(o: Entity, i: tool.InventItem) {
        var var7;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        super(o, i);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam38):
                        var13 = enumParam38;
                    case Active(enumParam39):
                        var13 = enumParam39;
                    case Talisman(enumParam40):
                        var13 = enumParam40;
                    case BagItem(enumParam41):
                        var13 = enumParam41;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam42):
                        var13 = enumParam42;
                    case PreciousLoot(enumParam43):
                        var13 = enumParam43;
                    case Meta(enumParam44):
                        var13 = enumParam44;
                    case Perk(enumParam45):
                        var13 = enumParam45;
                    case Skin(enumParam46):
                        var13 = enumParam46;
                    case Head(enumParam47):
                        var13 = enumParam47;
                    case Aspect(enumParam48):
                        var13 = enumParam48;
                    case BossRushStatueUnlock(enumParam49):
                        var13 = enumParam49;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        owner2.setAffectS(63, cast(var7.props.duration, Float));
        this.startPrepare();
    }

    public function startPrepare(): Void {
        var var3: Rows.ItemRow2;
        var var9: String;
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam158):
                        var9 = enumParam158;
                    case Active(enumParam159):
                        var9 = enumParam159;
                    case Talisman(enumParam160):
                        var9 = enumParam160;
                    case BagItem(enumParam161):
                        var9 = enumParam161;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam162):
                        var9 = enumParam162;
                    case PreciousLoot(enumParam163):
                        var9 = enumParam163;
                    case Meta(enumParam164):
                        var9 = enumParam164;
                    case Perk(enumParam165):
                        var9 = enumParam165;
                    case Skin(enumParam166):
                        var9 = enumParam166;
                    case Head(enumParam167):
                        var9 = enumParam167;
                    case Aspect(enumParam168):
                        var9 = enumParam168;
                    case BossRushStatueUnlock(enumParam169):
                        var9 = enumParam169;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = (cast item3._itemData);
        }
        super.setDurationS(cast(var3.props.duration, Float) + 0.1);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var var18: Rows.ItemRow2;
        if (this.item == null) {
            var18 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam170):
                        var9 = enumParam170;
                    case Active(enumParam171):
                        var9 = enumParam171;
                    case Talisman(enumParam172):
                        var9 = enumParam172;
                    case BagItem(enumParam173):
                        var9 = enumParam173;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam174):
                        var9 = enumParam174;
                    case PreciousLoot(enumParam175):
                        var9 = enumParam175;
                    case Meta(enumParam176):
                        var9 = enumParam176;
                    case Perk(enumParam177):
                        var9 = enumParam177;
                    case Skin(enumParam178):
                        var9 = enumParam178;
                    case Head(enumParam179):
                        var9 = enumParam179;
                    case Aspect(enumParam180):
                        var9 = enumParam180;
                    case BossRushStatueUnlock(enumParam181):
                        var9 = enumParam181;
                }
                item4._itemData = dataItem2.byId.get(var9);
            }
            var18 = (cast item4._itemData);
        }
        owner2.lockControlsS(cast(var18.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var22: Rows.ItemRow2;
        if (this.item == null) {
            var22 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam182):
                        var9 = enumParam182;
                    case Active(enumParam183):
                        var9 = enumParam183;
                    case Talisman(enumParam184):
                        var9 = enumParam184;
                    case BagItem(enumParam185):
                        var9 = enumParam185;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam186):
                        var9 = enumParam186;
                    case PreciousLoot(enumParam187):
                        var9 = enumParam187;
                    case Meta(enumParam188):
                        var9 = enumParam188;
                    case Perk(enumParam189):
                        var9 = enumParam189;
                    case Skin(enumParam190):
                        var9 = enumParam190;
                    case Head(enumParam191):
                        var9 = enumParam191;
                    case Aspect(enumParam192):
                        var9 = enumParam192;
                    case BossRushStatueUnlock(enumParam193):
                        var9 = enumParam193;
                }
                item5._itemData = dataItem3.byId.get(var9);
            }
            var22 = (cast item5._itemData);
        }
        var var107: Float = Math.ffloor(cast(var22.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2017460224);
        if (get2 == null || !(var107 < get2.frames)) {
            if (var107 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var107;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(-2017460224, var107);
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
        var var128: Rows.ItemRow2;
        if (this.item == null) {
            var128 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item6.kind;
                switch (kind5) {
                    case Weapon(enumParam194):
                        var9 = enumParam194;
                    case Active(enumParam195):
                        var9 = enumParam195;
                    case Talisman(enumParam196):
                        var9 = enumParam196;
                    case BagItem(enumParam197):
                        var9 = enumParam197;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam198):
                        var9 = enumParam198;
                    case PreciousLoot(enumParam199):
                        var9 = enumParam199;
                    case Meta(enumParam200):
                        var9 = enumParam200;
                    case Perk(enumParam201):
                        var9 = enumParam201;
                    case Skin(enumParam202):
                        var9 = enumParam202;
                    case Head(enumParam203):
                        var9 = enumParam203;
                    case Aspect(enumParam204):
                        var9 = enumParam204;
                    case BossRushStatueUnlock(enumParam205):
                        var9 = enumParam205;
                }
                item6._itemData = dataItem4.byId.get(var9);
            }
            var128 = (cast item6._itemData);
        }
        owner3.setGlowColor(cast(var128.props.color, Int), null, null, null);
    }

    public function playFlaskEffect(): Void {
        var owner2: Entity = this.owner;
        var var4: Rows.ItemRow2;
        var var10: String;
        if (this.item == null) {
            var4 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam254):
                        var10 = enumParam254;
                    case Active(enumParam255):
                        var10 = enumParam255;
                    case Talisman(enumParam256):
                        var10 = enumParam256;
                    case BagItem(enumParam257):
                        var10 = enumParam257;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam258):
                        var10 = enumParam258;
                    case PreciousLoot(enumParam259):
                        var10 = enumParam259;
                    case Meta(enumParam260):
                        var10 = enumParam260;
                    case Perk(enumParam261):
                        var10 = enumParam261;
                    case Skin(enumParam262):
                        var10 = enumParam262;
                    case Head(enumParam263):
                        var10 = enumParam263;
                    case Aspect(enumParam264):
                        var10 = enumParam264;
                    case BossRushStatueUnlock(enumParam265):
                        var10 = enumParam265;
                }
                item3._itemData = dataItem.byId.get(var10);
            }
            var4 = (cast item3._itemData);
        }
        var flaskSelfAttack: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner2, var4.props.power, 1);
        var var17: Rows.ItemRow2;
        if (this.item == null) {
            var17 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam266):
                        var10 = enumParam266;
                    case Active(enumParam267):
                        var10 = enumParam267;
                    case Talisman(enumParam268):
                        var10 = enumParam268;
                    case BagItem(enumParam269):
                        var10 = enumParam269;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam270):
                        var10 = enumParam270;
                    case PreciousLoot(enumParam271):
                        var10 = enumParam271;
                    case Meta(enumParam272):
                        var10 = enumParam272;
                    case Perk(enumParam273):
                        var10 = enumParam273;
                    case Skin(enumParam274):
                        var10 = enumParam274;
                    case Head(enumParam275):
                        var10 = enumParam275;
                    case Aspect(enumParam276):
                        var10 = enumParam276;
                    case BossRushStatueUnlock(enumParam277):
                        var10 = enumParam277;
                }
                item4._itemData = dataItem2.byId.get(var10);
            }
            var17 = (cast item4._itemData);
        }
        if (!cast(var17.props.triggerOnHit, Bool)) {
            flaskSelfAttack.addTag(11);
        }
        flaskSelfAttack.addTag(4);
        flaskSelfAttack.addTag(7);
        flaskSelfAttack.addTag(16);
        flaskSelfAttack.addTag(9);
        flaskSelfAttack.addTag(10);
        flaskSelfAttack.addTag(27);
        var life2: Int = (cast this.owner : en.Hero).life;
        var var21: Rows.ItemRow2;
        if (this.item == null) {
            var21 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam278):
                        var10 = enumParam278;
                    case Active(enumParam279):
                        var10 = enumParam279;
                    case Talisman(enumParam280):
                        var10 = enumParam280;
                    case BagItem(enumParam281):
                        var10 = enumParam281;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam282):
                        var10 = enumParam282;
                    case PreciousLoot(enumParam283):
                        var10 = enumParam283;
                    case Meta(enumParam284):
                        var10 = enumParam284;
                    case Perk(enumParam285):
                        var10 = enumParam285;
                    case Skin(enumParam286):
                        var10 = enumParam286;
                    case Head(enumParam287):
                        var10 = enumParam287;
                    case Aspect(enumParam288):
                        var10 = enumParam288;
                    case BossRushStatueUnlock(enumParam289):
                        var10 = enumParam289;
                }
                item5._itemData = dataItem3.byId.get(var10);
            }
            var21 = (cast item5._itemData);
        }
        if (life2 - (cast(var21.props.power, Int) : Int) <= 0 && !this.owner._level.game.user.itemMeta.hasRevealedItem("Blasphemous") && !this.owner._level.game.hero.hasBlueprint("Blasphemous")) {
            this.owner._level.game.user.itemMeta.unlockItem("Blasphemous");
            (cast this.owner : en.Hero).setLifeAndRally(1, 1);
            this.owner._level.game.log.blueprint("Blasphemous", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.7, 0.7, 0.4);
            Boot.ME.slowMo(1.0, 0.4, true, null);
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var owner3: en.Hero = (cast this.owner : en.Hero);
            this.owner._level.fx.dust((owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 48.0, 60, 16711680);
            var var41: Null<Float> = 0.2;
            var var42: Null<Float> = cast 1;
            if (var42 == null) {
                var42 = 0.1;
            }
            if (var41 == null) {
                var41 = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(var41, Float), 0.04, cast(var42, Float), cast(var42, Float) * 1.5, null);
            this.owner._level.fx.globalShield((cast this.owner : en.Hero), 16711680, 5.0, false, null);
        } else {
            this.owner._level.viewport.shakeS(0.2, 0.7, 0.4);
            tool.atk.AttackUtils.hit(flaskSelfAttack, this.owner);
        }
        if (this.item.hasAffix("MegaShield")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("MegaShield");
            (cast this.owner : en.Hero).setAffectS(125, cast(inf.props.duration, Float), (cast this.owner : en.Hero).maxLife * cast(inf.props.prct, Float), null);
        }
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_flask_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var owner5: en.Hero = (cast this.owner : en.Hero);
        var owner6: en.Hero = (cast this.owner : en.Hero);
        lAudio2.playEventAt(loadCache2, (owner5.cx + owner5.xr) * 24.0, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare") {
            this.playFlaskEffect();
        }
    }
}
