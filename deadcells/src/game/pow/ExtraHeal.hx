// This file has been completely decompiled.
package pow;

import tool.skill.OldSkill;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class ExtraHeal extends Power {
    public var cooldownToSet: Float;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var cdInst: tool.Cooldown.ToolCdInst;
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        (cast this.owner : en.Hero).lockControlsS(d + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, d * this.cd.baseFps, false);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam119):
                        enumParam = enumParam119;
                    case Active(enumParam120):
                        enumParam = enumParam120;
                    case Talisman(enumParam121):
                        enumParam = enumParam121;
                    case BagItem(enumParam122):
                        enumParam = enumParam122;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam123):
                        enumParam = enumParam123;
                    case PreciousLoot(enumParam124):
                        enumParam = enumParam124;
                    case Meta(enumParam125):
                        enumParam = enumParam125;
                    case Perk(enumParam126):
                        enumParam = enumParam126;
                    case Skin(enumParam127):
                        enumParam = enumParam127;
                    case Head(enumParam128):
                        enumParam = enumParam128;
                    case Aspect(enumParam129):
                        enumParam = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        enumParam = enumParam130;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        super.setDurationS(d + super.getModifiedDuration(cast(itemData.props.duration, Float)));
        var oldSkill: OldSkill = (cast this.owner : en.Hero).activeSkillsManager.getOldSkill(i);
        this.cooldownToSet = oldSkill.framesToSec(oldSkill.coolDownF);
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/active/active_dmgup.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this.get_hudSkill().hideIcon();
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var inventory: tool.Inventory;
            inventory = owner.inventory;
            if (owner.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).startCooldownForItem(this.item, this.cooldownToSet);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var c: Int = 1109865;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam318):
                            enumParam = enumParam318;
                        case Active(enumParam319):
                            enumParam = enumParam319;
                        case Talisman(enumParam320):
                            enumParam = enumParam320;
                        case BagItem(enumParam321):
                            enumParam = enumParam321;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam322):
                            enumParam = enumParam322;
                        case PreciousLoot(enumParam323):
                            enumParam = enumParam323;
                        case Meta(enumParam324):
                            enumParam = enumParam324;
                        case Perk(enumParam325):
                            enumParam = enumParam325;
                        case Skin(enumParam326):
                            enumParam = enumParam326;
                        case Head(enumParam327):
                            enumParam = enumParam327;
                        case Aspect(enumParam328):
                            enumParam = enumParam328;
                        case BossRushStatueUnlock(enumParam329):
                            enumParam = enumParam329;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var duration: Float = super.getModifiedDuration(cast(itemData.props.duration, Float));
            var tier: Int = this.owner.getRelevantTierFor(this.item);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam330):
                            enumParam = enumParam330;
                        case Active(enumParam331):
                            enumParam = enumParam331;
                        case Talisman(enumParam332):
                            enumParam = enumParam332;
                        case BagItem(enumParam333):
                            enumParam = enumParam333;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam334):
                            enumParam = enumParam334;
                        case PreciousLoot(enumParam335):
                            enumParam = enumParam335;
                        case Meta(enumParam336):
                            enumParam = enumParam336;
                        case Perk(enumParam337):
                            enumParam = enumParam337;
                        case Skin(enumParam338):
                            enumParam = enumParam338;
                        case Head(enumParam339):
                            enumParam = enumParam339;
                        case Aspect(enumParam340):
                            enumParam = enumParam340;
                        case BossRushStatueUnlock(enumParam341):
                            enumParam = enumParam341;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            var propsPrct: Null<Float> = itemData2.props.prct;
            var propsPrct2: Float;
            if (propsPrct == null) {
                propsPrct2 = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(propsPrct);
                switch (typeof) {
                    case TInt, TFloat:
                        propsPrct2 = cast(propsPrct, Float);
                    case TBool:
                        propsPrct2 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var27):
                        if (var27 != hl.types.ArrayBase) {
                            if (var27 != String) {
                                propsPrct2 = 0.0;
                            } else {
                                var propsPrct3: String = (propsPrct == null ? null : Std.string(propsPrct));
                                enumParam = propsPrct3.substr(1, 999);
                                propsPrct2 = cast(Std.parseInt("0x" + enumParam), Int);
                            }
                        } else {
                            var propsPrct4: Array<Float>;
                            propsPrct4 = cast cast propsPrct;
                            if (propsPrct4.length == 1) {
                                propsPrct2 = propsPrct4[0];
                            } else {
                                propsPrct2 = (propsPrct4[0] + propsPrct4[1]) * 0.5;
                            }
                        }
                    default:
                        propsPrct2 = 0.0;
                }
            }
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam342):
                            enumParam = enumParam342;
                        case Active(enumParam343):
                            enumParam = enumParam343;
                        case Talisman(enumParam344):
                            enumParam = enumParam344;
                        case BagItem(enumParam345):
                            enumParam = enumParam345;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam346):
                            enumParam = enumParam346;
                        case PreciousLoot(enumParam347):
                            enumParam = enumParam347;
                        case Meta(enumParam348):
                            enumParam = enumParam348;
                        case Perk(enumParam349):
                            enumParam = enumParam349;
                        case Skin(enumParam350):
                            enumParam = enumParam350;
                        case Head(enumParam351):
                            enumParam = enumParam351;
                        case Aspect(enumParam352):
                            enumParam = enumParam352;
                        case BossRushStatueUnlock(enumParam353):
                            enumParam = enumParam353;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            var scale: Float = propsPrct2 + cast(itemData3.commonProps.customScaling, Float) * (tier - 1);
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item6.kind;
                    switch (kind5) {
                        case Weapon(enumParam354):
                            enumParam = enumParam354;
                        case Active(enumParam355):
                            enumParam = enumParam355;
                        case Talisman(enumParam356):
                            enumParam = enumParam356;
                        case BagItem(enumParam357):
                            enumParam = enumParam357;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam358):
                            enumParam = enumParam358;
                        case PreciousLoot(enumParam359):
                            enumParam = enumParam359;
                        case Meta(enumParam360):
                            enumParam = enumParam360;
                        case Perk(enumParam361):
                            enumParam = enumParam361;
                        case Skin(enumParam362):
                            enumParam = enumParam362;
                        case Head(enumParam363):
                            enumParam = enumParam363;
                        case Aspect(enumParam364):
                            enumParam = enumParam364;
                        case BossRushStatueUnlock(enumParam365):
                            enumParam = enumParam365;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
            }
            var commonPropsScaledValueCap: Float = cast(itemData4.commonProps.scaledValueCap, Float);
            var commonPropsScaledValueCap2: Float;
            if (scale < 0.0) {
                commonPropsScaledValueCap2 = 0.0;
            } else {
                if (commonPropsScaledValueCap < scale) {
                    commonPropsScaledValueCap2 = commonPropsScaledValueCap;
                } else {
                    commonPropsScaledValueCap2 = scale;
                }
            }
            scale = commonPropsScaledValueCap2;
            var missingLife: Int = this.owner.maxLife - this.owner.life;
            this.owner.setAffectS(125, duration, missingLife * scale, null);
            var owner3: Entity = this.owner;
            var itemData5: Rows.ItemRow2;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind6: tool.InventItemKind;
                    kind6 = item7.kind;
                    switch (kind6) {
                        case Weapon(enumParam366):
                            enumParam = enumParam366;
                        case Active(enumParam367):
                            enumParam = enumParam367;
                        case Talisman(enumParam368):
                            enumParam = enumParam368;
                        case BagItem(enumParam369):
                            enumParam = enumParam369;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam370):
                            enumParam = enumParam370;
                        case PreciousLoot(enumParam371):
                            enumParam = enumParam371;
                        case Meta(enumParam372):
                            enumParam = enumParam372;
                        case Perk(enumParam373):
                            enumParam = enumParam373;
                        case Skin(enumParam374):
                            enumParam = enumParam374;
                        case Head(enumParam375):
                            enumParam = enumParam375;
                        case Aspect(enumParam376):
                            enumParam = enumParam376;
                        case BossRushStatueUnlock(enumParam377):
                            enumParam = enumParam377;
                    }
                    item7._itemData = dataItem5.byId.get(enumParam);
                }
                itemData5 = (cast item7._itemData);
            }
            owner3.setAffectS(120, duration, itemData5.props.prct2, null);
            this.owner.setAffectS(77, duration);
            var owner4: Entity = this.owner;
            var itemData6: Rows.ItemRow2;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind7: tool.InventItemKind;
                    kind7 = item8.kind;
                    switch (kind7) {
                        case Weapon(enumParam378):
                            enumParam = enumParam378;
                        case Active(enumParam379):
                            enumParam = enumParam379;
                        case Talisman(enumParam380):
                            enumParam = enumParam380;
                        case BagItem(enumParam381):
                            enumParam = enumParam381;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam382):
                            enumParam = enumParam382;
                        case PreciousLoot(enumParam383):
                            enumParam = enumParam383;
                        case Meta(enumParam384):
                            enumParam = enumParam384;
                        case Perk(enumParam385):
                            enumParam = enumParam385;
                        case Skin(enumParam386):
                            enumParam = enumParam386;
                        case Head(enumParam387):
                            enumParam = enumParam387;
                        case Aspect(enumParam388):
                            enumParam = enumParam388;
                        case BossRushStatueUnlock(enumParam389):
                            enumParam = enumParam389;
                    }
                    item8._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            owner4.setAffectS(28, cast(itemData6.props.duration2, Float));
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
                }
            }
            (cast this.owner : en.Hero).setHeadMode(tool.HeadMode.Electric(c, c), duration, null);
            this.owner._level.fx.customMask(c, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner5: Entity = this.owner;
            var owner2: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner5.cx + owner5.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, c, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), c, null, null);
            this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        }
    }
}
