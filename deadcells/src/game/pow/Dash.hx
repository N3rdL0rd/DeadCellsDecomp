// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class Dash extends Power {
    public var isDashing: Bool = false;
    public var startCY: Int = 0;
    public var startCX: Int = 0;
    public var startX: Float = 0.0;
    public var startY: Float = 0.0;
    public var range: Float = 0.0;
    public var prevSprX: Float = 0.0;
    public var prevX: Float = -1.0;
    public var didntMoveLastFrame: Bool = false;
    public var dir: Int;
    public var isBack: Bool = false;
    public var predictPixel: Float = 0.0;
    public var predictCase: Float = 0.0;

    public function new(o: Entity, i: tool.InventItem, isBack: Bool) {
        var omitted: Null<Int> = null;
        super(o, i);
        super.setDurationS(99999.0);
        this.isBack = isBack;
        (cast this.owner : en.Hero).disableRepellingForS(0.2, null);
        var id: Int = this.item.permanentId;
        var dir: Int;
        var value: Float;
        if (!isBack) {
            dir = o.dir;
            if (dir == 1) {
                var oCd: tool.Cooldown;
                oCd = o.cd;
                dir = -1975517184 | (id & 2097151);
                oCd._setF(dir, 5.0 * o.cd.baseFps, false);
            } else {
                var oCd2: tool.Cooldown;
                oCd2 = o.cd;
                dir = -1973420032 | (id & 2097151);
                oCd2._setF(dir, 5.0 * o.cd.baseFps, false);
            }
            @:bypassAccessor this.dir = o.dir;
        } else {
            if (o.cd.fastCheck.exists(-1975517184 | (id & 2097151))) {
                var oCd3: tool.Cooldown;
                oCd3 = o.cd;
                var get4: tool.Cooldown.ToolCdInst;
                get4 = oCd3.fastCheck.get(-1975517184 | (id & 2097151));
                if (get4 != null) {
                    oCd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    oCd3.fastCheck.remove(get4.k);
                }
                @:bypassAccessor this.dir = -1;
            } else {
                if (o.cd.fastCheck.exists(-1973420032 | (id & 2097151))) {
                    var oCd4: tool.Cooldown;
                    oCd4 = o.cd;
                    var get5: tool.Cooldown.ToolCdInst;
                    get5 = oCd4.fastCheck.get(-1973420032 | (id & 2097151));
                    if (get5 != null) {
                        oCd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        oCd4.fastCheck.remove(get5.k);
                    }
                    @:bypassAccessor this.dir = 1;
                } else {
                    @:bypassAccessor this.dir = o.dir;
                }
            }
            var newDir: Int = (this.dir >= 0 ? 1 : -1);
            if (o.onDirChange != null && o.dir != newDir) {
                o.onDirChange(newDir);
            }
            @:bypassAccessor o.dir = newDir;
        }
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                switch (item3.kind) {
                    case Weapon(enumParam645):
                        enumParam = enumParam645;
                    case Active(enumParam646):
                        enumParam = enumParam646;
                    case Talisman(enumParam647):
                        enumParam = enumParam647;
                    case BagItem(enumParam648):
                        enumParam = enumParam648;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam649):
                        enumParam = enumParam649;
                    case PreciousLoot(enumParam650):
                        enumParam = enumParam650;
                    case Meta(enumParam651):
                        enumParam = enumParam651;
                    case Perk(enumParam652):
                        enumParam = enumParam652;
                    case Skin(enumParam653):
                        enumParam = enumParam653;
                    case Head(enumParam654):
                        enumParam = enumParam654;
                    case Aspect(enumParam655):
                        enumParam = enumParam655;
                    case BossRushStatueUnlock(enumParam656):
                        enumParam = enumParam656;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        this.range = cast(itemData.props.range, Float);
        var flag: Bool = (o.get_pf() != null) && ((o._level != null) && (((o._level == null ? null : o._level.map)) != null)) && (((o._level == null ? null : o._level.map)).hasColl(o.cx, o.cy + 1) && o.yr >= ((o._level == null ? null : o._level.map)).getGroundYr(o.cx, o.cy, o.xr, o.yr) && o.dy == 0.0
            || !o.ignoreSlopes && Math.abs(o.dy) < 0.1 && ({ var slopeMap: LevelMap = ((o._level == null ? null : o._level.map)); var sx: Int = o.cx; var sy: Int = o.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            var pf: Platform = o.get_pf();
            var cxPlat: Int = o.cx;
            var rang_plat: Int = (this.dir == -1 ? cxPlat - pf.left : pf.left + pf.wid - 1 - cxPlat);
            var flag2: Bool;
            if (rang_plat < this.range) {
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        switch (item4.kind) {
                            case Weapon(enumParam657):
                                enumParam = enumParam657;
                            case Active(enumParam658):
                                enumParam = enumParam658;
                            case Talisman(enumParam659):
                                enumParam = enumParam659;
                            case BagItem(enumParam660):
                                enumParam = enumParam660;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam661):
                                enumParam = enumParam661;
                            case PreciousLoot(enumParam662):
                                enumParam = enumParam662;
                            case Meta(enumParam663):
                                enumParam = enumParam663;
                            case Perk(enumParam664):
                                enumParam = enumParam664;
                            case Skin(enumParam665):
                                enumParam = enumParam665;
                            case Head(enumParam666):
                                enumParam = enumParam666;
                            case Aspect(enumParam667):
                                enumParam = enumParam667;
                            case BossRushStatueUnlock(enumParam668):
                                enumParam = enumParam668;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                }
                flag2 = rang_plat >= cast(itemData2.props.limit, Float) * this.range;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.range = rang_plat;
            }
        }
        var oYr: Float = o.yr;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                switch (item5.kind) {
                    case Weapon(enumParam669):
                        enumParam = enumParam669;
                    case Active(enumParam670):
                        enumParam = enumParam670;
                    case Talisman(enumParam671):
                        enumParam = enumParam671;
                    case BagItem(enumParam672):
                        enumParam = enumParam672;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam673):
                        enumParam = enumParam673;
                    case PreciousLoot(enumParam674):
                        enumParam = enumParam674;
                    case Meta(enumParam675):
                        enumParam = enumParam675;
                    case Perk(enumParam676):
                        enumParam = enumParam676;
                    case Skin(enumParam677):
                        enumParam = enumParam677;
                    case Head(enumParam678):
                        enumParam = enumParam678;
                    case Aspect(enumParam679):
                        enumParam = enumParam679;
                    case BossRushStatueUnlock(enumParam680):
                        enumParam = enumParam680;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        if (oYr < cast(itemData3.props.height, Float)) {
            o.cy -= 1;
            o.yr = 1.0;
        }
        this.startCY = o.cy;
        for (i in 1...Std.int(this.range + 1.0)) {
            var owner5: Entity;
            owner5 = this.owner;
            var levelMap: LevelMap = (owner5._level == null ? null : owner5._level.map);
            var spotK: Int = 3;
            var n: Int;
            n = o.cx + this.dir * i + o.cy * levelMap.wid;
            var flag3: Bool;
            if (n >= levelMap.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = levelMap.fastSpots[n];
                                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
            }
            var hasColl: Bool;
            if (!flag3) {
                var owner2: Entity;
                owner2 = this.owner;
                if (!(((owner2._level == null ? null : owner2._level.map)).hasColl((o.cx + this.dir * i), o.cy))) {
                    var owner3: Entity;
                    owner3 = this.owner;
                    hasColl = ((owner3._level == null ? null : owner3._level.map)).hasColl((o.cx + this.dir * i), (o.cy - 1));
                } else {
                    hasColl = true;
                }
            } else {
                hasColl = false;
            }
            if (hasColl) {
                var canGoThrough: Bool;
                canGoThrough = false;
                if (this.owner._level != null) {
                    for (entity in this.owner._level.listCurrentQuadElements) {
                        if (entity.cx == o.cx + this.dir * i && entity.cy == o.cy) {
                            var canGoThrough2: Bool;
                            if (Std.is(entity, en.inter.BreakableTile)) {
                                var n2: Null<Int>;
                                n2 = 5;
                                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                                var omitted24590: Null<Int> = null;
                                if (omitted24590 != null) {
                                    canGoThrough2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var omitted24858: Null<Int> = null;
                                    canGoThrough2 = (omitted24858 != null ? infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0 : (n2 != null ? infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0 : (omitted != null ? infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0 : omitted == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0)));
                                }
                                canGoThrough = canGoThrough2;
                            } else {
                                canGoThrough2 = false;
                                canGoThrough = false;
                            }
                            if (canGoThrough2) {
                                break;
                            }
                        }
                    }
                }
                if (canGoThrough) {
                    continue;
                }
                var i1_2: Float;
                i1_2 = i;
                i1_2 -= 0.5;
                this.range = i1_2;
                break;
            }
        }
        this.owner._level.fx.playTimeKeeperAttack(o, "kingsBladeFxDash", 1, 16773535, 16530435);
        (cast this.owner : en.Hero).spr.get_anim().play("dash", null, null).loop(null);
        tool.OnionSkin.fromEntity((cast this.owner : en.Hero), null, 16777011, 1.0, 1.0, false);
        if (isBack) {
            var rtPaired26693Obj = this.owner._level.lAudio;
            var rtPaired26693Loader = hxd.Res.get_loader();
            rtPaired26693Obj.playEvent((cast rtPaired26693Loader.loadCache("sfx/enm/enm_berserk_release1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        } else {
            var rtPaired26882Obj = this.owner._level.lAudio;
            var rtPaired26882Loader = hxd.Res.get_loader();
            rtPaired26882Obj.playEvent((cast rtPaired26882Loader.loadCache("sfx/enm/enm_berserk_release2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        this.startCX = o.cx;
        this.startX = (o.cx + o.xr) * 24.0;
        this.startY = (o.cy + o.yr) * 24.0 - o.hei * 0.5;
        (cast this.owner : en.Hero).cancelMainSkills(null);
        (cast this.owner : en.Hero).cancelVelocities();
        var owner6: en.Hero = (cast this.owner : en.Hero);
        var itemData4: Rows.ItemRow2;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                switch (item6.kind) {
                    case Weapon(enumParam681):
                        enumParam = enumParam681;
                    case Active(enumParam682):
                        enumParam = enumParam682;
                    case Talisman(enumParam683):
                        enumParam = enumParam683;
                    case BagItem(enumParam684):
                        enumParam = enumParam684;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam685):
                        enumParam = enumParam685;
                    case PreciousLoot(enumParam686):
                        enumParam = enumParam686;
                    case Meta(enumParam687):
                        enumParam = enumParam687;
                    case Perk(enumParam688):
                        enumParam = enumParam688;
                    case Skin(enumParam689):
                        enumParam = enumParam689;
                    case Head(enumParam690):
                        enumParam = enumParam690;
                    case Aspect(enumParam691):
                        enumParam = enumParam691;
                    case BossRushStatueUnlock(enumParam692):
                        enumParam = enumParam692;
                }
                item6._itemData = dataItem4.byId.get(enumParam);
            }
            itemData4 = (cast item6._itemData);
        }
        owner6.setAffectS(13, cast(itemData4.props.cooldown, Float));
        var owner4: en.Hero = (cast this.owner : en.Hero);
        var itemData5: Rows.ItemRow2;
        if (this.item == null) {
            itemData5 = null;
        } else {
            var item7: tool.InventItem = this.item;
            if (item7._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem5 = Data.item;
                switch (item7.kind) {
                    case Weapon(enumParam693):
                        enumParam = enumParam693;
                    case Active(enumParam694):
                        enumParam = enumParam694;
                    case Talisman(enumParam695):
                        enumParam = enumParam695;
                    case BagItem(enumParam696):
                        enumParam = enumParam696;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam697):
                        enumParam = enumParam697;
                    case PreciousLoot(enumParam698):
                        enumParam = enumParam698;
                    case Meta(enumParam699):
                        enumParam = enumParam699;
                    case Perk(enumParam700):
                        enumParam = enumParam700;
                    case Skin(enumParam701):
                        enumParam = enumParam701;
                    case Head(enumParam702):
                        enumParam = enumParam702;
                    case Aspect(enumParam703):
                        enumParam = enumParam703;
                    case BossRushStatueUnlock(enumParam704):
                        enumParam = enumParam704;
                }
                item7._itemData = dataItem5.byId.get(enumParam);
            }
            itemData5 = (cast item7._itemData);
        }
        owner4.setAffectS(4, cast(itemData5.props.cooldown, Float));
        (cast this.owner : en.Hero).hasGravity = false;
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                switch (item8.kind) {
                    case Weapon(enumParam705):
                        enumParam = enumParam705;
                    case Active(enumParam706):
                        enumParam = enumParam706;
                    case Talisman(enumParam707):
                        enumParam = enumParam707;
                    case BagItem(enumParam708):
                        enumParam = enumParam708;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam709):
                        enumParam = enumParam709;
                    case PreciousLoot(enumParam710):
                        enumParam = enumParam710;
                    case Meta(enumParam711):
                        enumParam = enumParam711;
                    case Perk(enumParam712):
                        enumParam = enumParam712;
                    case Skin(enumParam713):
                        enumParam = enumParam713;
                    case Head(enumParam714):
                        enumParam = enumParam714;
                    case Aspect(enumParam715):
                        enumParam = enumParam715;
                    case BossRushStatueUnlock(enumParam716):
                        enumParam = enumParam716;
                }
                item8._itemData = dataItem6.byId.get(enumParam);
            }
            itemData6 = (cast item8._itemData);
        }
        var propsRange: Null<Float> = itemData6.props.range;
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                switch (item9.kind) {
                    case Weapon(enumParam717):
                        enumParam = enumParam717;
                    case Active(enumParam718):
                        enumParam = enumParam718;
                    case Talisman(enumParam719):
                        enumParam = enumParam719;
                    case BagItem(enumParam720):
                        enumParam = enumParam720;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam721):
                        enumParam = enumParam721;
                    case PreciousLoot(enumParam722):
                        enumParam = enumParam722;
                    case Meta(enumParam723):
                        enumParam = enumParam723;
                    case Perk(enumParam724):
                        enumParam = enumParam724;
                    case Skin(enumParam725):
                        enumParam = enumParam725;
                    case Head(enumParam726):
                        enumParam = enumParam726;
                    case Aspect(enumParam727):
                        enumParam = enumParam727;
                    case BossRushStatueUnlock(enumParam728):
                        enumParam = enumParam728;
                }
                item9._itemData = dataItem7.byId.get(enumParam);
            }
            itemData7 = (cast item9._itemData);
        }
        var frames_needed: Float = cast(propsRange, Float) / cast(itemData7.props.speed, Float);
        var owner7: en.Hero = (cast this.owner : en.Hero);
        var value2: Float = frames_needed / 60.0;
        var itemData8: Rows.ItemRow2;
        if (this.item == null) {
            itemData8 = null;
        } else {
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem8 = Data.item;
                switch (item10.kind) {
                    case Weapon(enumParam729):
                        enumParam = enumParam729;
                    case Active(enumParam730):
                        enumParam = enumParam730;
                    case Talisman(enumParam731):
                        enumParam = enumParam731;
                    case BagItem(enumParam732):
                        enumParam = enumParam732;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam733):
                        enumParam = enumParam733;
                    case PreciousLoot(enumParam734):
                        enumParam = enumParam734;
                    case Meta(enumParam735):
                        enumParam = enumParam735;
                    case Perk(enumParam736):
                        enumParam = enumParam736;
                    case Skin(enumParam737):
                        enumParam = enumParam737;
                    case Head(enumParam738):
                        enumParam = enumParam738;
                    case Aspect(enumParam739):
                        enumParam = enumParam739;
                    case BossRushStatueUnlock(enumParam740):
                        enumParam = enumParam740;
                }
                item10._itemData = dataItem8.byId.get(enumParam);
            }
            itemData8 = (cast item10._itemData);
        }
        owner7.setAffectS(22, value2 + cast(itemData8.props.buff, Float));
        this.isDashing = true;
        if (isBack) {
            Boot.ME.cancelSlowMo();
        }
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).spr.get_anim().stopWithStateAnims();
        (cast this.owner : en.Hero).spr.get_anim().play("dash", null, null);
        if (!this.isBack) {
            (cast this.owner : en.Hero).transformInventoryItem(this.item, null);
            var me: Boot = Boot.ME;
            var itemData: Rows.ItemRow2;
            var enumParam: String;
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
                        case Weapon(enumParam140):
                            enumParam = enumParam140;
                        case Active(enumParam141):
                            enumParam = enumParam141;
                        case Talisman(enumParam142):
                            enumParam = enumParam142;
                        case BagItem(enumParam143):
                            enumParam = enumParam143;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam144):
                            enumParam = enumParam144;
                        case PreciousLoot(enumParam145):
                            enumParam = enumParam145;
                        case Meta(enumParam146):
                            enumParam = enumParam146;
                        case Perk(enumParam147):
                            enumParam = enumParam147;
                        case Skin(enumParam148):
                            enumParam = enumParam148;
                        case Head(enumParam149):
                            enumParam = enumParam149;
                        case Aspect(enumParam150):
                            enumParam = enumParam150;
                        case BossRushStatueUnlock(enumParam151):
                            enumParam = enumParam151;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var commonPropsAutoTransformAfter: Null<Float> = itemData.commonProps.autoTransformAfter;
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
                        case Weapon(enumParam152):
                            enumParam = enumParam152;
                        case Active(enumParam153):
                            enumParam = enumParam153;
                        case Talisman(enumParam154):
                            enumParam = enumParam154;
                        case BagItem(enumParam155):
                            enumParam = enumParam155;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam156):
                            enumParam = enumParam156;
                        case PreciousLoot(enumParam157):
                            enumParam = enumParam157;
                        case Meta(enumParam158):
                            enumParam = enumParam158;
                        case Perk(enumParam159):
                            enumParam = enumParam159;
                        case Skin(enumParam160):
                            enumParam = enumParam160;
                        case Head(enumParam161):
                            enumParam = enumParam161;
                        case Aspect(enumParam162):
                            enumParam = enumParam162;
                        case BossRushStatueUnlock(enumParam163):
                            enumParam = enumParam163;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            me.slowMo(cast(commonPropsAutoTransformAfter, Float), cast(itemData2.props.speed2, Float), true, null);
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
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
                        case Weapon(enumParam164):
                            enumParam = enumParam164;
                        case Active(enumParam165):
                            enumParam = enumParam165;
                        case Talisman(enumParam166):
                            enumParam = enumParam166;
                        case BagItem(enumParam167):
                            enumParam = enumParam167;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam168):
                            enumParam = enumParam168;
                        case PreciousLoot(enumParam169):
                            enumParam = enumParam169;
                        case Meta(enumParam170):
                            enumParam = enumParam170;
                        case Perk(enumParam171):
                            enumParam = enumParam171;
                        case Skin(enumParam172):
                            enumParam = enumParam172;
                        case Head(enumParam173):
                            enumParam = enumParam173;
                        case Aspect(enumParam174):
                            enumParam = enumParam174;
                        case BossRushStatueUnlock(enumParam175):
                            enumParam = enumParam175;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            cd2._setF(-1946157056, cast(itemData3.commonProps.autoTransformAfter, Float) * cd3.baseFps, false);
        }
    }

    public function endDash(): Void {
        var owner2: Entity = this.owner;
        owner2.dx *= 0.3;
        this.isDashing = false;
        (cast this.owner : en.Hero).removeAllAffects(13);
        if (this.isBack) {
            var owner3: Entity = this.owner;
            if (owner3.collisionMode != CollisionMode.Ladder && owner3.collisionMode != CollisionMode.WallGrab) {
                this.owner.hasGravity = true;
            }
            (cast this.owner : en.Hero).removeAllAffects(4);
        }
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (!this.isDashing) {
            return;
        }
        var owner2: Entity = this.owner;
        var value: Float = this.startX - (owner2.cx + owner2.xr) * 24.0;
        var owner3: Entity = this.owner;
        var value2: Float = this.prevX - (owner3.cx + owner3.xr) * 24.0;
        var w: Float = Math.min((value < 0.0 ? -value : value), (value2 < 0.0 ? -value2 : value2)) + 24.0;
        var dashHitArea: tool.Area = new tool.Area(w, (cast this.owner : en.Hero).bodyHei * 24.0);
        dashHitArea.setRelativePos(this.owner, -(w / 2.0) + 12.0, 0.0);
        var owner5: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        var enumParam: String;
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            var flag: Bool;
            if (e2.life > 0 && !e2.destroyed) {
                if (e2.useRectHitbox) {
                    if (dashHitArea.isCircle) {
                        var value3: Float;
                        if (dashHitArea.relativeTo == null) {
                            value3 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo2: Entity;
                            dashHitAreaRelativeTo2 = dashHitArea.relativeTo;
                            var cx2: Int;
                            cx2 = dashHitAreaRelativeTo2.cx;
                            var cx3: Float;
                            cx3 = dashHitAreaRelativeTo2.cx;
                            var xr2: Float;
                            xr2 = dashHitAreaRelativeTo2.xr;
                            var value4: Float;
                            value4 = (cx3 + dashHitAreaRelativeTo2.xr) * 24.0;
                            var dashHitAreaRelativeTo: Entity;
                            dashHitAreaRelativeTo = dashHitArea.relativeTo;
                            value3 = value4 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx: Int;
                        e1Cx = e2.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e2.cx;
                        var e1Xr: Float;
                        e1Xr = e2.xr;
                        var value5: Float;
                        value5 = (e1Cx2 + e2.xr) * 24.0;
                        var e1Radius: Float;
                        e1Radius = e2.radius;
                        var value6: Float;
                        value6 = value5 - e2.radius;
                        var dashHitAreaWidPx: Float;
                        dashHitAreaWidPx = dashHitArea.widPx;
                        var flag2: Bool;
                        if (value3 >= value6 - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value7: Float;
                            if (dashHitArea.relativeTo == null) {
                                value7 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo3: Entity;
                                dashHitAreaRelativeTo3 = dashHitArea.relativeTo;
                                var cx4: Int;
                                cx4 = dashHitAreaRelativeTo3.cx;
                                var cx5: Float;
                                cx5 = dashHitAreaRelativeTo3.cx;
                                var xr3: Float;
                                xr3 = dashHitAreaRelativeTo3.xr;
                                var value8: Float;
                                value8 = (cx5 + dashHitAreaRelativeTo3.xr) * 24.0;
                                var dashHitAreaRelativeTo4: Entity;
                                dashHitAreaRelativeTo4 = dashHitArea.relativeTo;
                                value7 = value8 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx3: Int;
                            e1Cx3 = e2.cx;
                            var e1Cx4: Float;
                            e1Cx4 = e2.cx;
                            var e1Xr2: Float;
                            e1Xr2 = e2.xr;
                            var value9: Float;
                            value9 = (e1Cx4 + e2.xr) * 24.0;
                            var e1Radius2: Float;
                            e1Radius2 = e2.radius;
                            var value10: Float;
                            value10 = value9 + e2.radius;
                            var dashHitAreaWidPx2: Float;
                            dashHitAreaWidPx2 = dashHitArea.widPx;
                            flag2 = value7 < value10 + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (dashHitArea.relativeTo == null) {
                                value11 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo5: Entity;
                                dashHitAreaRelativeTo5 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo6: Entity;
                                    dashHitAreaRelativeTo6 = dashHitArea.relativeTo;
                                    var cy2: Int;
                                    cy2 = dashHitAreaRelativeTo6.cy;
                                    var cy3: Float;
                                    cy3 = dashHitAreaRelativeTo6.cy;
                                    var yr2: Float;
                                    yr2 = dashHitAreaRelativeTo6.yr;
                                    var value12: Float;
                                    value12 = (cy3 + dashHitAreaRelativeTo6.yr) * 24.0;
                                    var dashHitAreaRelativeTo7: Entity;
                                    dashHitAreaRelativeTo7 = dashHitArea.relativeTo;
                                    value11 = value12 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo8: Entity;
                                    dashHitAreaRelativeTo8 = dashHitArea.relativeTo;
                                    var cy4: Int;
                                    cy4 = dashHitAreaRelativeTo8.cy;
                                    var cy5: Float;
                                    cy5 = dashHitAreaRelativeTo8.cy;
                                    var yr3: Float;
                                    yr3 = dashHitAreaRelativeTo8.yr;
                                    var value13: Float;
                                    value13 = (cy5 + dashHitAreaRelativeTo8.yr) * 24.0;
                                    var hei2: Float;
                                    hei2 = dashHitAreaRelativeTo8.hei;
                                    value11 = value13 - dashHitAreaRelativeTo8.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy: Int;
                            e1Cy = e2.cy;
                            var e1Cy2: Float;
                            e1Cy2 = e2.cy;
                            var e1Yr: Float;
                            e1Yr = e2.yr;
                            var value14: Float;
                            value14 = (e1Cy2 + e2.yr) * 24.0;
                            var e1Hei: Float;
                            e1Hei = e2.hei;
                            var value15: Float;
                            value15 = value14 - e2.hei * 0.5;
                            var e1Hei2: Float;
                            e1Hei2 = e2.hei;
                            var value16: Float;
                            value16 = value15 - e2.hei * 0.5;
                            var dashHitAreaWidPx3: Float;
                            dashHitAreaWidPx3 = dashHitArea.widPx;
                            flag3 = value11 >= value16 - dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value17: Float;
                            if (dashHitArea.relativeTo == null) {
                                value17 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo9: Entity;
                                dashHitAreaRelativeTo9 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo10: Entity;
                                    dashHitAreaRelativeTo10 = dashHitArea.relativeTo;
                                    var cy6: Int;
                                    cy6 = dashHitAreaRelativeTo10.cy;
                                    var cy7: Float;
                                    cy7 = dashHitAreaRelativeTo10.cy;
                                    var yr4: Float;
                                    yr4 = dashHitAreaRelativeTo10.yr;
                                    var value18: Float;
                                    value18 = (cy7 + dashHitAreaRelativeTo10.yr) * 24.0;
                                    var dashHitAreaRelativeTo11: Entity;
                                    dashHitAreaRelativeTo11 = dashHitArea.relativeTo;
                                    value17 = value18 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo12: Entity;
                                    dashHitAreaRelativeTo12 = dashHitArea.relativeTo;
                                    var cy8: Int;
                                    cy8 = dashHitAreaRelativeTo12.cy;
                                    var cy9: Float;
                                    cy9 = dashHitAreaRelativeTo12.cy;
                                    var yr5: Float;
                                    yr5 = dashHitAreaRelativeTo12.yr;
                                    var value19: Float;
                                    value19 = (cy9 + dashHitAreaRelativeTo12.yr) * 24.0;
                                    var hei3: Float;
                                    hei3 = dashHitAreaRelativeTo12.hei;
                                    value17 = value19 - dashHitAreaRelativeTo12.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy3: Int;
                            e1Cy3 = e2.cy;
                            var e1Cy4: Float;
                            e1Cy4 = e2.cy;
                            var e1Yr2: Float;
                            e1Yr2 = e2.yr;
                            var value20: Float;
                            value20 = (e1Cy4 + e2.yr) * 24.0;
                            var e1Hei3: Float;
                            e1Hei3 = e2.hei;
                            var value21: Float;
                            value21 = value20 - e2.hei * 0.5;
                            var e1Hei4: Float;
                            e1Hei4 = e2.hei;
                            var value22: Float;
                            value22 = value21 + e2.hei * 0.5;
                            var dashHitAreaWidPx4: Float;
                            dashHitAreaWidPx4 = dashHitArea.widPx;
                            flag = value17 < value22 + dashHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value23: Float;
                        if (dashHitArea.relativeTo == null) {
                            value23 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo13: Entity;
                            dashHitAreaRelativeTo13 = dashHitArea.relativeTo;
                            var cx6: Int;
                            cx6 = dashHitAreaRelativeTo13.cx;
                            var cx7: Float;
                            cx7 = dashHitAreaRelativeTo13.cx;
                            var xr4: Float;
                            xr4 = dashHitAreaRelativeTo13.xr;
                            var value24: Float;
                            value24 = (cx7 + dashHitAreaRelativeTo13.xr) * 24.0;
                            var dashHitAreaRelativeTo14: Entity;
                            dashHitAreaRelativeTo14 = dashHitArea.relativeTo;
                            value23 = value24 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx5: Int;
                        e1Cx5 = e2.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e2.cx;
                        var e1Xr3: Float;
                        e1Xr3 = e2.xr;
                        var value25: Float;
                        value25 = (e1Cx6 + e2.xr) * 24.0;
                        var e1Radius3: Float;
                        e1Radius3 = e2.radius;
                        var value26: Float;
                        value26 = value25 - e2.radius;
                        var dashHitAreaWidPx5: Float;
                        dashHitAreaWidPx5 = dashHitArea.widPx;
                        var flag4: Bool;
                        if (value23 >= value26 - dashHitArea.widPx * 0.5) {
                            var value27: Float;
                            if (dashHitArea.relativeTo == null) {
                                value27 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo15: Entity;
                                dashHitAreaRelativeTo15 = dashHitArea.relativeTo;
                                var cx8: Int;
                                cx8 = dashHitAreaRelativeTo15.cx;
                                var cx9: Float;
                                cx9 = dashHitAreaRelativeTo15.cx;
                                var xr5: Float;
                                xr5 = dashHitAreaRelativeTo15.xr;
                                var value28: Float;
                                value28 = (cx9 + dashHitAreaRelativeTo15.xr) * 24.0;
                                var dashHitAreaRelativeTo16: Entity;
                                dashHitAreaRelativeTo16 = dashHitArea.relativeTo;
                                value27 = value28 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx7: Int;
                            e1Cx7 = e2.cx;
                            var e1Cx8: Float;
                            e1Cx8 = e2.cx;
                            var e1Xr4: Float;
                            e1Xr4 = e2.xr;
                            var value29: Float;
                            value29 = (e1Cx8 + e2.xr) * 24.0;
                            var e1Radius4: Float;
                            e1Radius4 = e2.radius;
                            var value30: Float;
                            value30 = value29 + e2.radius;
                            var dashHitAreaWidPx6: Float;
                            dashHitAreaWidPx6 = dashHitArea.widPx;
                            flag4 = value27 < value30 + dashHitArea.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value31: Float;
                            if (dashHitArea.relativeTo == null) {
                                value31 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo17: Entity;
                                dashHitAreaRelativeTo17 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo18: Entity;
                                    dashHitAreaRelativeTo18 = dashHitArea.relativeTo;
                                    var cy10: Int;
                                    cy10 = dashHitAreaRelativeTo18.cy;
                                    var cy11: Float;
                                    cy11 = dashHitAreaRelativeTo18.cy;
                                    var yr6: Float;
                                    yr6 = dashHitAreaRelativeTo18.yr;
                                    var value32: Float;
                                    value32 = (cy11 + dashHitAreaRelativeTo18.yr) * 24.0;
                                    var dashHitAreaRelativeTo19: Entity;
                                    dashHitAreaRelativeTo19 = dashHitArea.relativeTo;
                                    value31 = value32 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo20: Entity;
                                    dashHitAreaRelativeTo20 = dashHitArea.relativeTo;
                                    var cy12: Int;
                                    cy12 = dashHitAreaRelativeTo20.cy;
                                    var cy13: Float;
                                    cy13 = dashHitAreaRelativeTo20.cy;
                                    var yr7: Float;
                                    yr7 = dashHitAreaRelativeTo20.yr;
                                    var value33: Float;
                                    value33 = (cy13 + dashHitAreaRelativeTo20.yr) * 24.0;
                                    var hei4: Float;
                                    hei4 = dashHitAreaRelativeTo20.hei;
                                    value31 = value33 - dashHitAreaRelativeTo20.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy5: Int;
                            e1Cy5 = e2.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e2.cy;
                            var e1Yr3: Float;
                            e1Yr3 = e2.yr;
                            var value34: Float;
                            value34 = (e1Cy6 + e2.yr) * 24.0;
                            var e1Hei5: Float;
                            e1Hei5 = e2.hei;
                            var value35: Float;
                            value35 = value34 - e2.hei * 0.5;
                            var e1Hei6: Float;
                            e1Hei6 = e2.hei;
                            var value36: Float;
                            value36 = value35 - e2.hei * 0.5;
                            var dashHitAreaHeiPx: Float;
                            dashHitAreaHeiPx = dashHitArea.heiPx;
                            flag5 = value31 >= value36 - dashHitArea.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value37: Float;
                            if (dashHitArea.relativeTo == null) {
                                value37 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo21: Entity;
                                dashHitAreaRelativeTo21 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo22: Entity;
                                    dashHitAreaRelativeTo22 = dashHitArea.relativeTo;
                                    var cy14: Int;
                                    cy14 = dashHitAreaRelativeTo22.cy;
                                    var cy15: Float;
                                    cy15 = dashHitAreaRelativeTo22.cy;
                                    var yr8: Float;
                                    yr8 = dashHitAreaRelativeTo22.yr;
                                    var value38: Float;
                                    value38 = (cy15 + dashHitAreaRelativeTo22.yr) * 24.0;
                                    var dashHitAreaRelativeTo23: Entity;
                                    dashHitAreaRelativeTo23 = dashHitArea.relativeTo;
                                    value37 = value38 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo24: Entity;
                                    dashHitAreaRelativeTo24 = dashHitArea.relativeTo;
                                    var cy16: Int;
                                    cy16 = dashHitAreaRelativeTo24.cy;
                                    var cy17: Float;
                                    cy17 = dashHitAreaRelativeTo24.cy;
                                    var yr9: Float;
                                    yr9 = dashHitAreaRelativeTo24.yr;
                                    var value39: Float;
                                    value39 = (cy17 + dashHitAreaRelativeTo24.yr) * 24.0;
                                    var hei5: Float;
                                    hei5 = dashHitAreaRelativeTo24.hei;
                                    value37 = value39 - dashHitAreaRelativeTo24.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy7: Int;
                            e1Cy7 = e2.cy;
                            var e1Cy8: Float;
                            e1Cy8 = e2.cy;
                            var e1Yr4: Float;
                            e1Yr4 = e2.yr;
                            var value40: Float;
                            value40 = (e1Cy8 + e2.yr) * 24.0;
                            var e1Hei7: Float;
                            e1Hei7 = e2.hei;
                            var value41: Float;
                            value41 = value40 - e2.hei * 0.5;
                            var e1Hei8: Float;
                            e1Hei8 = e2.hei;
                            var value42: Float;
                            value42 = value41 + e2.hei * 0.5;
                            var dashHitAreaHeiPx2: Float;
                            dashHitAreaHeiPx2 = dashHitArea.heiPx;
                            flag = value37 < value42 + dashHitArea.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (dashHitArea.isCircle) {
                        var value43: Float;
                        if (dashHitArea.relativeTo == null) {
                            value43 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo25: Entity;
                            dashHitAreaRelativeTo25 = dashHitArea.relativeTo;
                            var cx10: Int;
                            cx10 = dashHitAreaRelativeTo25.cx;
                            var cx11: Float;
                            cx11 = dashHitAreaRelativeTo25.cx;
                            var xr6: Float;
                            xr6 = dashHitAreaRelativeTo25.xr;
                            var value44: Float;
                            value44 = cx11 + dashHitAreaRelativeTo25.xr;
                            var dashHitAreaRelativeTo26: Entity;
                            dashHitAreaRelativeTo26 = dashHitArea.relativeTo;
                            value43 = value44 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var value45: Float;
                        if (dashHitArea.relativeTo == null) {
                            value45 = dashHitArea.y;
                        } else {
                            var dashHitAreaRelativeTo27: Entity;
                            dashHitAreaRelativeTo27 = dashHitArea.relativeTo;
                            if (dashHitArea.relativeTo.affects[0].length > 0) {
                                var dashHitAreaRelativeTo28: Entity;
                                dashHitAreaRelativeTo28 = dashHitArea.relativeTo;
                                var cy18: Int;
                                cy18 = dashHitAreaRelativeTo28.cy;
                                var cy19: Float;
                                cy19 = dashHitAreaRelativeTo28.cy;
                                var yr10: Float;
                                yr10 = dashHitAreaRelativeTo28.yr;
                                var value46: Float;
                                value46 = cy19 + dashHitAreaRelativeTo28.yr;
                                var dashHitAreaRelativeTo29: Entity;
                                dashHitAreaRelativeTo29 = dashHitArea.relativeTo;
                                value45 = value46 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo30: Entity;
                                dashHitAreaRelativeTo30 = dashHitArea.relativeTo;
                                var cy20: Int;
                                cy20 = dashHitAreaRelativeTo30.cy;
                                var cy21: Float;
                                cy21 = dashHitAreaRelativeTo30.cy;
                                var yr11: Float;
                                yr11 = dashHitAreaRelativeTo30.yr;
                                var value47: Float;
                                value47 = cy21 + dashHitAreaRelativeTo30.yr;
                                var hei6: Float;
                                hei6 = dashHitAreaRelativeTo30.hei;
                                value45 = value47 * 24.0 - dashHitAreaRelativeTo30.hei * 0.5 + dashHitArea.y;
                            }
                        }
                        var e1Cx9: Int;
                        e1Cx9 = e2.cx;
                        var e1Cx10: Float;
                        e1Cx10 = e2.cx;
                        var e1Xr5: Float;
                        e1Xr5 = e2.xr;
                        var value48: Float;
                        value48 = (e1Cx10 + e2.xr) * 24.0;
                        var e1Cy9: Int;
                        e1Cy9 = e2.cy;
                        var e1Cy10: Float;
                        e1Cy10 = e2.cy;
                        var e1Yr5: Float;
                        e1Yr5 = e2.yr;
                        var value49: Float;
                        value49 = (e1Cy10 + e2.yr) * 24.0;
                        var e1Hei9: Float;
                        e1Hei9 = e2.hei;
                        var value50: Float;
                        value50 = value49 - e2.hei * 0.5;
                        var dashHitAreaWidPx7: Float;
                        dashHitAreaWidPx7 = dashHitArea.widPx;
                        var value51: Float;
                        value51 = dashHitArea.widPx / 24.0 * 24.0 * 0.5;
                        var e1Radius5: Float;
                        e1Radius5 = e2.radius;
                        var value52: Float;
                        value52 = value51 + e2.radius;
                        var dashHitAreaWidPx8: Float;
                        dashHitAreaWidPx8 = dashHitArea.widPx;
                        var value53: Float;
                        value53 = dashHitArea.widPx / 24.0;
                        var e1Radius6: Float;
                        e1Radius6 = e2.radius;
                        flag = (value43 - value48) * (value43 - value48) + (value45 - value50) * (value45 - value50) <= value52 * (value53 * 24.0 * 0.5 + e2.radius);
                    } else {
                        var value54: Float;
                        if (dashHitArea.relativeTo == null) {
                            value54 = dashHitArea.x;
                        } else {
                            var dashHitAreaRelativeTo31: Entity;
                            dashHitAreaRelativeTo31 = dashHitArea.relativeTo;
                            var cx12: Int;
                            cx12 = dashHitAreaRelativeTo31.cx;
                            var cx13: Float;
                            cx13 = dashHitAreaRelativeTo31.cx;
                            var xr7: Float;
                            xr7 = dashHitAreaRelativeTo31.xr;
                            var value55: Float;
                            value55 = cx13 + dashHitAreaRelativeTo31.xr;
                            var dashHitAreaRelativeTo32: Entity;
                            dashHitAreaRelativeTo32 = dashHitArea.relativeTo;
                            value54 = value55 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                        }
                        var e1Cx11: Int;
                        e1Cx11 = e2.cx;
                        var e1Cx12: Float;
                        e1Cx12 = e2.cx;
                        var e1Xr6: Float;
                        e1Xr6 = e2.xr;
                        var value56: Float;
                        value56 = (e1Cx12 + e2.xr) * 24.0;
                        var dashHitAreaWidPx9: Float;
                        dashHitAreaWidPx9 = dashHitArea.widPx;
                        var value57: Float;
                        value57 = value54 - dashHitArea.widPx * 0.5;
                        var e1Radius7: Float;
                        e1Radius7 = e2.radius;
                        var flag6: Bool;
                        if (value56 >= value57 - e2.radius * 0.75) {
                            var value58: Float;
                            if (dashHitArea.relativeTo == null) {
                                value58 = dashHitArea.x;
                            } else {
                                var dashHitAreaRelativeTo33: Entity;
                                dashHitAreaRelativeTo33 = dashHitArea.relativeTo;
                                var cx14: Int;
                                cx14 = dashHitAreaRelativeTo33.cx;
                                var cx15: Float;
                                cx15 = dashHitAreaRelativeTo33.cx;
                                var xr8: Float;
                                xr8 = dashHitAreaRelativeTo33.xr;
                                var value59: Float;
                                value59 = cx15 + dashHitAreaRelativeTo33.xr;
                                var dashHitAreaRelativeTo34: Entity;
                                dashHitAreaRelativeTo34 = dashHitArea.relativeTo;
                                value58 = value59 * 24.0 + dashHitArea.x * dashHitArea.relativeTo.dir;
                            }
                            var e1Cx13: Int;
                            e1Cx13 = e2.cx;
                            var e1Cx14: Float;
                            e1Cx14 = e2.cx;
                            var e1Xr7: Float;
                            e1Xr7 = e2.xr;
                            var value60: Float;
                            value60 = e1Cx14 + e2.xr;
                            var dashHitAreaWidPx10: Float;
                            dashHitAreaWidPx10 = dashHitArea.widPx;
                            var value61: Float;
                            value61 = value58 + dashHitArea.widPx * 0.5;
                            var e1Radius8: Float;
                            e1Radius8 = e2.radius;
                            flag6 = value60 * 24.0 < value61 + e2.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value62: Float;
                            if (dashHitArea.relativeTo == null) {
                                value62 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo35: Entity;
                                dashHitAreaRelativeTo35 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo36: Entity;
                                    dashHitAreaRelativeTo36 = dashHitArea.relativeTo;
                                    var cy22: Int;
                                    cy22 = dashHitAreaRelativeTo36.cy;
                                    var cy23: Float;
                                    cy23 = dashHitAreaRelativeTo36.cy;
                                    var yr12: Float;
                                    yr12 = dashHitAreaRelativeTo36.yr;
                                    var value63: Float;
                                    value63 = cy23 + dashHitAreaRelativeTo36.yr;
                                    var dashHitAreaRelativeTo37: Entity;
                                    dashHitAreaRelativeTo37 = dashHitArea.relativeTo;
                                    value62 = value63 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo38: Entity;
                                    dashHitAreaRelativeTo38 = dashHitArea.relativeTo;
                                    var cy24: Int;
                                    cy24 = dashHitAreaRelativeTo38.cy;
                                    var cy25: Float;
                                    cy25 = dashHitAreaRelativeTo38.cy;
                                    var yr13: Float;
                                    yr13 = dashHitAreaRelativeTo38.yr;
                                    var value64: Float;
                                    value64 = cy25 + dashHitAreaRelativeTo38.yr;
                                    var hei7: Float;
                                    hei7 = dashHitAreaRelativeTo38.hei;
                                    value62 = value64 * 24.0 - dashHitAreaRelativeTo38.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy11: Int;
                            e1Cy11 = e2.cy;
                            var e1Cy12: Float;
                            e1Cy12 = e2.cy;
                            var e1Yr6: Float;
                            e1Yr6 = e2.yr;
                            var value65: Float;
                            value65 = (e1Cy12 + e2.yr) * 24.0;
                            var e1Hei10: Float;
                            e1Hei10 = e2.hei;
                            var value66: Float;
                            value66 = value65 - e2.hei * 0.5;
                            var dashHitAreaHeiPx3: Float;
                            dashHitAreaHeiPx3 = dashHitArea.heiPx;
                            var value67: Float;
                            value67 = value62 - dashHitArea.heiPx * 0.5;
                            var e1Radius9: Float;
                            e1Radius9 = e2.radius;
                            flag7 = value66 >= value67 - e2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value68: Float;
                            if (dashHitArea.relativeTo == null) {
                                value68 = dashHitArea.y;
                            } else {
                                var dashHitAreaRelativeTo39: Entity;
                                dashHitAreaRelativeTo39 = dashHitArea.relativeTo;
                                if (dashHitArea.relativeTo.affects[0].length > 0) {
                                    var dashHitAreaRelativeTo40: Entity;
                                    dashHitAreaRelativeTo40 = dashHitArea.relativeTo;
                                    var cy26: Int;
                                    cy26 = dashHitAreaRelativeTo40.cy;
                                    var cy27: Float;
                                    cy27 = dashHitAreaRelativeTo40.cy;
                                    var yr14: Float;
                                    yr14 = dashHitAreaRelativeTo40.yr;
                                    var value69: Float;
                                    value69 = cy27 + dashHitAreaRelativeTo40.yr;
                                    var dashHitAreaRelativeTo41: Entity;
                                    dashHitAreaRelativeTo41 = dashHitArea.relativeTo;
                                    value68 = value69 * 24.0 - dashHitArea.relativeTo.hei * 0.5 + dashHitArea.y;
                                } else {
                                    var dashHitAreaRelativeTo42: Entity;
                                    dashHitAreaRelativeTo42 = dashHitArea.relativeTo;
                                    var cy28: Int;
                                    cy28 = dashHitAreaRelativeTo42.cy;
                                    var cy29: Float;
                                    cy29 = dashHitAreaRelativeTo42.cy;
                                    var yr15: Float;
                                    yr15 = dashHitAreaRelativeTo42.yr;
                                    var value70: Float;
                                    value70 = cy29 + dashHitAreaRelativeTo42.yr;
                                    var hei8: Float;
                                    hei8 = dashHitAreaRelativeTo42.hei;
                                    value68 = value70 * 24.0 - dashHitAreaRelativeTo42.hei * 0.5 + dashHitArea.y;
                                }
                            }
                            var e1Cy13: Int;
                            e1Cy13 = e2.cy;
                            var e1Cy14: Float;
                            e1Cy14 = e2.cy;
                            var e1Yr7: Float;
                            e1Yr7 = e2.yr;
                            var value71: Float;
                            value71 = (e1Cy14 + e2.yr) * 24.0;
                            var e1Hei11: Float;
                            e1Hei11 = e2.hei;
                            var value72: Float;
                            value72 = value71 - e2.hei * 0.5;
                            var dashHitAreaHeiPx4: Float;
                            dashHitAreaHeiPx4 = dashHitArea.heiPx;
                            var value73: Float;
                            value73 = value68 + dashHitArea.heiPx * 0.5;
                            var e1Radius10: Float;
                            e1Radius10 = e2.radius;
                            flag = value72 < value73 + e2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && (!this.isBack && !e2.cd.fastCheck.exists(-1944059904 | (this.item.permanentId & 2097151)) || this.isBack && !e2.cd.fastCheck.exists(-1941962752 | (this.item.permanentId & 2097151)))) {
                if (this.isBack) {
                    var e1Cd2: tool.Cooldown;
                    e1Cd2 = e2.cd;
                    var item3: tool.InventItem;
                    item3 = this.item;
                    var n2: Int;
                    n2 = -1941962752 | (this.item.permanentId & 2097151);
                    var e1Cd: tool.Cooldown;
                    e1Cd = e2.cd;
                    var frames: Float;
                    frames = Math.ffloor(e2.cd.baseFps * 1000.0) / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    fastCheck2 = e1Cd2.fastCheck;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = e1Cd2.fastCheck.get(n2);
                    if (get2 != null && frames < get2.frames && false) {
                    } else {
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                var cdList2: Array<tool.Cooldown.ToolCdInst>;
                                cdList2 = cast e1Cd2.cdList;
                                e1Cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(n2, frames);
                                var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                fastCheck3 = e1Cd2.fastCheck;
                                e1Cd2.fastCheck.set(n2, cdInst);
                                e1Cd2.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    var e1Cd3: tool.Cooldown;
                    e1Cd3 = e2.cd;
                    var item4: tool.InventItem;
                    item4 = this.item;
                    var n3: Int;
                    n3 = -1944059904 | (this.item.permanentId & 2097151);
                    var e1Cd4: tool.Cooldown;
                    e1Cd4 = e2.cd;
                    var frames2: Float;
                    frames2 = Math.ffloor(e2.cd.baseFps * 1000.0) / 1000.0;
                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    fastCheck4 = e1Cd3.fastCheck;
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = e1Cd3.fastCheck.get(n3);
                    if (get3 != null && frames2 < get3.frames && false) {
                    } else {
                        if (frames2 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                var cdList3: Array<tool.Cooldown.ToolCdInst>;
                                cdList3 = cast e1Cd3.cdList;
                                e1Cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = frames2;
                            } else {
                                var cdInst2: tool.Cooldown.ToolCdInst;
                                cdInst2 = new tool.Cooldown.ToolCdInst(n3, frames2);
                                var fastCheck5: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                fastCheck5 = e1Cd3.fastCheck;
                                e1Cd3.fastCheck.set(n3, cdInst2);
                                e1Cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                }
                e2.cancelVelocities();
                var owner6: Entity = this.owner;
                var item5: tool.InventItem = this.item;
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item6: tool.InventItem;
                    item6 = this.item;
                    if (item6._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item6.kind;
                        switch (kind2) {
                            case Weapon(enumParam991):
                                enumParam = enumParam991;
                            case Active(enumParam992):
                                enumParam = enumParam992;
                            case Talisman(enumParam993):
                                enumParam = enumParam993;
                            case BagItem(enumParam994):
                                enumParam = enumParam994;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam995):
                                enumParam = enumParam995;
                            case PreciousLoot(enumParam996):
                                enumParam = enumParam996;
                            case Meta(enumParam997):
                                enumParam = enumParam997;
                            case Perk(enumParam998):
                                enumParam = enumParam998;
                            case Skin(enumParam999):
                                enumParam = enumParam999;
                            case Head(enumParam1000):
                                enumParam = enumParam1000;
                            case Aspect(enumParam1001):
                                enumParam = enumParam1001;
                            case BossRushStatueUnlock(enumParam1002):
                                enumParam = enumParam1002;
                        }
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem.byId;
                        item6._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item6._itemData);
                }
                var props2: Rows.ItemRowProps = itemData.props;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner6, item5, itemData.props.power);
                atk.addTag(14);
                atk.addTag(7);
                tool.atk.AttackUtils.hit(atk, e2);
            }
        }
        var flag8: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag8 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag8 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag8 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag8 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag8 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag8 = false;
        }
        if (flag8) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner4: Entity;
                owner4 = this.owner;
                if (entity.cx == this.owner.cx + this.dir && entity.cy == this.owner.cy) {
                    var owner7: Entity;
                    owner7 = this.owner;
                    var owner8: en.Hero;
                    owner8 = (cast this.owner : en.Hero);
                    var itemData2: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem2 = Data.item;
                            var kind3: tool.InventItemKind;
                            kind3 = item7.kind;
                            switch (kind3) {
                                case Weapon(enumParam1003):
                                    enumParam = enumParam1003;
                                case Active(enumParam1004):
                                    enumParam = enumParam1004;
                                case Talisman(enumParam1005):
                                    enumParam = enumParam1005;
                                case BagItem(enumParam1006):
                                    enumParam = enumParam1006;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam1007):
                                    enumParam = enumParam1007;
                                case PreciousLoot(enumParam1008):
                                    enumParam = enumParam1008;
                                case Meta(enumParam1009):
                                    enumParam = enumParam1009;
                                case Perk(enumParam1010):
                                    enumParam = enumParam1010;
                                case Skin(enumParam1011):
                                    enumParam = enumParam1011;
                                case Head(enumParam1012):
                                    enumParam = enumParam1012;
                                case Aspect(enumParam1013):
                                    enumParam = enumParam1013;
                                case BossRushStatueUnlock(enumParam1014):
                                    enumParam = enumParam1014;
                            }
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem2.byId;
                            item7._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item7._itemData);
                    }
                    var props3: Rows.ItemRowProps;
                    props3 = itemData2.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner8, itemData2.props.power, null, entity);
                }
            }
        }
        var owner9: Entity = this.owner;
        var value74: Float = this.startX - (owner9.cx + owner9.xr) * 24.0;
        var left_to_dash: Float = this.range * 24.0 - (value74 < 0.0 ? -value74 : value74);
        var dir: Int = this.dir;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item8.kind;
                switch (kind4) {
                    case Weapon(enumParam1015):
                        enumParam = enumParam1015;
                    case Active(enumParam1016):
                        enumParam = enumParam1016;
                    case Talisman(enumParam1017):
                        enumParam = enumParam1017;
                    case BagItem(enumParam1018):
                        enumParam = enumParam1018;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1019):
                        enumParam = enumParam1019;
                    case PreciousLoot(enumParam1020):
                        enumParam = enumParam1020;
                    case Meta(enumParam1021):
                        enumParam = enumParam1021;
                    case Perk(enumParam1022):
                        enumParam = enumParam1022;
                    case Skin(enumParam1023):
                        enumParam = enumParam1023;
                    case Head(enumParam1024):
                        enumParam = enumParam1024;
                    case Aspect(enumParam1025):
                        enumParam = enumParam1025;
                    case BossRushStatueUnlock(enumParam1026):
                        enumParam = enumParam1026;
                }
                item8._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item8._itemData);
        }
        var min: Float = Math.min(cast(itemData3.props.speed, Float), left_to_dash / 24.0);
        this.owner.dx = dir * min;
        this.owner.dy = 0.0;
        var ownerCy: Int = this.owner.cy;
        if (this.startCY < ownerCy) {
            this.owner.cy = this.startCY;
            this.owner.yr = 1.0;
        }
        var ownerDx: Float = this.owner.dx;
        if ((ownerDx < 0.0 ? -ownerDx : ownerDx) <= 0.1) {
            this.endDash();
        }
        super.fixedUpdate();
        var owner10: Entity = this.owner;
        var value75: Float = this.prevX - (owner10.cx + owner10.xr) * 24.0;
        var movedThisFrame: Bool = (value75 < 0.0 ? -value75 : value75) > 0.1;
        if (!movedThisFrame && this.didntMoveLastFrame || this.owner.dx == 0.0 || this.owner.isUnconscious() || this.owner.bdx != 0.0 || this.owner.bdy != 0.0) {
            this.endDash();
        }
        if (!movedThisFrame && !this.didntMoveLastFrame) {
            this.didntMoveLastFrame = true;
        } else {
            if (movedThisFrame && this.didntMoveLastFrame) {
                this.didntMoveLastFrame = false;
            }
        }
        var owner11: Entity = this.owner;
        this.prevX = (owner11.cx + owner11.xr) * 24.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.isDashing) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.01 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(-1939865600)) {
            flag = true;
        } else {
            var ffloor: Float = Math.ffloor(value * 1000.0);
            ffloor /= 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-1939865600);
            if (get2 != null && ffloor < get2.frames && false) {
            } else {
                if (ffloor <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = ffloor;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(-1939865600, ffloor);
                        cd2.fastCheck.set(-1939865600, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            tool.OnionSkin.fromEntity((cast this.owner : en.Hero), null, 16777011, 1.0, 0.3, false);
        }
        if (this.owner.dx != 0.0) {
            this.owner._level.fx.tailLine(this.owner, 15637265, 1.0, 4.0, 0.5);
            this.owner._level.fx.timeKeeperDash(this.startX, this.startY, this.range * 24.0, this.dir, 1.0, 15637265);
            var cd3: tool.Cooldown = this.cd;
            var value2: Float = 0.01 * this.cd.baseFps;
            var flag2: Bool;
            if (cd3.fastCheck.exists(1795162112)) {
                flag2 = true;
            } else {
                var value3: Float;
                cd3._setF(1795162112, value2, false);
                flag2 = false;
            }
            if (!flag2) {
                this.owner._level.fx.timeKeeperDashSparkDirect(this.owner, this.prevSprX);
                var owner: Entity;
                owner = this.owner;
                var prevSprX: Float = (owner.spr != null ? owner.spr.x : (owner.cx + owner.xr) * 24.0);
                this.prevSprX = prevSprX;
            }
        }
    }
}
