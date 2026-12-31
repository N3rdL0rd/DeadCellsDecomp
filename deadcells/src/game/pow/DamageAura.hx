// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class DamageAura extends Power {
    public var parts: Array<HSprite>;
    @:s public var ang: Float = 0.0;
    @:s public var distScale: Float = 0.0;
    @:s public var range: Float;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var itemData2: Rows.ItemRow2;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam96):
                        enumParam = enumParam96;
                    case Active(enumParam97):
                        enumParam = enumParam97;
                    case Talisman(enumParam98):
                        enumParam = enumParam98;
                    case BagItem(enumParam99):
                        enumParam = enumParam99;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam100):
                        enumParam = enumParam100;
                    case PreciousLoot(enumParam101):
                        enumParam = enumParam101;
                    case Meta(enumParam102):
                        enumParam = enumParam102;
                    case Perk(enumParam103):
                        enumParam = enumParam103;
                    case Skin(enumParam104):
                        enumParam = enumParam104;
                    case Head(enumParam105):
                        enumParam = enumParam105;
                    case Aspect(enumParam106):
                        enumParam = enumParam106;
                    case BossRushStatueUnlock(enumParam107):
                        enumParam = enumParam107;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        super.setDurationS(super.getModifiedDuration(cast(itemData.props.duration, Float)));
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam108):
                        enumParam = enumParam108;
                    case Active(enumParam109):
                        enumParam = enumParam109;
                    case Talisman(enumParam110):
                        enumParam = enumParam110;
                    case BagItem(enumParam111):
                        enumParam = enumParam111;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam112):
                        enumParam = enumParam112;
                    case PreciousLoot(enumParam113):
                        enumParam = enumParam113;
                    case Meta(enumParam114):
                        enumParam = enumParam114;
                    case Perk(enumParam115):
                        enumParam = enumParam115;
                    case Skin(enumParam116):
                        enumParam = enumParam116;
                    case Head(enumParam117):
                        enumParam = enumParam117;
                    case Aspect(enumParam118):
                        enumParam = enumParam118;
                    case BossRushStatueUnlock(enumParam119):
                        enumParam = enumParam119;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        this.range = cast(itemData2.props.distance, Float) * 24.0;
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_laceration.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.5, null, null);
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
                var level2: pr.Level;
                level2 = this.owner._level;
                var fx2: Fx;
                fx2 = level2.fx;
                level2.fx.smallIceExplosion(e.x, e.y, 8560063);
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_laceration_end.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
        var flag: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        var itemData2: Rows.ItemRow2;
        super.postUpdate();
        if (this.parts == null) {
            this.parts = ([] : Array<HSprite>);
        }
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            flag = true;
        } else {
            cd2._setF(423624704, value, false);
            flag = false;
        }
        if (!flag) {
            this.owner._level.fx.damageAura(this.owner, this.range, 7961032, 0.3);
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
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
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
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
                var n2: Null<Int> = n;
                var rtSpriteSmooth: Null<Bool> = null;
                if (n2 == null) {
                    n2 = 0;
                }
                var hSprite: HSprite = new HSprite(assetsGameElements, "auraShard", n2);
                if (rtSpriteParent != null) {
                    rtSpriteParent.addChild(hSprite);
                }
                var pivot: SpritePivot = hSprite.pivot;
                pivot.centerFactorX = 0.0;
                pivot.centerFactorY = 0.0;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                if (rtSpriteSmooth != null) {
                    hSprite.smooth = rtSpriteSmooth;
                }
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
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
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
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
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
            var e1: Entity;
            e1 = e.next();
            var owner5: Entity = this.owner;
            var e1CanBeHitBy: Bool = e1.canBeHitBy(this.owner);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var owner4: Entity = this.owner;
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var cx2: Int;
                    cx2 = owner4.cx;
                    var cx3: Float;
                    cx3 = owner4.cx;
                    var xr2: Float;
                    xr2 = owner4.xr;
                    var value2: Float;
                    value2 = (cx3 + owner4.xr) * 24.0;
                    var cy2: Int;
                    cy2 = owner4.cy;
                    var cy3: Float;
                    cy3 = owner4.cy;
                    var yr2: Float;
                    yr2 = owner4.yr;
                    var value3: Float;
                    value3 = (cy3 + owner4.yr) * 24.0;
                    var hei2: Float;
                    hei2 = owner4.hei;
                    var value4: Float;
                    value4 = value3 - owner4.hei * 0.5;
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var e1Xr: Float;
                    e1Xr = e1.xr;
                    var value5: Float;
                    value5 = (e1Cx2 + e1.xr) * 24.0;
                    var e1Cy2: Int;
                    e1Cy2 = e1.cy;
                    var e1Cy3: Float;
                    e1Cy3 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var value6: Float;
                    value6 = (e1Cy3 + e1.yr) * 24.0;
                    var e1Hei: Float;
                    e1Hei = e1.hei;
                    var value7: Float;
                    value7 = e1.hei * 0.5;
                    value = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - (value6 - value7)) * (value4 - (value6 - value7)));
                }
                var e1Radius: Float = e1.radius;
                flag = value <= this.range + e1.radius * 0.8;
            } else {
                flag = false;
            }
            var tr0_var361_2: Bool;
            if (flag && !e1.cd.fastCheck.exists(-1986002944)) {
                var owner7: Entity = this.owner;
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
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = owner7;
                var tr0_var13: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    if (owner7._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = owner7._level.map;
                    }
                    var tr0_eCx: Int = e1.cx;
                    var tr0_eCy: Int = e1.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = owner7.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || owner7.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((owner7.cx + owner7.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((owner7.cy + owner7.yr) * 24.0 - owner7.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((owner7 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (owner7 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((owner7 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (owner7 : Entity)._level.map;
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
                            if ((owner7 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (owner7 : Entity)._level.map;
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
                            if ((owner7 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (owner7 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner7 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (owner7 : Entity)._level.map;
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
                                if ((owner7 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (owner7 : Entity)._level.map;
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
                                        if (tr0_rtFlag0) {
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
                                        if (tr0_rtFlag0) {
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
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner7.isPositionEmptyWithoutOneWay : owner7.isPositionEmpty);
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
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var owner8: Entity = this.owner;
                var item3: tool.InventItem = this.item;
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item4.kind;
                        switch (kind2) {
                            case Weapon(enumParam1269):
                                enumParam = enumParam1269;
                            case Active(enumParam1270):
                                enumParam = enumParam1270;
                            case Talisman(enumParam1271):
                                enumParam = enumParam1271;
                            case BagItem(enumParam1272):
                                enumParam = enumParam1272;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1273):
                                enumParam = enumParam1273;
                            case PreciousLoot(enumParam1274):
                                enumParam = enumParam1274;
                            case Meta(enumParam1275):
                                enumParam = enumParam1275;
                            case Perk(enumParam1276):
                                enumParam = enumParam1276;
                            case Skin(enumParam1277):
                                enumParam = enumParam1277;
                            case Head(enumParam1278):
                                enumParam = enumParam1278;
                            case Aspect(enumParam1279):
                                enumParam = enumParam1279;
                            case BossRushStatueUnlock(enumParam1280):
                                enumParam = enumParam1280;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem.byId;
                        item4._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item4._itemData);
                }
                var props2: Rows.ItemRowProps = itemData.props;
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
                            var trR0_var15: Array<Float>;
                            trR0_var15 = propsDps;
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
                            case Weapon(enumParam1281):
                                enumParam = enumParam1281;
                            case Active(enumParam1282):
                                enumParam = enumParam1282;
                            case Talisman(enumParam1283):
                                enumParam = enumParam1283;
                            case BagItem(enumParam1284):
                                enumParam = enumParam1284;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1285):
                                enumParam = enumParam1285;
                            case PreciousLoot(enumParam1286):
                                enumParam = enumParam1286;
                            case Meta(enumParam1287):
                                enumParam = enumParam1287;
                            case Perk(enumParam1288):
                                enumParam = enumParam1288;
                            case Skin(enumParam1289):
                                enumParam = enumParam1289;
                            case Head(enumParam1290):
                                enumParam = enumParam1290;
                            case Aspect(enumParam1291):
                                enumParam = enumParam1291;
                            case BossRushStatueUnlock(enumParam1292):
                                enumParam = enumParam1292;
                        }
                        var byId3: haxe.ds.StringMap<Dynamic>;
                        byId3 = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item5._itemData);
                }
                var props3: Rows.ItemRowProps = itemData2.props;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner8, item3, propsDps3 * cast(itemData2.props.tick, Float));
                a.addTag(14);
                a.addTag(5);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e1);
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1.cd;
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
                            case Weapon(enumParam1293):
                                enumParam = enumParam1293;
                            case Active(enumParam1294):
                                enumParam = enumParam1294;
                            case Talisman(enumParam1295):
                                enumParam = enumParam1295;
                            case BagItem(enumParam1296):
                                enumParam = enumParam1296;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam1297):
                                enumParam = enumParam1297;
                            case PreciousLoot(enumParam1298):
                                enumParam = enumParam1298;
                            case Meta(enumParam1299):
                                enumParam = enumParam1299;
                            case Perk(enumParam1300):
                                enumParam = enumParam1300;
                            case Skin(enumParam1301):
                                enumParam = enumParam1301;
                            case Head(enumParam1302):
                                enumParam = enumParam1302;
                            case Aspect(enumParam1303):
                                enumParam = enumParam1303;
                            case BossRushStatueUnlock(enumParam1304):
                                enumParam = enumParam1304;
                        }
                        var byId4: haxe.ds.StringMap<Dynamic>;
                        byId4 = dataItem3.byId;
                        item6._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData3 = (cast item6._itemData);
                }
                var props4: Rows.ItemRowProps = itemData3.props;
                var propsTick: Float = cast(itemData3.props.tick, Float);
                var baseFps: Float = e1Cd.baseFps;
                var ffloor: Float = Math.ffloor(propsTick * e1Cd.baseFps * 1000.0);
                var frames: Float = ffloor / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = e1Cd2.fastCheck;
                var get2: Dynamic = e1Cd2.fastCheck.get(-1986002944);
                var get3: tool.Cooldown.ToolCdInst = get2;
                if (get3 != null && frames < get3.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        var cdList: Array<tool.Cooldown.ToolCdInst>;
                        cdList = cast e1Cd2.cdList;
                        e1Cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        e1Cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(-1986002944, frames);
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck3 = e1Cd2.fastCheck;
                        e1Cd2.fastCheck.set(-1986002944, cdInst);
                        e1Cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var flag2: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag2 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner3: Entity;
                owner3 = this.owner;
                var value8: Float;
                if (entity == null) {
                    value8 = 99999.0;
                } else {
                    var cx6: Int;
                    cx6 = owner3.cx;
                    var cx7: Float;
                    cx7 = owner3.cx;
                    var xr4: Float;
                    xr4 = owner3.xr;
                    var value9: Float;
                    value9 = (cx7 + owner3.xr) * 24.0;
                    var cy6: Int;
                    cy6 = owner3.cy;
                    var cy7: Float;
                    cy7 = owner3.cy;
                    var yr4: Float;
                    yr4 = owner3.yr;
                    var value10: Float;
                    value10 = (cy7 + owner3.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner3.hei;
                    var value11: Float;
                    value11 = value10 - owner3.hei * 0.5;
                    var entityCx: Int;
                    entityCx = entity.cx;
                    var entityCx2: Float;
                    entityCx2 = entity.cx;
                    var entityXr: Float;
                    entityXr = entity.xr;
                    var value12: Float;
                    value12 = (entityCx2 + entity.xr) * 24.0;
                    var entityCy: Int;
                    entityCy = entity.cy;
                    var entityCy2: Float;
                    entityCy2 = entity.cy;
                    var entityYr: Float;
                    entityYr = entity.yr;
                    var value13: Float;
                    value13 = (entityCy2 + entity.yr) * 24.0;
                    var entityHei: Float;
                    entityHei = entity.hei;
                    var value14: Float;
                    value14 = entity.hei * 0.5;
                    value8 = Math.sqrt((value9 - value12) * (value9 - value12) + (value11 - (value13 - value14)) * (value11 - (value13 - value14)));
                }
                var entityRadius: Float;
                entityRadius = entity.radius;
                if (this.range + entity.radius * 0.8 >= value8) {
                    var owner9: Entity;
                    owner9 = this.owner;
                    var owner6: en.Hero;
                    owner6 = (cast this.owner : en.Hero);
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
                                case Weapon(enumParam1305):
                                    enumParam = enumParam1305;
                                case Active(enumParam1306):
                                    enumParam = enumParam1306;
                                case Talisman(enumParam1307):
                                    enumParam = enumParam1307;
                                case BagItem(enumParam1308):
                                    enumParam = enumParam1308;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1309):
                                    enumParam = enumParam1309;
                                case PreciousLoot(enumParam1310):
                                    enumParam = enumParam1310;
                                case Meta(enumParam1311):
                                    enumParam = enumParam1311;
                                case Perk(enumParam1312):
                                    enumParam = enumParam1312;
                                case Skin(enumParam1313):
                                    enumParam = enumParam1313;
                                case Head(enumParam1314):
                                    enumParam = enumParam1314;
                                case Aspect(enumParam1315):
                                    enumParam = enumParam1315;
                                case BossRushStatueUnlock(enumParam1316):
                                    enumParam = enumParam1316;
                            }
                            var byId5: haxe.ds.StringMap<Dynamic>;
                            byId5 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item7._itemData);
                    }
                    var props5: Rows.ItemRowProps;
                    props5 = itemData4.props;
                    var propsDps2: Dynamic;
                    propsDps2 = itemData4.props.dps;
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
                                var trR1_var15: Array<Float>;
                                trR1_var15 = propsDps2;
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
                            switch (kind6) {
                                case Weapon(enumParam1317):
                                    enumParam = enumParam1317;
                                case Active(enumParam1318):
                                    enumParam = enumParam1318;
                                case Talisman(enumParam1319):
                                    enumParam = enumParam1319;
                                case BagItem(enumParam1320):
                                    enumParam = enumParam1320;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1321):
                                    enumParam = enumParam1321;
                                case PreciousLoot(enumParam1322):
                                    enumParam = enumParam1322;
                                case Meta(enumParam1323):
                                    enumParam = enumParam1323;
                                case Perk(enumParam1324):
                                    enumParam = enumParam1324;
                                case Skin(enumParam1325):
                                    enumParam = enumParam1325;
                                case Head(enumParam1326):
                                    enumParam = enumParam1326;
                                case Aspect(enumParam1327):
                                    enumParam = enumParam1327;
                                case BossRushStatueUnlock(enumParam1328):
                                    enumParam = enumParam1328;
                            }
                            var byId6: haxe.ds.StringMap<Dynamic>;
                            byId6 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item8._itemData);
                    }
                    var props6: Rows.ItemRowProps;
                    props6 = itemData5.props;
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
