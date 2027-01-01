// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import ui.HUD;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Weapon;
import en.Active;

class DamageAura extends Power {
    public var parts: Array<HSprite>;
    @:s public var ang: Float = 0.0;
    @:s public var distScale: Float = 0.0;
    @:s public var range: Float;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData: Data.Item;
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        super.setDurationS(super.getModifiedDuration(cast(itemData.props.duration, Float)));
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        this.range = cast(itemData2.props.distance, Float) * 24.0;
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_laceration, (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.5, null, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().hideIcon();
        }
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

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.parts != null) {
            for (e in this.parts) {
                var level2: pr.Level = this.owner._level;
                var fx2: Fx = level2.fx;
                level2.fx.smallIceExplosion(e.x, e.y, 8560063);
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = hxd.Res.sfx.active.active_laceration_end;
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 0.5, null, null);
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.parts != null) {
            for (e in this.parts) {
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var itemData: Data.Item;
        var itemData2: Data.Item;
        super.postUpdate();
        if (this.parts == null) {
            this.parts = ([] : Array<HSprite>);
        }
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("fx")) {
            flag = true;
        } else {
            cd2.setF("fx", frames, false);
            flag = false;
        }
        if (!flag) {
            this.owner._level.fx.damageAura(this.owner, this.range, 7961032, 0.3);
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        var propsCount: Null<Int> = itemData.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var parts: Array<HSprite> = cast this.parts;
            var n: Int = parts.length;
            var e: HSprite = parts[i];
            if (e == null) {
                var assetsGameElements: SpriteLib = Assets.gameElements;
                var rtSpriteRandom: ((Int) -> Int) = null;
                var rtSpriteParent: h2d.Object = null;
                var rtSpriteZero: Int = 0;
                if (rtSpriteZero < 0 || !assetsGameElements.groups.exists("auraShard") || (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length <= rtSpriteZero) {
                    throw "Unknown group " + "auraShard";
                }
                var rtSpriteRandom2: ((Int) -> Int) = (rtSpriteRandom == null ? Std.random : rtSpriteRandom);
                n = (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length;
                n = rtSpriteRandom2(n);
                var hSprite: HSprite = assetsGameElements.h_get("auraShard", n, rtSpriteParent);
                e = hSprite;
                var ePivot: SpritePivot = e.pivot;
                ePivot.centerFactorX = 0.5;
                ePivot.centerFactorY = 0.5;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                this.owner._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
                this.parts.push(e);
            }
            var a: Float = this.ang + 6.28 * i / this.parts.length;
            var owner2: Entity = this.owner;
            var value2: Float = (owner2.spr != null ? owner2.spr.x : (owner2.cx + owner2.xr) * 24.0);
            var value3: Float = Math.cos(a) * this.range * this.distScale;
            e.x = value2 + value3 * (i % 2 == 0 ? 0.55 : 1.0);
            var owner3: Entity = this.owner;
            var value4: Float = (owner3.spr != null ? owner3.spr.y : (owner3.cy + owner3.yr) * 24.0);
            var value5: Float = value4 - this.owner.hei * 0.5;
            var value6: Float = Math.sin(a) * this.range * this.distScale;
            e.y = value5 + value6 * (i % 2 == 0 ? 0.7 : 1.0);
            e.alpha = (i % 2 == 0 ? 0.6 : 1.0);
            e.rotation = a;
        }
        var value7: Float = (1.0 - this.distScale) * 0.2;
        this.distScale += value7;
        var ang: Float = this.ang;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        this.ang = ang + cast(itemData2.props.speed, Float) * this.owner._level.tmod;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        var enumParam: String;
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var owner5: Entity = this.owner;
            var e1CanBeHitBy: Bool = e2.canBeHitBy(this.owner);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var owner4: Entity = this.owner;
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var cx2: Int = owner4.cx;
                    var cx3: Float = owner4.cx;
                    var xr2: Float = owner4.xr;
                    var value2: Float = (cx3 + owner4.xr) * 24.0;
                    var cy2: Int = owner4.cy;
                    var cy3: Float = owner4.cy;
                    var yr2: Float = owner4.yr;
                    var value3: Float = (cy3 + owner4.yr) * 24.0;
                    var hei2: Float = owner4.hei;
                    var value4: Float = value3 - owner4.hei * 0.5;
                    var e1Cx: Int = e2.cx;
                    var e1Cx2: Float = e2.cx;
                    var e1Xr: Float = e2.xr;
                    var value5: Float = (e1Cx2 + e2.xr) * 24.0;
                    var e1Cy2: Int = e2.cy;
                    var e1Cy3: Float = e2.cy;
                    var e1Yr: Float = e2.yr;
                    var value6: Float = (e1Cy3 + e2.yr) * 24.0;
                    var e1Hei: Float = e2.hei;
                    var value7: Float = e2.hei * 0.5;
                    dist = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - (value6 - value7)) * (value4 - (value6 - value7)));
                }
                var e1Radius: Float = e2.radius;
                flag = dist <= this.range + e2.radius * 0.8;
            } else {
                flag = false;
            }
            var tr0_var361_2: Bool;
            if (flag && !e2.cd.has("dmgAura")) {
                var owner7: Entity = this.owner;
                tr0_var361_2 = owner7.sightCheck(e2);
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var owner8: Entity = this.owner;
                var item3: tool.InventItem = this.item;
                var itemData: Data.Item;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        enumParam = item4.getKindId();
                        var byId2: haxe.ds.StringMap<Dynamic> = dataItem.byId;
                        item4._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (item4._itemData);
                }
                var props2: Data.Item_props = itemData.props;
                var propsDps: Dynamic = itemData.props.dps;
                var propsDps3: Float;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                if (propsDps == null) {
                    propsDps3 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            propsDps3 = cast(propsDps, Float);
                        case TBool:
                            propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float> = propsDps;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    propsDps3 = trR0_var15[0];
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
                                    propsDps3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    propsDps3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        propsDps3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        propsDps3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            enumParam = (propsDps == null ? null : Std.string(propsDps)).substr(1, 999);
                            propsDps3 = cast(Std.parseInt("0x" + enumParam), Int);
                        default:
                            propsDps3 = 0.0;
                    }
                }
                var itemData2: Data.Item;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        enumParam = item5.getKindId();
                        var byId3: haxe.ds.StringMap<Dynamic> = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (item5._itemData);
                }
                var props3: Data.Item_props = itemData2.props;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner8, item3, propsDps3 * cast(itemData2.props.tick, Float));
                a.addTag(14);
                a.addTag(5);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e2);
                var e1Cd2: tool.Cooldown = e2.cd;
                var e1Cd: tool.Cooldown = e2.cd;
                var itemData3: Data.Item;
                if (this.item == null) {
                    itemData3 = null;
                } else {
                    var item6: tool.InventItem = this.item;
                    if (item6._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        enumParam = item6.getKindId();
                        var byId4: haxe.ds.StringMap<Dynamic> = dataItem3.byId;
                        item6._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData3 = (item6._itemData);
                }
                var props4: Data.Item_props = itemData3.props;
                var propsTick: Float = cast(itemData3.props.tick, Float);
                var baseFps: Float = e1Cd.baseFps;
                e1Cd2.setF("dmgAura", propsTick * e1Cd.baseFps, false);
            }
        }
        var flag2: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
            flag2 = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
                || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner3: Entity = this.owner;
                var dist: Float;
                if (entity == null) {
                    dist = 99999.0;
                } else {
                    var cx6: Int = owner3.cx;
                    var cx7: Float = owner3.cx;
                    var xr4: Float = owner3.xr;
                    var value9: Float = (cx7 + owner3.xr) * 24.0;
                    var cy6: Int = owner3.cy;
                    var cy7: Float = owner3.cy;
                    var yr4: Float = owner3.yr;
                    var value10: Float = (cy7 + owner3.yr) * 24.0;
                    var hei4: Float = owner3.hei;
                    var value11: Float = value10 - owner3.hei * 0.5;
                    var entityCx: Int = entity.cx;
                    var entityCx2: Float = entity.cx;
                    var entityXr: Float = entity.xr;
                    var value12: Float = (entityCx2 + entity.xr) * 24.0;
                    var entityCy: Int = entity.cy;
                    var entityCy2: Float = entity.cy;
                    var entityYr: Float = entity.yr;
                    var value13: Float = (entityCy2 + entity.yr) * 24.0;
                    var entityHei: Float = entity.hei;
                    var value14: Float = entity.hei * 0.5;
                    dist = Math.sqrt((value9 - value12) * (value9 - value12) + (value11 - (value13 - value14)) * (value11 - (value13 - value14)));
                }
                var entityRadius: Float = entity.radius;
                if (this.range + entity.radius * 0.8 >= dist) {
                    var owner9: Entity = this.owner;
                    var owner6: en.Hero = (cast this.owner : en.Hero);
                    var itemData4: Data.Item;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            enumParam = item7.getKindId();
                            var byId5: haxe.ds.StringMap<Dynamic> = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (item7._itemData);
                    }
                    var props5: Data.Item_props = itemData4.props;
                    var propsDps2: Dynamic = itemData4.props.dps;
                    var propsDps4: Float;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    if (propsDps2 == null) {
                        propsDps4 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsDps2);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                propsDps4 = cast(propsDps2, Float);
                            case TBool:
                                propsDps4 = (cast(propsDps2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = propsDps2;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        propsDps4 = trR1_var15[0];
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
                                        propsDps4 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        propsDps4 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            propsDps4 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            propsDps4 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                enumParam = (propsDps2 == null ? null : Std.string(propsDps2)).substr(1, 999);
                                propsDps4 = cast(Std.parseInt("0x" + enumParam), Int);
                            default:
                                propsDps4 = 0.0;
                        }
                    }
                    var itemData5: Data.Item;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            enumParam = item8.getKindId();
                            var byId6: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (item8._itemData);
                    }
                    var props6: Data.Item_props = itemData5.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, propsDps4 * cast(itemData5.props.tick, Float), null, entity);
                }
            }
        }
    }

    public override function onHeroLevelChanged(oldLevel: pr.Level): Void {
        super.onHeroLevelChanged(oldLevel);
        if (this.parts != null && this.shouldChangeLevelWithHero()) {
            for (part in this.parts) {
                this.owner._level.scroller.addChildAt(part, Const.DP_FOREGROUND);
            }
        }
    }
}
