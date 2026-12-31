// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class Taunt extends Power {
    public static var VOLTEDIVIDER: Float = 4.0;
    public static var SPEEDMULTIPLIER: Float = 1.5;
    public static var TPCHARGE: Float = 0.25;
    public static var CASTSPEEDMULT: Float = 1.5;
    public static var COOLDOWNSPEEDMULT: Float = 2.0;
    public static var DMGMULT: Float = 0.5;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        owner2.setAffectS(63, cast(itemData.props.duration, Float));
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        pow.Taunt.VOLTEDIVIDER = cast(itemData2.props.speed2, Float);
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (cast item5.getItemData());
        }
        pow.Taunt.SPEEDMULTIPLIER = cast(itemData3.props.speed, Float);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (cast item6.getItemData());
        }
        pow.Taunt.TPCHARGE = cast(itemData4.props.duration3, Float);
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            itemData5 = (cast item7.getItemData());
        }
        pow.Taunt.CASTSPEEDMULT = cast(itemData5.props.castTime, Float);
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            itemData6 = (cast item8.getItemData());
        }
        pow.Taunt.COOLDOWNSPEEDMULT = cast(itemData6.props.cooldown, Float);
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            itemData7 = (cast item9.getItemData());
        }
        pow.Taunt.DMGMULT = cast(itemData7.props.prct, Float);
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(10);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT.get("POW_TAUNT_1 || Taunt pow 1",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("POW_TAUNT_2 || Taunt pow 2",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("POW_TAUNT_3 || Taunt pow 3",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("POW_TAUNT_4 || Taunt pow 4",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("POW_TAUNT_5 || Taunt pow 5",null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6.get("POW_TAUNT_6 || Taunt pow 6",null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7.get("POW_TAUNT_7 || Taunt pow 7",null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8.get("POW_TAUNT_8 || Taunt pow 8",null);
        var langT9: GetText = Lang.t;
        nativeArray[8] = langT9.get("POW_TAUNT_9 || Taunt pow 9",null);
        var langT10: GetText = Lang.t;
        nativeArray[9] = langT10.get("POW_TAUNT_10 || Taunt pow 10",null);
        var taunts: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        var owner3: Entity = this.owner;
        var random: Int = Std.random(taunts.length - 1 + 1);
        var n: Null<Int> = 13369344;
        if (n == null) {
            n = 16777215;
        }
        if (owner3.life > 0 && !owner3.destroyed) {
            owner3.say(taunts[random], null, null, null);
            if (owner3.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = owner3.cd;
                var cd3: tool.Cooldown;
                cd3 = owner3.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = owner3.cd.fastCheck.get(owner3.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd2.setF("keepSaying", frames / owner3.cd.baseFps * 0.7 * cd3.baseFps, false);
                owner3.lastSay.hideBg();
                owner3.lastSay.tf.set_textColor(cast(n, Int));
            }
        }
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
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        owner.lockControlsS(cast(itemData2.props.duration, Float));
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
        var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("prepare"));
        if (toolCdInst == null || !(frames < toolCdInst.frames)) {
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    cd2.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    cd2.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(-2017460224, frames);
                    cd2.fastCheck.set(cd2.key("prepare"), cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item.hasAffix("Grenade")) {
            (cast this.owner : en.Hero).createGrenadeFromAffix(this.item);
        }
        var anims: Array<String> = ["fuckOffFast", "grimace", "spanking", "mockery"];
        (cast this.owner : en.Hero).spr.get_anim().play(ArrayStd.getRandom((cast anims : Array<Dynamic>), null), null, null);
    }

    public function playEffect(): Void {
        for (m in this.getAllTauntedEnnemies()) {
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem;
                item = this.item;
                itemData = (cast item.getItemData());
            }
            var duration: Float;
            duration = super.getModifiedDuration(cast(itemData.props.duration2, Float));
            m.setAffectS(85, duration);
            m.addAllAffixesFrom(this.item, duration);
            var mCd: tool.Cooldown;
            mCd = m.cd;
            var frames: Float;
            frames = Math.ffloor(duration * m.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
            fastCheck = mCd.fastCheck;
            var toolCdInst: tool.Cooldown.ToolCdInst;
            toolCdInst = mCd.fastCheck.get(mCd.key("taunted"));
            if (toolCdInst != null && frames < toolCdInst.frames && false) {
            } else {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        mCd.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        mCd.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(58720256, frames);
                        mCd.fastCheck.set(mCd.key("taunted"), cdInst);
                        mCd.cdList.push(cdInst);
                    }
                }
            }
            m.setNemesisTarget(this.owner);
            this.owner._level.fx.eliteWakeUp((m.cx + m.xr) * 24.0, (m.cy + m.yr) * 24.0 - m.hei * 0.5, null, null);
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = hxd.Res.sfx.active.active_flask_use;
        var owner2: en.Hero = (cast this.owner : en.Hero);
        var owner3: en.Hero = (cast this.owner : en.Hero);
        lAudio.playEventAt(loadCache, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
    }

    public function getAllTauntedEnnemies(): Array<en.Mob> {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
        var troll: Bool = this.item.hasAffix("Troll");
        for (m in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (m.life > 0 && !m.destroyed && this.owner.isOpponent(m)) {
                var owner2: Entity;
                owner2 = this.owner;
                var dist: Float;
                if (m == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (m == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = owner2.cx;
                        var cx2: Float;
                        cx2 = owner2.cx;
                        var xr2: Float;
                        xr2 = owner2.xr;
                        var value3: Float;
                        value3 = cx2 + owner2.xr;
                        var mCx: Int;
                        mCx = m.cx;
                        var mCx2: Float;
                        mCx2 = m.cx;
                        var mXr: Float;
                        mXr = m.xr;
                        var value4: Float;
                        value4 = value3 - (mCx2 + m.xr);
                        var cy2: Int;
                        cy2 = owner2.cy;
                        var cy3: Float;
                        cy3 = owner2.cy;
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var value5: Float;
                        value5 = cy3 + owner2.yr;
                        var hei2: Float;
                        hei2 = owner2.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * owner2.hei;
                        var mCy: Int;
                        mCy = m.cy;
                        var mCy2: Float;
                        mCy2 = m.cy;
                        var mYr: Float;
                        mYr = m.yr;
                        var value7: Float;
                        value7 = mCy2 + m.yr;
                        var mHei: Float;
                        mHei = m.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * m.hei;
                        distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    dist = Math.sqrt(distSq);
                }
                var radius: Float;
                if (troll) {
                    var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataAffix = Data.affix;
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataAffix.byId;
                    var affix: Rows.AffixRow;
                    affix = dataAffix.byId.get("Troll");
                    var props2: Rows.AffixRowProps;
                    props2 = affix.props;
                    radius = cast(affix.props.radius, Float);
                } else {
                    var itemData: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item: tool.InventItem;
                        item = this.item;
                        if (item._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind: tool.InventItemKind;
                            kind = item.kind;
                            var kindId: String;
                            switch (kind) {
                                case Weapon(id):
                                    kindId = id;
                                case Active(id):
                                    kindId = id;
                                case Talisman(id):
                                    kindId = id;
                                case BagItem(id):
                                    kindId = id;
                                case __D_Passive:
                                    kindId = null;
                                case Consumable(id):
                                    kindId = id;
                                case PreciousLoot(id):
                                    kindId = id;
                                case Meta(id):
                                    kindId = id;
                                case Perk(id):
                                    kindId = id;
                                case Skin(id):
                                    kindId = id;
                                case Head(id):
                                    kindId = id;
                                case Aspect(id):
                                    kindId = id;
                                case BossRushStatueUnlock(id):
                                    kindId = id;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem.byId;
                            item._itemData = dataItem.byId.get(kindId);
                        }
                        itemData = (cast item._itemData);
                    }
                    var props3: Rows.ItemRowProps;
                    props3 = itemData.props;
                    radius = cast(itemData.props.range, Float);
                }
                flag = dist < radius;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var owner3: Entity;
                owner3 = this.owner;
                var dir: Int;
                if (m == null) {
                    dir = owner3.dir;
                } else {
                    var cx4: Int;
                    cx4 = owner3.cx;
                    var cx5: Float;
                    cx5 = owner3.cx;
                    var xr3: Float;
                    xr3 = owner3.xr;
                    var value9: Float;
                    value9 = cx5 + owner3.xr;
                    var mCx3: Int;
                    mCx3 = m.cx;
                    var mCx4: Float;
                    mCx4 = m.cx;
                    var mXr2: Float;
                    mXr2 = m.xr;
                    if ((mCx4 + m.xr) * 24.0 < value9 * 24.0) {
                        dir = -1;
                    } else {
                        dir = 1;
                    }
                }
                flag2 = dir == this.owner.dir || troll;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2 && m.canBeDetected()) {
                var owner4: Entity;
                owner4 = this.owner;
                var viewport: Viewport;
                viewport = this.owner._level.viewport;
                var mCx5: Int;
                mCx5 = m.cx;
                var mCx6: Float;
                mCx6 = m.cx;
                var mXr3: Float;
                mXr3 = m.xr;
                var value10: Float;
                value10 = (mCx6 + m.xr) * 24.0;
                var x2: Float;
                x2 = viewport.x;
                var diff: Float;
                diff = value10 - viewport.x;
                var absDiff: Float;
                absDiff = (diff < 0.0 ? -diff : diff);
                var wid5: Int;
                wid5 = viewport.wid;
                if (viewport.wid >> 1 >= absDiff) {
                    var mCy3: Int;
                    mCy3 = m.cy;
                    var mCy4: Float;
                    mCy4 = m.cy;
                    var mYr2: Float;
                    mYr2 = m.yr;
                    var value13: Float;
                    value13 = (mCy4 + m.yr) * 24.0;
                    var mHei2: Float;
                    mHei2 = m.hei;
                    var value14: Float;
                    value14 = value13 - m.hei * 0.5;
                    var y2: Float;
                    y2 = viewport.y;
                    var diff: Float;
                    diff = value14 - viewport.y;
                    var absDiff: Float;
                    absDiff = (diff < 0.0 ? -diff : diff);
                    var hei3: Int;
                    hei3 = viewport.hei;
                    flag3 = absDiff <= viewport.hei >> 1;
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var owner5: Entity;
                owner5 = this.owner;
                var flag5: Bool;
                if (!Std.is(m, en.inter.Door) && !Std.is(m, en.active.EtheralDoorSocle)) {
                    flag5 = false;
                } else {
                    var levelMap: LevelMap = (owner5._level == null ? null : owner5._level.map);
                    var mCx7: Int;
                    mCx7 = m.cx;
                    var mCy5: Int;
                    mCy5 = m.cy;
                    if (mCx7 >= 0 && mCx7 < levelMap.wid && mCy5 >= 0 && mCy5 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag5 = levelMap.collisions[mCx7 + mCy5 * levelMap.wid] & 1 != 0;
                    } else {
                        flag5 = true;
                    }
                }
                if (flag5) {
                    var mCx8: Int;
                    mCx8 = m.cx;
                    var leftMCx: Int;
                    leftMCx = m.cx - 1;
                    var mCy6: Int;
                    mCy6 = m.cy;
                    flag4 = owner5.sightCheckCase(leftMCx, m.cy, (null : Null<Int>)) || owner5.sightCheckCase(m.cx + 1, m.cy, (null : Null<Int>));
                } else {
                    var cx6: Int;
                    cx6 = owner5.cx;
                    var cx7: Float;
                    cx7 = owner5.cx;
                    var xr4: Float;
                    xr4 = owner5.xr;
                    var cx: Int;
                    cx = Std.int((cx7 + owner5.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = owner5.cy;
                    var cy5: Float;
                    cy5 = owner5.cy;
                    var yr3: Float;
                    yr3 = owner5.yr;
                    var value17: Float;
                    value17 = (cy5 + owner5.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner5.hei;
                    var n3: Int;
                    n3 = Std.int((value17 - owner5.hei * 0.5) / 24.0);
                    var mCx9: Int;
                    mCx9 = m.cx;
                    var mCx10: Float;
                    mCx10 = m.cx;
                    var mXr4: Float;
                    mXr4 = m.xr;
                    var cx2: Int;
                    cx2 = Std.int((mCx10 + m.xr) * 24.0 / 24.0);
                    var mCy7: Int;
                    mCy7 = m.cy;
                    var mCy8: Float;
                    mCy8 = m.cy;
                    var mYr3: Float;
                    mYr3 = m.yr;
                    var value18: Float;
                    value18 = (mCy8 + m.yr) * 24.0;
                    var mHei3: Float;
                    mHei3 = m.hei;
                    var n5: Int;
                    n5 = Std.int((value18 - m.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = cx;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = cx2;
                        var n9: Int;
                        n9 = n5;
                        var levelMap2: LevelMap = (owner5._level == null ? null : owner5._level.map);
                        var levelMap3: LevelMap;
                        var flag6: Bool;
                        if (cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                            var flag7: Bool;
                            if (cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag7 = levelMap2.collisions[cx + n3 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag7 = true;
                            }
                            if (flag7) {
                                var wid6: Int;
                                wid6 = levelMap2.wid;
                                if (levelMap2.collisions[cx + n3 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (owner5._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner5._level.map;
                                        }
                                        if ((cx >= 0 && cx < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[cx + n3 * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(cx, n3 + 1)) {
                                                flag6 = ({ var probeY: Int = n3 - 1; cx >= 0 && cx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[cx + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (owner5._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner5._level.map;
                                }
                                if ((cx >= 0 && cx < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[cx + n3 * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(cx, n3 + 1)) {
                                        flag6 = ({ var probeY: Int = n3 - 1; cx >= 0 && cx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[cx + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        }
                        var flag8: Bool;
                        if (!flag6) {
                            var levelMap4: LevelMap = (owner5._level == null ? null : owner5._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid7: Int;
                            wid7 = levelMap4.wid;
                            var cellIdx: Int;
                            cellIdx = cx + n3 * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap4.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            var levelMap5: LevelMap = (owner5._level == null ? null : owner5._level.map);
                            var levelMap6: LevelMap;
                            var flag10: Bool;
                            if (cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                var flag11: Bool;
                                if (cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    flag11 = levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag11 = true;
                                }
                                if (flag11) {
                                    var wid9: Int;
                                    wid9 = levelMap5.wid;
                                    if (levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = owner5._level.map;
                                            }
                                            if ((cx2 >= 0 && cx2 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[cx2 + n5 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(cx2, n5 + 1)) {
                                                    flag10 = ({ var probeY: Int = n5 - 1; cx2 >= 0 && cx2 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[cx2 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner5._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner5._level.map;
                                    }
                                    if ((cx2 >= 0 && cx2 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[cx2 + n5 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(cx2, n5 + 1)) {
                                            flag10 = ({ var probeY: Int = n5 - 1; cx2 >= 0 && cx2 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[cx2 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            }
                            var flag12: Bool;
                            if (!flag10) {
                                var levelMap7: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid10: Int;
                                wid10 = levelMap7.wid;
                                var cellIdx: Int;
                                cellIdx = cx2 + n5 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            flag9 = !flag12;
                        } else {
                            flag9 = true;
                        }
                        if (flag9) {
                            flag4 = false;
                        } else {
                            var diff: Int;
                            diff = n5 - n3;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var flag13: Bool;
                            flag13 = absDiff > absDx;
                            if (flag13) {
                                n6 = n3;
                                n7 = cx;
                                n8 = n5;
                                n9 = cx2;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var diff2: Int;
                            diff2 = n8 - n6;
                            var diff3: Int;
                            diff3 = n9 - n7;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n22: Int;
                            n22 = Math.floor(diff2 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag14: Bool;
                            flag14 = true;
                            if (flag13) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                    var levelMap9: LevelMap;
                                    var flag15: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag16: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag16 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag16 = true;
                                        }
                                        if (flag16) {
                                            var wid11: Int;
                                            wid11 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner5._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = owner5._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag15 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag15 = true;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = owner5._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag15 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag15 = true;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    }
                                    var flag17: Bool;
                                    if (!flag15) {
                                        var levelMap10: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid12: Int;
                                        wid12 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n23 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag14 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                    var levelMap12: LevelMap;
                                    var flag18: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag19: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            flag19 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag19 = true;
                                        }
                                        if (flag19) {
                                            var wid14: Int;
                                            wid14 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (owner5._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = owner5._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag18 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag18 = true;
                                                        }
                                                    } else {
                                                        flag18 = false;
                                                    }
                                                } else {
                                                    flag18 = false;
                                                }
                                            } else {
                                                flag18 = true;
                                            }
                                        } else {
                                            flag18 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (owner5._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = owner5._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag18 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag18 = true;
                                                }
                                            } else {
                                                flag18 = false;
                                            }
                                        } else {
                                            flag18 = false;
                                        }
                                    }
                                    var flag20: Bool;
                                    if (!flag18) {
                                        var levelMap13: LevelMap = (owner5._level == null ? null : owner5._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid15: Int;
                                        wid15 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n23 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag14 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n22 - absDiff3;
                                    n22 = diff;
                                    if (diff < 0) {
                                        n23 += n24;
                                        n22 += diff2;
                                    }
                                }
                            }
                            flag4 = flag14;
                        }
                    } else {
                        var n31: Int;
                        n31 = cx;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = cx2;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner5.isPositionEmptyWithoutOneWay : owner5.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(cx, n3) && isPositionEmptyWithoutOneWay(cx2, n5)) {
                            var diff: Int;
                            diff = n5 - n3;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var flag21: Bool;
                            flag21 = absDiff > absDx;
                            if (flag21) {
                                n31 = n3;
                                n32 = cx;
                                n33 = n5;
                                n34 = cx2;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var diff2: Int;
                            diff2 = n33 - n31;
                            var diff3: Int;
                            diff3 = n34 - n32;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n45: Int;
                            n45 = Math.floor(diff2 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag22: Bool;
                            flag22 = true;
                            if (flag21) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n45 - absDiff3;
                                    n45 = diff;
                                    if (diff < 0) {
                                        n46 += n47;
                                        n45 += diff2;
                                    }
                                }
                            }
                            flag4 = flag22;
                        } else {
                            flag4 = false;
                        }
                    }
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                mobs.push(m);
            }
        }
        return mobs;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "prepare") {
            this.playEffect();
        }
    }
}
