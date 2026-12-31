// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;

class Indulgence extends Power {
    public var nbExecute: Int = 1;
    @:s public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam39):
                        enumParam = enumParam39;
                    case Active(enumParam40):
                        enumParam = enumParam40;
                    case Talisman(enumParam41):
                        enumParam = enumParam41;
                    case BagItem(enumParam42):
                        enumParam = enumParam42;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam43):
                        enumParam = enumParam43;
                    case PreciousLoot(enumParam44):
                        enumParam = enumParam44;
                    case Meta(enumParam45):
                        enumParam = enumParam45;
                    case Perk(enumParam46):
                        enumParam = enumParam46;
                    case Skin(enumParam47):
                        enumParam = enumParam47;
                    case Head(enumParam48):
                        enumParam = enumParam48;
                    case Aspect(enumParam49):
                        enumParam = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        enumParam = enumParam50;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = item._itemData;
        }
        owner.setAffectS(63, cast(itemData.props.duration, Float));
        this.start();
    }

    public function start(): Void {
        var curseCounter: Int = (cast this.owner : en.Hero).curseCounter;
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
                    case Weapon(enumParam218):
                        enumParam = enumParam218;
                    case Active(enumParam219):
                        enumParam = enumParam219;
                    case Talisman(enumParam220):
                        enumParam = enumParam220;
                    case BagItem(enumParam221):
                        enumParam = enumParam221;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam222):
                        enumParam = enumParam222;
                    case PreciousLoot(enumParam223):
                        enumParam = enumParam223;
                    case Meta(enumParam224):
                        enumParam = enumParam224;
                    case Perk(enumParam225):
                        enumParam = enumParam225;
                    case Skin(enumParam226):
                        enumParam = enumParam226;
                    case Head(enumParam227):
                        enumParam = enumParam227;
                    case Aspect(enumParam228):
                        enumParam = enumParam228;
                    case BossRushStatueUnlock(enumParam229):
                        enumParam = enumParam229;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var n: Int = 1 + Std.int(curseCounter / cast(itemData.props.bonus, Float));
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
                    case Weapon(enumParam230):
                        enumParam = enumParam230;
                    case Active(enumParam231):
                        enumParam = enumParam231;
                    case Talisman(enumParam232):
                        enumParam = enumParam232;
                    case BagItem(enumParam233):
                        enumParam = enumParam233;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam234):
                        enumParam = enumParam234;
                    case PreciousLoot(enumParam235):
                        enumParam = enumParam235;
                    case Meta(enumParam236):
                        enumParam = enumParam236;
                    case Perk(enumParam237):
                        enumParam = enumParam237;
                    case Skin(enumParam238):
                        enumParam = enumParam238;
                    case Head(enumParam239):
                        enumParam = enumParam239;
                    case Aspect(enumParam240):
                        enumParam = enumParam240;
                    case BossRushStatueUnlock(enumParam241):
                        enumParam = enumParam241;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var propsLimit: Int = Std.int(cast(itemData2.props.limit, Float));
        var nbExecute: Int = (n < propsLimit ? n : propsLimit);
        this.nbExecute = nbExecute;
        this.target = this.getTarget();
        if (this.target == null) {
            this.fail();
            return;
        }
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
                    case Weapon(enumParam242):
                        enumParam = enumParam242;
                    case Active(enumParam243):
                        enumParam = enumParam243;
                    case Talisman(enumParam244):
                        enumParam = enumParam244;
                    case BagItem(enumParam245):
                        enumParam = enumParam245;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam246):
                        enumParam = enumParam246;
                    case PreciousLoot(enumParam247):
                        enumParam = enumParam247;
                    case Meta(enumParam248):
                        enumParam = enumParam248;
                    case Perk(enumParam249):
                        enumParam = enumParam249;
                    case Skin(enumParam250):
                        enumParam = enumParam250;
                    case Head(enumParam251):
                        enumParam = enumParam251;
                    case Aspect(enumParam252):
                        enumParam = enumParam252;
                    case BossRushStatueUnlock(enumParam253):
                        enumParam = enumParam253;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        super.setDurationS(cast(itemData3.props.duration, Float));
        var owner: en.Hero = (cast this.owner : en.Hero);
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
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
        }
        owner.lockControlsS(cast(itemData4.props.duration, Float));
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                var kind6: tool.InventItemKind;
                kind6 = item7.kind;
                switch (kind6) {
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
                item7._itemData = dataItem5.byId.get(enumParam);
            }
            itemData5 = (cast item7._itemData);
        }
        cd2._setF(-2017460224, cast(itemData5.props.duration2, Float) * cd3.baseFps, false);
        (cast this.owner : en.Hero).spr.get_anim().play("AtkIndulgence", null, null);
        this.owner._level.fx.playWeaponFx(this.owner, "fxIndulgence", 1.0, null, null, null);
        var targetMob: en.Mob = (cast this.target : en.Mob);
        targetMob.interruptSkills();
        if (targetMob._infos == null) {
            targetMob._infos = Data.mob.byId.get(targetMob.type);
        }
        if (targetMob._infos.genTags & 1 << 2 == 0 && !Std.is(targetMob, en.mob.AmazonBase)) {
            targetMob.lockAiS(0.3);
        }
    }

    public function execute(): Void {
        if (this.target != null && this.target.life > 0) {
            (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
            this.hitTarget();
            return;
        }
        this.fail();
    }

    public function hitTarget(): Void {
        this.owner._level.fx.indulgenceRay(this.target);
        var owner4: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                switch (kind2) {
                    case Weapon(enumParam385):
                        enumParam = enumParam385;
                    case Active(enumParam386):
                        enumParam = enumParam386;
                    case Talisman(enumParam387):
                        enumParam = enumParam387;
                    case BagItem(enumParam388):
                        enumParam = enumParam388;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam389):
                        enumParam = enumParam389;
                    case PreciousLoot(enumParam390):
                        enumParam = enumParam390;
                    case Meta(enumParam391):
                        enumParam = enumParam391;
                    case Perk(enumParam392):
                        enumParam = enumParam392;
                    case Skin(enumParam393):
                        enumParam = enumParam393;
                    case Head(enumParam394):
                        enumParam = enumParam394;
                    case Aspect(enumParam395):
                        enumParam = enumParam395;
                    case BossRushStatueUnlock(enumParam396):
                        enumParam = enumParam396;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
        }
        var propsPower: Dynamic = itemData.props.power;
        var propsPower2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var26):
                    if (var26 != hl.types.ArrayBase) {
                        if (var26 != String) {
                            propsPower2 = 0.0;
                        } else {
                            var propsPower3: String;
                            if (propsPower == null) {
                                propsPower3 = null;
                            } else {
                                propsPower3 = Std.string(propsPower);
                            }
                            enumParam = propsPower3.substr(1, 999);
                            propsPower2 = cast(Std.parseInt("0x" + enumParam), Int);
                        }
                    } else {
                        var propsPower4: Array<Float>;
                        propsPower4 = propsPower;
                        if (propsPower4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var propsPower5: Float;
                                propsPower5 = propsPower4[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = propsPower5 * value;
                                var value3: Float;
                                if (Type.typeof(propsPower4[0]) == Type.ValueType.TInt) {
                                    value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                } else {
                                    value3 = value2;
                                }
                                propsPower2 = value3;
                            } else {
                                propsPower2 = propsPower4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                propsPower2 = (propsPower4[0] + propsPower4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var propsPower6: Float;
                                    propsPower6 = propsPower4[0];
                                    var rangeUpper: Float = propsPower4[1];
                                    propsPower2 = propsPower6 + Math.random() * (rangeUpper - propsPower6);
                                } else {
                                    var propsPower7: Float;
                                    propsPower7 = propsPower4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower7);
                                }
                            }
                        }
                    }
                default:
                    propsPower2 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner4, item3, propsPower2);
        a.addTag(14);
        a.addTag(7);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        a.setTag(2, !(owner2.affects[32].length > 0 || owner2.hasWeaponEquipped("EvilSword") || owner2.hasWeaponEquippedInBackpack("EvilSword")));
        tool.atk.AttackUtils.hit(a, this.target);
        var targetCd: tool.Cooldown = this.target.cd;
        targetCd._setF(-1962934272, this.target.cd.baseFps, false);
        this.nbExecute--;
        var targetMob: en.Mob = (cast this.target : en.Mob);
        if (a.isSuccess() && this.target.life <= 0 && !targetMob.isTrashMob()) {
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                if (item5._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam397):
                            enumParam = enumParam397;
                        case Active(enumParam398):
                            enumParam = enumParam398;
                        case Talisman(enumParam399):
                            enumParam = enumParam399;
                        case BagItem(enumParam400):
                            enumParam = enumParam400;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam401):
                            enumParam = enumParam401;
                        case PreciousLoot(enumParam402):
                            enumParam = enumParam402;
                        case Meta(enumParam403):
                            enumParam = enumParam403;
                        case Perk(enumParam404):
                            enumParam = enumParam404;
                        case Skin(enumParam405):
                            enumParam = enumParam405;
                        case Head(enumParam406):
                            enumParam = enumParam406;
                        case Aspect(enumParam407):
                            enumParam = enumParam407;
                        case BossRushStatueUnlock(enumParam408):
                            enumParam = enumParam408;
                    }
                    item5._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item5._itemData);
            }
            owner3.reduceCurse((cast(itemData2.props.count, Int) : Int) - 1);
            if (this.item.hasAffix("PureHeart")) {
                var n: Int;
                n = 1 + Std.int((cast this.owner : en.Hero).curseCounter / 5.0);
                this.nbExecute = (n < 5 ? n : 5);
            }
        }
        this.owner._level.lAudio.playEvent(GetAudio.inlineL62(Audio.a, "indulgence_trigger", SoundType.Active), null, null, null);
        if (this.nbExecute > 0) {
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item6.kind;
                    switch (kind4) {
                        case Weapon(enumParam409):
                            enumParam = enumParam409;
                        case Active(enumParam410):
                            enumParam = enumParam410;
                        case Talisman(enumParam411):
                            enumParam = enumParam411;
                        case BagItem(enumParam412):
                            enumParam = enumParam412;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam413):
                            enumParam = enumParam413;
                        case PreciousLoot(enumParam414):
                            enumParam = enumParam414;
                        case Meta(enumParam415):
                            enumParam = enumParam415;
                        case Perk(enumParam416):
                            enumParam = enumParam416;
                        case Skin(enumParam417):
                            enumParam = enumParam417;
                        case Head(enumParam418):
                            enumParam = enumParam418;
                        case Aspect(enumParam419):
                            enumParam = enumParam419;
                        case BossRushStatueUnlock(enumParam420):
                            enumParam = enumParam420;
                    }
                    item6._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item6._itemData);
            }
            super.setDurationS(cast(itemData3.props.duration3, Float) + 0.1);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam421):
                            enumParam = enumParam421;
                        case Active(enumParam422):
                            enumParam = enumParam422;
                        case Talisman(enumParam423):
                            enumParam = enumParam423;
                        case BagItem(enumParam424):
                            enumParam = enumParam424;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam425):
                            enumParam = enumParam425;
                        case PreciousLoot(enumParam426):
                            enumParam = enumParam426;
                        case Meta(enumParam427):
                            enumParam = enumParam427;
                        case Perk(enumParam428):
                            enumParam = enumParam428;
                        case Skin(enumParam429):
                            enumParam = enumParam429;
                        case Head(enumParam430):
                            enumParam = enumParam430;
                        case Aspect(enumParam431):
                            enumParam = enumParam431;
                        case BossRushStatueUnlock(enumParam432):
                            enumParam = enumParam432;
                    }
                    item7._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item7._itemData);
            }
            cd2._setF(-1956642816, cast(itemData4.props.duration3, Float) * cd3.baseFps, false);
        } else {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    super.onEnd();
                }
            }
        }
    }

    public function fail(): Void {
        (cast this.owner : en.Hero).startCooldownForItem(this.item, 0.5);
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                super.onEnd();
            }
        }
    }

    public function getTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(item) {
            var flag: Bool;
            if (item.life > 0 && !item.destroyed && item._targetable && this.owner.isOpponent(item)) {
                var owner2: Entity;
                owner2 = this.owner;
                var is2: Bool;
                var tr0_var361_2: Bool;
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;

                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = owner2;
                var tr0_var13: Bool;
                if (Std.is(item, en.inter.Door) || Std.is(item, en.active.EtheralDoorSocle)) {
                    if (owner2._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = owner2._level.map;
                    }
                    var tr0_eCx: Int = item.cx;
                    var tr0_eCy: Int = item.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = owner2.sightCheckCase(item.cx - 1, item.cy, (null : Null<Int>)) || owner2.sightCheckCase(item.cx + 1, item.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((item.cx + item.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((item.cy + item.yr) * 24.0 - item.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((owner2 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (owner2 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (true) {
                                if ((owner2 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (owner2 : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if ((owner2 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (owner2 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((owner2 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (owner2 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (true) {
                                    if ((owner2 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (owner2 : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if ((owner2 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (owner2 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (true) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (true) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (true ? owner2.isPositionEmptyWithoutOneWay : owner2.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag && item.canBeDetected()) {
                var owner3: Entity;
                owner3 = this.owner;
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var cx8: Int;
                cx8 = item.cx;
                var cx9: Float;
                cx9 = item.cx;
                var xr5: Float;
                xr5 = item.xr;
                var value: Float;
                value = (cx9 + item.xr) * 24.0;
                var x2: Float;
                x2 = viewport.x;
                var value2: Float;
                value2 = value - viewport.x;
                var value3: Float;
                value3 = (value2 < 0.0 ? -value2 : value2);
                var wid: Int;
                wid = viewport.wid;
                var flag3: Bool;
                if (viewport.wid >> 1 >= value3) {
                    var cy8: Int;
                    cy8 = item.cy;
                    var cy9: Float;
                    cy9 = item.cy;
                    var yr4: Float;
                    yr4 = item.yr;
                    var value4: Float;
                    value4 = (cy9 + item.yr) * 24.0;
                    var hei6: Float;
                    hei6 = item.hei;
                    var value5: Float;
                    value5 = value4 - item.hei * 0.5;
                    var y2: Float;
                    y2 = viewport.y;
                    var value6: Float;
                    value6 = value5 - viewport.y;
                    var value7: Float;
                    value7 = (value6 < 0.0 ? -value6 : value6);
                    var hei7: Int;
                    hei7 = viewport.hei;
                    flag3 = value7 <= viewport.hei >> 1;
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = true;
            }
            return flag2 || !item.canBeHitBy(this.owner) || item.cd.fastCheck.exists(-1962934272);
        });
        dh.score(function(element1) {
            var trSelf = this.owner;
            return trSelf.dir == (element1 == null ? trSelf.dir : ((trSelf.cx + trSelf.xr) * 24.0 > (element1.cx + element1.xr) * 24.0 ? -1 : 1)) ? 5.0 : 0.0;
        });
        dh.score(function(element2) {
            var trSelf = this.owner;
            return element2.dir == (trSelf == null ? element2.dir : ((element2.cx + element2.xr) * 24.0 > (trSelf.cx + trSelf.xr) * 24.0 ? -1 : 1)) ? 2.0 : 0.0;
        });
        dh.score(function(element3) return element3.isSideKick() ? -10.0 : 0.0);
        dh.score(function(element4) return element4.elite ? 10.0 : 0.0);
        dh.score(function(element5) return element5.aTarget == this.owner ? 5.0 : 0.0);
        dh.score(function(element6) {
            var owner6: Entity;
            owner6 = this.owner;
            var value8: Float;
            if (owner6 == null) {
                value8 = 99999.0;
            } else {
                var value9: Float;
                if (owner6 == null) {
                    value9 = 99999.0;
                } else {
                    var cx18: Int;
                    cx18 = element6.cx;
                    var cx19: Float;
                    cx19 = element6.cx;
                    var xr10: Float;
                    xr10 = element6.xr;
                    var value10: Float;
                    value10 = cx19 + element6.xr;
                    var cx20: Int;
                    cx20 = owner6.cx;
                    var cx21: Float;
                    cx21 = owner6.cx;
                    var xr3: Float;
                    xr3 = owner6.xr;
                    var value11: Float;
                    value11 = value10 - (cx21 + owner6.xr);
                    var cy10: Int;
                    cy10 = element6.cy;
                    var cy11: Float;
                    cy11 = element6.cy;
                    var yr5: Float;
                    yr5 = element6.yr;
                    var value12: Float;
                    value12 = cy11 + element6.yr;
                    var hei2: Float;
                    hei2 = element6.hei;
                    var value13: Float;
                    value13 = value12 - 0.020833333333333332 * element6.hei;
                    var cy12: Int;
                    cy12 = owner6.cy;
                    var cy13: Float;
                    cy13 = owner6.cy;
                    var yr6: Float;
                    yr6 = owner6.yr;
                    var value14: Float;
                    value14 = cy13 + owner6.yr;
                    var hei3: Float;
                    hei3 = owner6.hei;
                    var value15: Float;
                    value15 = value14 - 0.020833333333333332 * owner6.hei;
                    value9 = value11 * value11 + (value13 - value15) * (value13 - value15);
                }
                value8 = Math.sqrt(value9);
            }
            return -value8 / 2.0;
        });
        dh.score(function(element7) return (element7.affects[28].length > 0 || element7.affects[5].length > 0) ? -100.0 : 0.0);
        dh.score(function(element8) return (element8.affects[23].length > 0 || element8.affects[8].length > 0) ? -2.0 : 0.0);
        return dh.getBest();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "hitAgain":
                this.target = this.getTarget();
                if (this.target == null) {
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                    return;
                }
                this.hitTarget();
            case "prepare":
                this.execute();
        }
    }
}
