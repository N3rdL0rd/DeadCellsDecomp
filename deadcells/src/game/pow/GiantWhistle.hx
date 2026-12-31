// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.HParticle;

class GiantWhistle extends Power {
    @:s public var target: Entity;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData2: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam114):
                        enumParam = enumParam114;
                    case Active(enumParam115):
                        enumParam = enumParam115;
                    case Talisman(enumParam116):
                        enumParam = enumParam116;
                    case BagItem(enumParam117):
                        enumParam = enumParam117;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam118):
                        enumParam = enumParam118;
                    case PreciousLoot(enumParam119):
                        enumParam = enumParam119;
                    case Meta(enumParam120):
                        enumParam = enumParam120;
                    case Perk(enumParam121):
                        enumParam = enumParam121;
                    case Skin(enumParam122):
                        enumParam = enumParam122;
                    case Head(enumParam123):
                        enumParam = enumParam123;
                    case Aspect(enumParam124):
                        enumParam = enumParam124;
                    case BossRushStatueUnlock(enumParam125):
                        enumParam = enumParam125;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        super.setDurationS(cast(itemData.props.duration, Float) + 0.1);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_giant_whistle_call.wav", hxd.res.Sound) : hxd.res.Sound), this.owner.get_headX(), this.owner.get_headY(), null, null, null);
        this.owner._level.fx.wakeUp(this.owner, 16777215);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam126):
                        enumParam = enumParam126;
                    case Active(enumParam127):
                        enumParam = enumParam127;
                    case Talisman(enumParam128):
                        enumParam = enumParam128;
                    case BagItem(enumParam129):
                        enumParam = enumParam129;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam130):
                        enumParam = enumParam130;
                    case PreciousLoot(enumParam131):
                        enumParam = enumParam131;
                    case Meta(enumParam132):
                        enumParam = enumParam132;
                    case Perk(enumParam133):
                        enumParam = enumParam133;
                    case Skin(enumParam134):
                        enumParam = enumParam134;
                    case Head(enumParam135):
                        enumParam = enumParam135;
                    case Aspect(enumParam136):
                        enumParam = enumParam136;
                    case BossRushStatueUnlock(enumParam137):
                        enumParam = enumParam137;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        cd2._setF(-1971322880, cast(itemData2.props.duration, Float) * 0.5 * cd3.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var flag: Bool;
        var enumParam: String;
        var e: en.Mob;
        switch (k) {
            case "answer":
                if (this.target != null) {
                    var target3: Entity;
                    target3 = this.target;
                    flag = target3.life > 0 && !target3.destroyed;
                } else {
                    flag = false;
                }
                if (flag) {
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var target4: Entity;
                    target4 = this.target;
                    var value: Float;
                    value = target4.cx + target4.xr;
                    var target2: Entity;
                    target2 = this.target;
                    var value2: Float;
                    value2 = target2.cy + target2.yr;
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
                                case Weapon(enumParam319):
                                    enumParam = enumParam319;
                                case Active(enumParam320):
                                    enumParam = enumParam320;
                                case Talisman(enumParam321):
                                    enumParam = enumParam321;
                                case BagItem(enumParam322):
                                    enumParam = enumParam322;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam323):
                                    enumParam = enumParam323;
                                case PreciousLoot(enumParam324):
                                    enumParam = enumParam324;
                                case Meta(enumParam325):
                                    enumParam = enumParam325;
                                case Perk(enumParam326):
                                    enumParam = enumParam326;
                                case Skin(enumParam327):
                                    enumParam = enumParam327;
                                case Head(enumParam328):
                                    enumParam = enumParam328;
                                case Aspect(enumParam329):
                                    enumParam = enumParam329;
                                case BossRushStatueUnlock(enumParam330):
                                    enumParam = enumParam330;
                            }
                            item3._itemData = dataItem.byId.get(enumParam);
                        }
                        itemData = (cast item3._itemData);
                    }
                    fx2.giantShoryuken(value * 24.0, value2 * 24.0, cast(itemData.props.duration, Float) / 2.0, this.target);
                    this.shoryuken(this.target);
                    (cast this.owner : en.Hero).activeSkillsManager.onSkillSuccess(this.item, this.item.posID);
                    if (this.item.hasAffix("Echo")) {
                        e = this.lockTarget();
                        if (e != null && !pr.Game.ME.hasCinematic()) {
                            e.interruptSkills();
                            if (e._infos == null) {
                                e._infos = Data.mob.byId.get(e.type);
                            }
                            if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                                e.lockAiS(0.3);
                            }
                            this.owner._level.fx.wakeUp(e);
                            var audioTmp2 = this.owner._level.lAudio;
                            var loaderTmp2 = hxd.Res.get_loader();
                            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                            var cd2: tool.Cooldown;
                            cd2 = this.cd;
                            var cd3: tool.Cooldown;
                            cd3 = this.cd;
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
                                        case Weapon(enumParam331):
                                            enumParam = enumParam331;
                                        case Active(enumParam332):
                                            enumParam = enumParam332;
                                        case Talisman(enumParam333):
                                            enumParam = enumParam333;
                                        case BagItem(enumParam334):
                                            enumParam = enumParam334;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam335):
                                            enumParam = enumParam335;
                                        case PreciousLoot(enumParam336):
                                            enumParam = enumParam336;
                                        case Meta(enumParam337):
                                            enumParam = enumParam337;
                                        case Perk(enumParam338):
                                            enumParam = enumParam338;
                                        case Skin(enumParam339):
                                            enumParam = enumParam339;
                                        case Head(enumParam340):
                                            enumParam = enumParam340;
                                        case Aspect(enumParam341):
                                            enumParam = enumParam341;
                                        case BossRushStatueUnlock(enumParam342):
                                            enumParam = enumParam342;
                                    }
                                    item4._itemData = dataItem2.byId.get(enumParam);
                                }
                                itemData2 = (cast item4._itemData);
                            }
                            var value3: Float;
                            cd2._setF(-1948254208, cast(itemData2.props.duration, Float) / 8.0 * cd3.baseFps, false);
                            this.target = e;
                        } else {
                            if (!this.destroyed) {
                                this.destroyed = true;
                                if (!this.owner.destroyed && this.owner._level != null) {
                                    super.onEnd();
                                }
                            }
                        }
                    } else {
                        if (!this.destroyed) {
                            this.destroyed = true;
                            if (!this.owner.destroyed && this.owner._level != null) {
                                super.onEnd();
                            }
                        }
                    }
                } else {
                    this.fail();
                }
            case "answerEcho":
                if (this.target != null) {
                    var target5: Entity;
                    target5 = this.target;
                    flag = target5.life > 0 && !target5.destroyed;
                } else {
                    flag = false;
                }
                if (flag) {
                    var fx3: Fx;
                    fx3 = this.owner._level.fx;
                    var target6: Entity;
                    target6 = this.target;
                    var value4: Float;
                    value4 = target6.cx + target6.xr;
                    var target7: Entity;
                    target7 = this.target;
                    var value5: Float;
                    value5 = target7.cy + target7.yr;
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
                                case Weapon(enumParam343):
                                    enumParam = enumParam343;
                                case Active(enumParam344):
                                    enumParam = enumParam344;
                                case Talisman(enumParam345):
                                    enumParam = enumParam345;
                                case BagItem(enumParam346):
                                    enumParam = enumParam346;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam347):
                                    enumParam = enumParam347;
                                case PreciousLoot(enumParam348):
                                    enumParam = enumParam348;
                                case Meta(enumParam349):
                                    enumParam = enumParam349;
                                case Perk(enumParam350):
                                    enumParam = enumParam350;
                                case Skin(enumParam351):
                                    enumParam = enumParam351;
                                case Head(enumParam352):
                                    enumParam = enumParam352;
                                case Aspect(enumParam353):
                                    enumParam = enumParam353;
                                case BossRushStatueUnlock(enumParam354):
                                    enumParam = enumParam354;
                            }
                            item5._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item5._itemData);
                    }
                    fx3.giantShoryuken(value4 * 24.0, value5 * 24.0, cast(itemData3.props.duration, Float) / 2.0, this.target, true);
                    this.shoryuken(this.target);
                    if (!this.destroyed) {
                        this.destroyed = true;
                        if (!this.owner.destroyed && this.owner._level != null) {
                            super.onEnd();
                        }
                    }
                } else {
                    this.fail();
                }
            case "calling":
                e = this.lockTarget();
                if (e != null && !pr.Game.ME.hasCinematic()) {
                    e.interruptSkills();
                    if (e._infos == null) {
                        e._infos = Data.mob.byId.get(e.type);
                    }
                    if (e._infos.genTags & 1 << 2 == 0 && !Std.is(e, en.mob.AmazonBase)) {
                        e.lockAiS(0.3);
                    }
                    this.owner._level.fx.wakeUp(e);
                    var audioTmp3 = this.owner._level.lAudio;
                    var loaderTmp3 = hxd.Res.get_loader();
                    audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/active/active_giant_whistle_answer.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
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
                                case Weapon(enumParam355):
                                    enumParam = enumParam355;
                                case Active(enumParam356):
                                    enumParam = enumParam356;
                                case Talisman(enumParam357):
                                    enumParam = enumParam357;
                                case BagItem(enumParam358):
                                    enumParam = enumParam358;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam359):
                                    enumParam = enumParam359;
                                case PreciousLoot(enumParam360):
                                    enumParam = enumParam360;
                                case Meta(enumParam361):
                                    enumParam = enumParam361;
                                case Perk(enumParam362):
                                    enumParam = enumParam362;
                                case Skin(enumParam363):
                                    enumParam = enumParam363;
                                case Head(enumParam364):
                                    enumParam = enumParam364;
                                case Aspect(enumParam365):
                                    enumParam = enumParam365;
                                case BossRushStatueUnlock(enumParam366):
                                    enumParam = enumParam366;
                            }
                            item6._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item6._itemData);
                    }
                    var value6: Float;
                    cd4._setF(-1950351360, cast(itemData4.props.duration, Float) / 8.0 * cd5.baseFps, false);
                    this.target = e;
                } else {
                    this.fail();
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

    public function lockTarget(): en.Mob {
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) {
            var flag: Bool;
            if (element1.life > 0 && !element1.destroyed && element1._targetable && this.owner.isOpponent(element1) && element1.canBeDetected()) {
                var viewport: Viewport = this.owner._level.viewport;
                var value: Float = (element1.cx + element1.xr) * 24.0 - viewport.x;
                var flag2: Bool;
                if ((value < 0.0 ? -value : value) <= (viewport.wid >> 1 : Float)) {
                    var value2: Float = (element1.cy + element1.yr) * 24.0 - element1.hei * 0.5 - viewport.y;
                    flag2 = (value2 < 0.0 ? -value2 : value2) <= (viewport.hei >> 1 : Float);
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = true;
            }
            return flag || !element1.canBeHitBy(this.owner);
        });
        dh.score(function(element2) {
            var owner2: Entity = this.owner;
            return owner2.dir == ((element2 == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (element2.cx + element2.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element3) {
            var owner3: Entity = this.owner;
            return element3.dir == ((owner3 == null ? element3.dir : ((element3.cx + element3.xr) * 24.0 > (owner3.cx + owner3.xr) * 24.0 ? -1 : 1))) ? 2.0 : 0.0;
        });
        dh.score(function(element4) return element4.getLifeRatio() * 3.0);
        dh.score(function(element5) return element5.isSideKick() ? -10.0 : 0.0);
        dh.score(function(element6) return element6.elite ? 10.0 : 0.0);
        dh.score(function(element7) return element7.aTarget == this.owner ? 5.0 : 0.0);
        dh.score(function(element8) {
            if (element8._infos == null) {
                element8._infos = Data.mob.byId.get(element8.type);
            }
            var life: Dynamic = element8._infos.life;
            var rand: libs.Rand;
            rand = null;
            var flag3: Bool;
            flag3 = false;
            var life3: Float;
            if (life == null) {
                life3 = 0.0;
            } else {
                switch (Type.typeof(life)) {
                    case TInt, TFloat:
                        life3 = cast(life, Float);
                    case TBool:
                        life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                    case TClass(var37):
                        if (var37 != hl.types.ArrayBase) {
                            if (var37 != String) {
                                life3 = 0.0;
                            } else {
                                life3 = cast(Std.parseInt("0x" + ((life == null ? null : Std.string(life))).substr(1, 999)), Int);
                            }
                        } else {
                            var life4: Array<Float> = life;
                            if (life4.length == 1) {
                                if (flag3 || Cdb.NO_RANDOM) {
                                    life3 = life4[0];
                                } else {
                                    var value3: Float = life4[0] * (rand == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rand.rand() * 0.20000000000000007);
                                    life3 = ((Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3));
                                }
                            } else {
                                if (flag3) {
                                    life3 = (life4[0] + life4[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var life5: Float = life4[0];
                                        var life6: Float;
                                        life6 = life4[1];
                                        life3 = life5 + Math.random() * (life6 - life5);
                                    } else {
                                        var life7: Float = life4[0];
                                        life3 = life7 + rand.rand() * (life4[1] - life7);
                                    }
                                }
                            }
                        }
                    default:
                        life3 = 0.0;
                }
            }
            return life3 / 50.0;
        });
        dh.score(function(element9) {
            var owner4: Entity = this.owner;
            var value4: Float;
            if (owner4 == null) {
                value4 = 99999.0;
            } else {
                var value5: Float;
                if (owner4 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float = element9.cx + element9.xr - (owner4.cx + owner4.xr);
                    var value7: Float = element9.cy + element9.yr - 0.020833333333333332 * element9.hei - (owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei);
                    value5 = value6 * value6 + value7 * value7;
                }
                value4 = Math.sqrt(value5);
            }
            return -value4 / 4.0;
        });
        dh.score(function(element10) return (element10.affects[28].length <= 0 ? (element10.affects[5].length > 0 ? -100.0 : 0.0) : -100.0));
        dh.score(function(element11) return (element11.affects[23].length <= 0 ? (element11.affects[8].length > 0 ? -2.0 : 0.0) : -2.0));
        return dh.getBest();
    }

    public function shoryuken(e: Entity): Void {
        var owner2: Entity = this.owner;
        var item3: tool.InventItem = this.item;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item4.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam881):
                        enumParam = enumParam881;
                    case Active(enumParam882):
                        enumParam = enumParam882;
                    case Talisman(enumParam883):
                        enumParam = enumParam883;
                    case BagItem(enumParam884):
                        enumParam = enumParam884;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam885):
                        enumParam = enumParam885;
                    case PreciousLoot(enumParam886):
                        enumParam = enumParam886;
                    case Meta(enumParam887):
                        enumParam = enumParam887;
                    case Perk(enumParam888):
                        enumParam = enumParam888;
                    case Skin(enumParam889):
                        enumParam = enumParam889;
                    case Head(enumParam890):
                        enumParam = enumParam890;
                    case Aspect(enumParam891):
                        enumParam = enumParam891;
                    case BossRushStatueUnlock(enumParam892):
                        enumParam = enumParam892;
                }
                item4._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item4._itemData);
        }
        var propsPower: Dynamic = itemData.props.power;
        var propsPower3: Float;
        var value: Float;
        var trR0_var2: libs.Rand = null;
        var trR0_var3: Bool = false;
        if (propsPower == null) {
            propsPower3 = 0.0;
        } else {
            var trR0_typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (trR0_typeof2) {
                case TInt, TFloat:
                    propsPower3 = cast(propsPower, Float);
                case TBool:
                    propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var trR0_var15: Array<Float>;
                    trR0_var15 = propsPower;
                    if (trR0_var15.length == 1) {
                        if (trR0_var3 || Cdb.NO_RANDOM) {
                            propsPower3 = trR0_var15[0];
                        } else {
                            var trR0_var41: Float = trR0_var15[0];
                            var trR0_var19: Float;
                            if (trR0_var2 == null) {
                                trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var51;
                                trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var trR0_var63: Float = trR0_var41 * trR0_var19;
                            propsPower3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                        }
                    } else {
                        if (trR0_var3) {
                            propsPower3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                        } else {
                            if (trR0_var2 == null) {
                                var trR0_var94: Float = trR0_var15[0];
                                var trR0_var100: Float = trR0_var15[1];
                                propsPower3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                            } else {
                                var trR0_var110: Float = trR0_var15[0];
                                var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                trR0_var2.seed = trR0_var118;
                                propsPower3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                            }
                        }
                    }
                case TClass(String):
                    propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower3 = 0.0;
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner2, item3, propsPower3);
        a.addTag(14);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, e);
        var isSuccess: Bool = a.isSuccess();
        if (isSuccess) {
            var flag: Bool;
            flag = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var flag2: Bool;
            if (flag) {
                var map: LevelMap;
                map = this.owner._level.map;
                var eCx: Int;
                eCx = e.cx;
                var n: Int;
                n = e.cy + 1;
                var flag3: Bool;
                if (eCx >= 0 && eCx < map.wid && n >= 0 && n < map.hei) {
                    if (map.collisions[eCx + n * map.wid] & 8 != 0) {
                        if (map.hasColl(eCx, n + 1)) {
                            var rpAbove = n - 1;
                            flag3 = eCx >= 0 && eCx < map.wid && rpAbove >= 0 && rpAbove < map.hei && map.collisions[eCx + rpAbove * map.wid] & 512 != 0;
                        } else {
                            flag3 = true;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.owner._level.fx.groundStones((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0, null, 1.5);
            }
            var p: HParticle = this.owner._level.fx.playAnimOld("fxGiantFist", (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1, cast 1, 1.5, true);
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_giant_whistle_hit.wav", hxd.res.Sound) : hxd.res.Sound), e.get_headX(), e.get_headY(), null, null, null);
            this.owner._level.viewport.shakeS(0.0, 4.0, 0.5);
            var me: Boot = Boot.ME;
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
                    var enumParam: String;
                    switch (kind3) {
                        case Weapon(enumParam893):
                            enumParam = enumParam893;
                        case Active(enumParam894):
                            enumParam = enumParam894;
                        case Talisman(enumParam895):
                            enumParam = enumParam895;
                        case BagItem(enumParam896):
                            enumParam = enumParam896;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam897):
                            enumParam = enumParam897;
                        case PreciousLoot(enumParam898):
                            enumParam = enumParam898;
                        case Meta(enumParam899):
                            enumParam = enumParam899;
                        case Perk(enumParam900):
                            enumParam = enumParam900;
                        case Skin(enumParam901):
                            enumParam = enumParam901;
                        case Head(enumParam902):
                            enumParam = enumParam902;
                        case Aspect(enumParam903):
                            enumParam = enumParam903;
                        case BossRushStatueUnlock(enumParam904):
                            enumParam = enumParam904;
                    }
                    item5._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item5._itemData);
            }
            me.slowMo(cast(itemData2.props.duration2, Float), 0.35, true, null);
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
                    var enumParam: String;
                    switch (kind4) {
                        case Weapon(enumParam905):
                            enumParam = enumParam905;
                        case Active(enumParam906):
                            enumParam = enumParam906;
                        case Talisman(enumParam907):
                            enumParam = enumParam907;
                        case BagItem(enumParam908):
                            enumParam = enumParam908;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam909):
                            enumParam = enumParam909;
                        case PreciousLoot(enumParam910):
                            enumParam = enumParam910;
                        case Meta(enumParam911):
                            enumParam = enumParam911;
                        case Perk(enumParam912):
                            enumParam = enumParam912;
                        case Skin(enumParam913):
                            enumParam = enumParam913;
                        case Head(enumParam914):
                            enumParam = enumParam914;
                        case Aspect(enumParam915):
                            enumParam = enumParam915;
                        case BossRushStatueUnlock(enumParam916):
                            enumParam = enumParam916;
                    }
                    item6._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item6._itemData);
            }
            e.bump(0.0, -cast(itemData3.props.bump, Float), null);
            if ((e.life <= 0 || e.destroyed) && Std.random(100) <= 5) {
                var rtcGiantLaugh: (Void -> Event);
                rtcGiantLaugh = () -> this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/rtc_giant_laugh.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                var rtcGiantLaugh2: (Void -> Void);
                rtcGiantLaugh2 = rtcGiantLaugh;
                haxe.Timer.delay(rtcGiantLaugh2, 2);
            }
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var oth: tool.Team.TeamIterator;
            if (owner3._team == null) {
                oth = null;
            } else {
                var team: tool.Team;
                team = owner3._team;
                oth = team.opponentsIterator.reset(team);
            }
            while (oth.hasNext()) {
                var oth1: Entity;
                oth1 = oth.next();
                if (oth1 == e) {
                    continue;
                }
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    if (e == null) {
                        value3 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var value4: Float;
                        value4 = oth1.cx + oth1.xr - (e.cx + e.xr);
                        var value5: Float;
                        value5 = oth1.cy + oth1.yr - rpHalf * oth1.hei - (e.cy + e.yr - rpHalf * e.hei);
                        value3 = value4 * value4 + value5 * value5;
                    }
                    value2 = Math.sqrt(value3);
                }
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
                        var enumParam: String;
                        switch (kind5) {
                            case Weapon(enumParam917):
                                enumParam = enumParam917;
                            case Active(enumParam918):
                                enumParam = enumParam918;
                            case Talisman(enumParam919):
                                enumParam = enumParam919;
                            case BagItem(enumParam920):
                                enumParam = enumParam920;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam921):
                                enumParam = enumParam921;
                            case PreciousLoot(enumParam922):
                                enumParam = enumParam922;
                            case Meta(enumParam923):
                                enumParam = enumParam923;
                            case Perk(enumParam924):
                                enumParam = enumParam924;
                            case Skin(enumParam925):
                                enumParam = enumParam925;
                            case Head(enumParam926):
                                enumParam = enumParam926;
                            case Aspect(enumParam927):
                                enumParam = enumParam927;
                            case BossRushStatueUnlock(enumParam928):
                                enumParam = enumParam928;
                        }
                        item7._itemData = dataItem4.byId.get(enumParam);
                    }
                    itemData4 = (cast item7._itemData);
                }
                if (cast(itemData4.props.distance, Float) >= value2) {
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind6: tool.InventItemKind;
                            kind6 = item8.kind;
                            var enumParam: String;
                            switch (kind6) {
                                case Weapon(enumParam929):
                                    enumParam = enumParam929;
                                case Active(enumParam930):
                                    enumParam = enumParam930;
                                case Talisman(enumParam931):
                                    enumParam = enumParam931;
                                case BagItem(enumParam932):
                                    enumParam = enumParam932;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam933):
                                    enumParam = enumParam933;
                                case PreciousLoot(enumParam934):
                                    enumParam = enumParam934;
                                case Meta(enumParam935):
                                    enumParam = enumParam935;
                                case Perk(enumParam936):
                                    enumParam = enumParam936;
                                case Skin(enumParam937):
                                    enumParam = enumParam937;
                                case Head(enumParam938):
                                    enumParam = enumParam938;
                                case Aspect(enumParam939):
                                    enumParam = enumParam939;
                                case BossRushStatueUnlock(enumParam940):
                                    enumParam = enumParam940;
                            }
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item8._itemData);
                    }
                    var propsBump: Float;
                    propsBump = cast(itemData5.props.bump, Float);
                    var dir: Int = (oth1 == null ? e.dir : ((oth1.cx + oth1.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var value6: Float;
                    value6 = propsBump * dir * (0.8 + Math.random() * 0.3999999999999999);
                    var itemData6: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData6 = null;
                    } else {
                        var item9: tool.InventItem;
                        item9 = this.item;
                        if (item9._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem6 = Data.item;
                            var kind7: tool.InventItemKind;
                            kind7 = item9.kind;
                            var enumParam: String;
                            switch (kind7) {
                                case Weapon(enumParam941):
                                    enumParam = enumParam941;
                                case Active(enumParam942):
                                    enumParam = enumParam942;
                                case Talisman(enumParam943):
                                    enumParam = enumParam943;
                                case BagItem(enumParam944):
                                    enumParam = enumParam944;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam945):
                                    enumParam = enumParam945;
                                case PreciousLoot(enumParam946):
                                    enumParam = enumParam946;
                                case Meta(enumParam947):
                                    enumParam = enumParam947;
                                case Perk(enumParam948):
                                    enumParam = enumParam948;
                                case Skin(enumParam949):
                                    enumParam = enumParam949;
                                case Head(enumParam950):
                                    enumParam = enumParam950;
                                case Aspect(enumParam951):
                                    enumParam = enumParam951;
                                case BossRushStatueUnlock(enumParam952):
                                    enumParam = enumParam952;
                            }
                            item9._itemData = dataItem6.byId.get(enumParam);
                        }
                        itemData6 = (cast item9._itemData);
                    }
                    oth1.bump(value6, -cast(itemData6.props.bump, Float) * (0.4 + Math.random() * 0.19999999999999996), null);
                    oth1.setAffectS(8, 0.5);
                }
            }
            var flag4: Bool;
            if (this.owner._level != null) {
                var rpGen: Null<Int> = null;
                var rpLoot: Null<Int> = null;
                var n2: Null<Int> = 5;
                var rpMeta: Null<Int> = null;
                var rpVisual: Null<Int> = null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
                if (rpGen != null) {
                    flag4 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
                } else {
                    if (rpLoot != null) {
                        flag4 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                    } else {
                        if (n2 != null) {
                            flag4 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
                        } else {
                            if (rpMeta != null) {
                                flag4 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                            } else {
                                if (rpVisual != null) {
                                    flag4 = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                } else {
                                    flag4 = true;
                                }
                            }
                        }
                    }
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var value7: Float;
                    if (entity == null) {
                        value7 = 99999.0;
                    } else {
                        var value8: Float;
                        if (entity == null) {
                            value8 = 99999.0;
                        } else {
                            var rpHalf = 0.020833333333333332;
                            var value9: Float;
                            value9 = e.cx + e.xr - (entity.cx + entity.xr);
                            var value10: Float;
                            value10 = e.cy + e.yr - rpHalf * e.hei - (entity.cy + entity.yr - rpHalf * entity.hei);
                            value8 = value9 * value9 + value10 * value10;
                        }
                        value7 = Math.sqrt(value8);
                    }
                    var itemData7: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData7 = null;
                    } else {
                        var item10: tool.InventItem;
                        item10 = this.item;
                        if (item10._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem7 = Data.item;
                            var kind8: tool.InventItemKind;
                            kind8 = item10.kind;
                            var enumParam: String;
                            switch (kind8) {
                                case Weapon(enumParam953):
                                    enumParam = enumParam953;
                                case Active(enumParam954):
                                    enumParam = enumParam954;
                                case Talisman(enumParam955):
                                    enumParam = enumParam955;
                                case BagItem(enumParam956):
                                    enumParam = enumParam956;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam957):
                                    enumParam = enumParam957;
                                case PreciousLoot(enumParam958):
                                    enumParam = enumParam958;
                                case Meta(enumParam959):
                                    enumParam = enumParam959;
                                case Perk(enumParam960):
                                    enumParam = enumParam960;
                                case Skin(enumParam961):
                                    enumParam = enumParam961;
                                case Head(enumParam962):
                                    enumParam = enumParam962;
                                case Aspect(enumParam963):
                                    enumParam = enumParam963;
                                case BossRushStatueUnlock(enumParam964):
                                    enumParam = enumParam964;
                            }
                            item10._itemData = dataItem7.byId.get(enumParam);
                        }
                        itemData7 = (cast item10._itemData);
                    }
                    if (value7 < cast(itemData7.props.distance, Float)) {
                        var owner4: Entity;
                        owner4 = this.owner;
                        var item11: tool.InventItem;
                        item11 = this.item;
                        var itemData8: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData8 = null;
                        } else {
                            var item12: tool.InventItem;
                            item12 = this.item;
                            if (item12._itemData == null) {
                                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem8 = Data.item;
                                var kind9: tool.InventItemKind;
                                kind9 = item12.kind;
                                var enumParam: String;
                                switch (kind9) {
                                    case Weapon(enumParam965):
                                        enumParam = enumParam965;
                                    case Active(enumParam966):
                                        enumParam = enumParam966;
                                    case Talisman(enumParam967):
                                        enumParam = enumParam967;
                                    case BagItem(enumParam968):
                                        enumParam = enumParam968;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam969):
                                        enumParam = enumParam969;
                                    case PreciousLoot(enumParam970):
                                        enumParam = enumParam970;
                                    case Meta(enumParam971):
                                        enumParam = enumParam971;
                                    case Perk(enumParam972):
                                        enumParam = enumParam972;
                                    case Skin(enumParam973):
                                        enumParam = enumParam973;
                                    case Head(enumParam974):
                                        enumParam = enumParam974;
                                    case Aspect(enumParam975):
                                        enumParam = enumParam975;
                                    case BossRushStatueUnlock(enumParam976):
                                        enumParam = enumParam976;
                                }
                                item12._itemData = dataItem8.byId.get(enumParam);
                            }
                            itemData8 = (cast item12._itemData);
                        }
                        var propsPower2: Dynamic;
                        propsPower2 = itemData8.props.power;
                        var propsPower4: Float;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        if (propsPower2 == null) {
                            propsPower4 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(propsPower2);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    propsPower4 = cast(propsPower2, Float);
                                case TBool:
                                    propsPower4 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float>;
                                    trR1_var15 = propsPower2;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            propsPower4 = trR1_var15[0];
                                        } else {
                                            var trR1_var41: Float = trR1_var15[0];
                                            var trR1_var19: Float;
                                            if (trR1_var2 == null) {
                                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var51;
                                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                                            propsPower4 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            propsPower4 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                propsPower4 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                propsPower4 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    propsPower4 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                                default:
                                    propsPower4 = 0.0;
                            }
                        }
                        a = tool.atk.AttackUtils.createFromHeroItem(owner4, item11, propsPower4);
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
        } else {
            this.fail();
        }
    }
}
