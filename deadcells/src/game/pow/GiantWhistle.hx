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
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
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
            itemData2 = (cast item4.getItemData());
        }
        cd2._setF(-1971322880, cast(itemData2.props.duration, Float) * 0.5 * cd3.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var flag: Bool;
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
                        itemData = (cast item3.getItemData());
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
                                itemData2 = (cast item4.getItemData());
                            }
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
                        itemData3 = (cast item5.getItemData());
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
                        itemData4 = (cast item6.getItemData());
                    }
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
            itemData = (cast item4.getItemData());
        }
        var propsPower: Dynamic = itemData.props.power;
        var propsPower3: Float;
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
                itemData2 = (cast item5.getItemData());
            }
            me.slowMo(cast(itemData2.props.duration2, Float), 0.35, true, null);
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                itemData3 = (cast item6.getItemData());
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
                var oth2: Entity;
                oth2 = oth.next();
                if (oth2 == e) {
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
                        value4 = oth2.cx + oth2.xr - (e.cx + e.xr);
                        var value5: Float;
                        value5 = oth2.cy + oth2.yr - rpHalf * oth2.hei - (e.cy + e.yr - rpHalf * e.hei);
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
                    itemData4 = (cast item7.getItemData());
                }
                if (cast(itemData4.props.distance, Float) >= value2) {
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        itemData5 = (cast item8.getItemData());
                    }
                    var propsBump: Float;
                    propsBump = cast(itemData5.props.bump, Float);
                    var dir: Int = (oth2 == null ? e.dir : ((oth2.cx + oth2.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var value6: Float;
                    value6 = propsBump * dir * (0.8 + Math.random() * 0.3999999999999999);
                    var itemData6: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData6 = null;
                    } else {
                        var item9: tool.InventItem;
                        item9 = this.item;
                        itemData6 = (cast item9.getItemData());
                    }
                    oth2.bump(value6, -cast(itemData6.props.bump, Float) * (0.4 + Math.random() * 0.19999999999999996), null);
                    oth2.setAffectS(8, 0.5);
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
                        itemData7 = (cast item10.getItemData());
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
                            itemData8 = (cast item12.getItemData());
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
