// This file has been completely decompiled.
package pow;

import level.LevelMap;
import libs.misc.Bresenham;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;

class Shockwave extends Power {
    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        if (cast(itemData.props.effectCharge, Float) > 0.0) {
            var play: AnimManager = owner.spr.get_anim().play("headPopStart", null, null);
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem = this.item;
                itemData2 = (item4.getItemData());
            }
            if (!play.destroyed && play.stack.length > 0) {
                var stack: AnimInstance;
                stack = play.stack[play.stack.length - 1];
                var propsSpeed: Null<Float> = itemData2.props.speed;
                stack.speed = cast(propsSpeed, Float);
            }
        }
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (item5.getItemData());
        }
        owner2.lockControlsS(cast(itemData3.props.lock, Float));
        (cast this.owner : en.Hero).airControl();
        var itemData4: Data.Item;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (item6.getItemData());
        }
        super.setDurationS(cast(itemData4.props.effectCharge, Float));
    }

    public override function onEnd(): Void {
        super.onEnd();
        Boot.ME.slowMo(0.25, 0.8, null, null);
        this.owner._level.fx.customMask(5417449, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        var fx3: Fx = this.owner._level.fx;
        var owner7: Entity = this.owner;
        var ownerX: Float = (owner7.cx + owner7.xr) * 24.0;
        var owner2: Entity = this.owner;
        var ownerCenterY: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        fx3.dispShockWave(ownerX, ownerCenterY, cast(itemData.props.distance, Float) * 24.0, null, null);
        var fx2: Fx = this.owner._level.fx;
        var owner8: Entity = this.owner;
        var ownerX2: Float = (owner8.cx + owner8.xr) * 24.0;
        var owner3: Entity = this.owner;
        var ownerCenterY2: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        fx2.shockwave(ownerX2, ownerCenterY2, cast(itemData2.props.distance, Float) * 24.0);
        var ownerCx: Int = this.owner.cx;
        var ownerCy: Int = this.owner.cy;
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (item5.getItemData());
        }
        Bresenham.iterateDisc(ownerCx, ownerCy, Std.int(cast(itemData3.props.distance, Float)), function(x: Int, y: Int) {
            var levelMap: LevelMap = this.owner._level.map;
            var flag: Bool;
            if (levelMap.hasColl(x, y + 1)) {
                var levelMap: LevelMap = this.owner._level.map;
                flag = !(levelMap.hasColl(x, y));
            } else {
                flag = false;
            }
            if (flag) {
                this.owner._level.fx.shockwaveGroundSmoke((x + 0.5) * 24.0, (y + 1) * 24, (x < this.owner.cx ? -1 : 1));
            }
        });
        var owner9: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner9._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner9._team;
            e = team.opponentsIterator.reset(team);
        }
        var ang: Float;
        var atk: tool.atk.AttackData;
        while (e.hasNext()) {
            var e: Entity = e.next();
            var isSuccess: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner)) {
                var owner5: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner5.cx + owner5.xr - (e.cx + e.xr);
                        var dy = owner5.cy + owner5.yr - half * owner5.hei - (e.cy + e.yr - half * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData4: Data.Item;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item6: tool.InventItem = this.item;
                    itemData4 = (item6.getItemData());
                }
                isSuccess = dist <= cast(itemData4.props.distance, Float);
            } else {
                isSuccess = false;
            }
            var tr0_var361_2: Bool;
            if (isSuccess) {
                var levelMap: LevelMap = this.owner._level.map;
                var e11Cx3: Int = e.cx;
                var e11Cy3: Int = e.cy;
                isSuccess = !(e11Cx3 >= 0 && e11Cx3 < levelMap.wid && e11Cy3 >= 0 && e11Cy3 < levelMap.hei)
                    || levelMap.collisions[e11Cx3 + e11Cy3 * levelMap.wid] & 1 != 0;
                if (!isSuccess) {
                    var owner11: Entity = this.owner;
                    tr0_var361_2 = owner11.sightCheck(e);
                } else {
                    isSuccess = true;
                    tr0_var361_2 = isSuccess;
                }
            } else {
                isSuccess = false;
                tr0_var361_2 = isSuccess;
            }
            if (tr0_var361_2) {
                var owner12: Entity = this.owner;
                var item7: tool.InventItem = this.item;
                var itemData5: Data.Item;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item8: tool.InventItem = this.item;
                    itemData5 = (item8.getItemData());
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner12, item7, itemData5.props.power);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e);
                isSuccess = a.isSuccess();
                if (isSuccess) {
                    e.setAffectS(17, 5.0);
                    var itemData6: Data.Item;
                    if (this.item == null) {
                        itemData6 = null;
                    } else {
                        var item9: tool.InventItem = this.item;
                        itemData6 = (item9.getItemData());
                    }
                    e.setAffectS(8, cast(itemData6.props.duration, Float) * e.getDiminishingFactor(22, 3, 10, null));
                    var itemData7: Data.Item;
                    if (this.item == null) {
                        itemData7 = null;
                    } else {
                        var item10: tool.InventItem = this.item;
                        itemData7 = (item10.getItemData());
                    }
                    var propsPower2: Dynamic = itemData7.props.power2;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var propsPower: Float;
                    if (propsPower2 == null) {
                        propsPower = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(propsPower2);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                propsPower = cast(propsPower2, Float);
                            case TBool:
                                propsPower = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = propsPower2;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        propsPower = trR0_var15[0];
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
                                        propsPower = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        propsPower = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            propsPower = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            propsPower = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                            default:
                                propsPower = 0.0;
                        }
                    }
                    e.setAffectS(104, 0.66, Const.scaleHeroValueToTier(propsPower, this.tier) * (1.0 + this.item.getDamageBonus()), null);
                    if (a.hasAffix("SuperBump")) {
                        var owner13: Entity = this.owner;
                        var dir = e == null ? owner13.dir : ((owner13.cx + owner13.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                        var itemData8: Data.Item;
                        if (this.item == null) {
                            itemData8 = null;
                        } else {
                            var item12: tool.InventItem = this.item;
                            itemData8 = (item12.getItemData());
                        }
                        var value7: Float = dir * cast(itemData8.props.bump, Float);
                        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                        var get2: Dynamic = dataAffix.byId.get("SuperBump");
                        var affix: Data.Affix = get2;
                        var value8: Float = value7 * cast(affix.props.multiplier, Float) * 1.3;
                        var negRand: Float = -(0.2 + Math.random() * 0.2);
                        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                        var get3: Dynamic = dataAffix2.byId.get("SuperBump");
                        var affix2: Data.Affix = get3;
                        e.bump(value8, negRand * cast(affix2.props.radius, Float) * 1.1, null);
                    } else {
                        var owner14: Entity = this.owner;
                        var dir2 = e == null ? owner14.dir : ((owner14.cx + owner14.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
                        var itemData9: Data.Item;
                        if (this.item == null) {
                            itemData9 = null;
                        } else {
                            var item13: tool.InventItem = this.item;
                            itemData9 = (item13.getItemData());
                        }
                        e.bump(dir2 * cast(itemData9.props.bump, Float), -(0.2 + Math.random() * 0.2), null);
                    }
                } else {
                    var owner15: Entity = this.owner;
                    e.bump((e == null ? owner15.dir : ((owner15.cx + owner15.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * 0.1, 0.0, null);
                }
            }
        }
        var isSuccess: Bool;
        if (this.owner._level != null) {
            var gen: Null<Int> = null;
            var loot: Null<Int> = null;
            var n: Null<Int> = 5;
            var meta: Null<Int> = null;
            var visual: Null<Int> = null;
            var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
            isSuccess = gen != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(gen, Int) != 0 : loot != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(loot, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : meta != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(meta, Int) != 0 : visual == null
                || infosFlagsProps.visualFlags.toInt() & 1 << cast(visual, Int) != 0;
        } else {
            isSuccess = false;
        }
        if (isSuccess) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner4: Entity = this.owner;
                var dist: Float;
                if (entity == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (entity == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner4.cx + owner4.xr - (entity.cx + entity.xr);
                        var dy = owner4.cy + owner4.yr - half * owner4.hei - (entity.cy + entity.yr - half * entity.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData10: Data.Item;
                if (this.item == null) {
                    itemData10 = null;
                } else {
                    var item14: tool.InventItem = this.item;
                    itemData10 = (item14.getItemData());
                }
                if (cast(itemData10.props.distance, Float) >= dist) {
                    var owner6: en.Hero = (cast this.owner : en.Hero);
                    var itemData11: Data.Item;
                    if (this.item == null) {
                        itemData11 = null;
                    } else {
                        var item15: tool.InventItem = this.item;
                        itemData11 = (item15.getItemData());
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, itemData11.props.power, null, entity);
                }
            }
        }
        for (e in this.owner._level.getEntities(en.Grenade)) {
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner) && this.owner.isOpponent(e)) {
                for (g in e.counter(this.item, this.tier, false)) {
                    var owner17: Entity = this.owner;
                    g.dx = (e == null ? owner17.dir : ((owner17.cx + owner17.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
            }
        }
        for (e in this.owner._level.getEntities(en.Bullet)) {
            var flag2: Bool;
            if (e.life > 0 && !e.destroyed && this.owner.isOpponent(e)) {
                var owner18: Entity = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = owner18.cx + owner18.xr - (e.cx + e.xr);
                        var dy = owner18.cy + owner18.yr - half * owner18.hei - (e.cy + e.yr - half * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var itemData12: Data.Item;
                if (this.item == null) {
                    itemData12 = null;
                } else {
                    var item17: tool.InventItem = this.item;
                    itemData12 = (item17.getItemData());
                }
                flag2 = dist <= cast(itemData12.props.distance, Float) * 1.5;
            } else {
                flag2 = false;
            }
            if (flag2 && !e.noCounterBullet) {
                var owner19: Entity = this.owner;
                if (e == null) {
                    ang = 0.0;
                } else {
                    ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner19.cx + owner19.xr) * 24.0);
                }
                var owner20: Entity = this.owner;
                var itemData13: Data.Item;
                if (this.item == null) {
                    itemData13 = null;
                } else {
                    var item18: tool.InventItem = this.item;
                    itemData13 = (item18.getItemData());
                }
                var propsPower3: Dynamic = itemData13.props.power3;
                atk = tool.atk.AttackUtils.createFromHero(owner20, propsPower3, this.tier);
                var b: en.bu.CounteredBullet = new en.bu.CounteredBullet(this.owner, e, atk, ang, 1.0, 4361932);
                b.init();
                var pierceCount: Int = b.pierceCount + 1;
                b.pierceCount = pierceCount;
                e.destroy();
            }
        }
        FlashLight.create(this.owner._level, this.owner.get_shootX(), this.owner.get_shootY(), 826611, 48.0, 0.8, null, null);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_denialwave, null, null, null);
    }
}
