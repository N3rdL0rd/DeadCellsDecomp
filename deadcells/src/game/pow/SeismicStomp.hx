// This file has been completely decompiled.
package pow;

import level.LevelMap;
import libs.heaps.HParticle;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class SeismicStomp extends Power {
    @:s public var offsetCx: Int = 0;
    @:s public var stompStart: Float = -1.0;
    @:s public var stompRight: Float = -1.0;
    @:s public var stompLeft: Float = -1.0;
    @:s public var stompY: Int = -1;
    @:s public var startY: Float = -1.0;
    @:s public var fxRc: Int;
    @:s public var fxC: Int;
    public var fxBigRockTile: tool.FxTileCache.FxTile;
    public var fxSmallRockTile: tool.FxTileCache.FxTile;
    public var diveSkill: tool.mainSkills.DiveAttack;

    public function new(o: Entity, i: tool.InventItem, isDown: Bool, noJump: Bool = false, offsetCx: Int = 0, fxRc: Null<Int> = 5840463, fxC: Null<Int> = 16204843, fxBigRockTile: tool.FxTileCache.FxTile, fxSmallRockTile: tool.FxTileCache.FxTile) {
        super(o, i);
        super.setDurationS(4.0);
        var flag: Bool;
        if (!o.cd.fastCheck.exists(39845888)) {
            if (o._level != null && (o._level == null ? null : o._level.map) != null) {
                var levelMap: LevelMap = (o._level == null ? null : o._level.map);
                var oCx: Int = o.cx;
                var n: Int = o.cy + 1;
                if (!(levelMap.hasColl(oCx, n) && o.yr >= (o._level == null ? null : o._level.map).getGroundYr(o.cx, o.cy, o.xr, o.yr) && o.dy == 0.0)) {
                    if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                        var levelMap2: LevelMap = (o._level == null ? null : o._level.map);
                        var cx: Int = o.cx;
                        var cy: Int = o.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        var inAir: Bool = !flag;
        var oDx: Float = o.dx;
        var enumParam: String;
        var bX: Float;
        if ((oDx < 0.0 ? -oDx : oDx) > 0.0) {
            var oDir: Int = o.dir;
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
                        case Weapon(enumParam417):
                            enumParam = enumParam417;
                        case Active(enumParam418):
                            enumParam = enumParam418;
                        case Talisman(enumParam419):
                            enumParam = enumParam419;
                        case BagItem(enumParam420):
                            enumParam = enumParam420;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam421):
                            enumParam = enumParam421;
                        case PreciousLoot(enumParam422):
                            enumParam = enumParam422;
                        case Meta(enumParam423):
                            enumParam = enumParam423;
                        case Perk(enumParam424):
                            enumParam = enumParam424;
                        case Skin(enumParam425):
                            enumParam = enumParam425;
                        case Head(enumParam426):
                            enumParam = enumParam426;
                        case Aspect(enumParam427):
                            enumParam = enumParam427;
                        case BossRushStatueUnlock(enumParam428):
                            enumParam = enumParam428;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            bX = oDir * cast(itemData.props.speed2, Float);
        } else {
            bX = 0.0;
        }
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
                    case Weapon(enumParam429):
                        enumParam = enumParam429;
                    case Active(enumParam430):
                        enumParam = enumParam430;
                    case Talisman(enumParam431):
                        enumParam = enumParam431;
                    case BagItem(enumParam432):
                        enumParam = enumParam432;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam433):
                        enumParam = enumParam433;
                    case PreciousLoot(enumParam434):
                        enumParam = enumParam434;
                    case Meta(enumParam435):
                        enumParam = enumParam435;
                    case Perk(enumParam436):
                        enumParam = enumParam436;
                    case Skin(enumParam437):
                        enumParam = enumParam437;
                    case Head(enumParam438):
                        enumParam = enumParam438;
                    case Aspect(enumParam439):
                        enumParam = enumParam439;
                    case BossRushStatueUnlock(enumParam440):
                        enumParam = enumParam440;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var bY: Float = -cast(itemData2.props.speed2, Float) / (isDown && inAir ? 2.0 : 1.0);
        var owner2: Entity = this.owner;
        this.startY = (owner2.cy + owner2.yr) * 24.0;
        this.offsetCx = offsetCx;
        this.fxRc = cast(fxRc, Int);
        this.fxC = cast(fxC, Int);
        this.fxBigRockTile = fxBigRockTile;
        this.fxSmallRockTile = fxSmallRockTile;
        if (noJump) {
            this.onOwnerDiveAttackLand();
        } else {
            o.bump(bX, bY, true);
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/hero/jump2.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            if (inAir) {
                var owner4: Entity;
                owner4 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                var p: HParticle;
                p = this.owner._level.fx.playAnimOld("fxAirDash", (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, 1, 0.5, cast 1, true);
                var colorWeight: Float = 1.0;
                var value: Float = ({ var rgb1: UInt = 16777215; rgb1 >>> 16; } : UInt);
                var value2: Float = value + (({ var rgb2: UInt = 16776960; rgb2 >>> 16; } : UInt) - value) * colorWeight;
                p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
                var value3: Float = ({ var rgb1: UInt = 16777215; rgb1 >>> 8 & 255; } : UInt);
                var value4: Float = value3 + (({ var rgb2: UInt = 16776960; rgb2 >>> 8 & 255; } : UInt) - value3) * colorWeight;
                p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = ({ var rgb1: UInt = 16777215; rgb1 & 255; } : UInt);
                var value6: Float = value5 + (({ var rgb2: UInt = 16776960; rgb2 & 255; } : UInt) - value5) * colorWeight;
                p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                p.a = 0.4;
                var pT: h2d.Tile;
                pT = p.t;
                pT.dx = -Std.int(0.5 * pT.width);
                pT.dy = -Std.int(0.7 * pT.height);
                p.animXr = 0.5;
                p.animYr = 0.7;
            }
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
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
                        case Weapon(enumParam441):
                            enumParam = enumParam441;
                        case Active(enumParam442):
                            enumParam = enumParam442;
                        case Talisman(enumParam443):
                            enumParam = enumParam443;
                        case BagItem(enumParam444):
                            enumParam = enumParam444;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam445):
                            enumParam = enumParam445;
                        case PreciousLoot(enumParam446):
                            enumParam = enumParam446;
                        case Meta(enumParam447):
                            enumParam = enumParam447;
                        case Perk(enumParam448):
                            enumParam = enumParam448;
                        case Skin(enumParam449):
                            enumParam = enumParam449;
                        case Head(enumParam450):
                            enumParam = enumParam450;
                        case Aspect(enumParam451):
                            enumParam = enumParam451;
                        case BossRushStatueUnlock(enumParam452):
                            enumParam = enumParam452;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            cd3._setF(1382023168, cast(itemData3.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) * cd2.baseFps, false);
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
                        case Weapon(enumParam453):
                            enumParam = enumParam453;
                        case Active(enumParam454):
                            enumParam = enumParam454;
                        case Talisman(enumParam455):
                            enumParam = enumParam455;
                        case BagItem(enumParam456):
                            enumParam = enumParam456;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam457):
                            enumParam = enumParam457;
                        case PreciousLoot(enumParam458):
                            enumParam = enumParam458;
                        case Meta(enumParam459):
                            enumParam = enumParam459;
                        case Perk(enumParam460):
                            enumParam = enumParam460;
                        case Skin(enumParam461):
                            enumParam = enumParam461;
                        case Head(enumParam462):
                            enumParam = enumParam462;
                        case Aspect(enumParam463):
                            enumParam = enumParam463;
                        case BossRushStatueUnlock(enumParam464):
                            enumParam = enumParam464;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
            }
            o.setAffectS(13, cast(itemData4.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) + 0.5);
            (cast this.owner : en.Hero).setAffectS(22, 4.0);
        }
        var diveAttackData: Rows.HeroSkillsRow = this.getDiveAttackData();
        this.diveSkill = new tool.mainSkills.ForcedDiveAttack((cast this.owner : en.Hero), this.owner._level.game, diveAttackData);
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.add(this.destroy, true, null, null);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.add(this.onOwnerDiveAttackLand, null, null, null);
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(22);
        (cast this.owner : en.Hero).removeAllAffects(12);
    }

    public function onOwnerDiveAttackLand(): Void {
        (cast this.owner : en.Hero).removeAllAffects(12);
        this.owner.dx = this.owner.bdx = 0.0;
        this.stompStart = this.owner.cx + this.offsetCx;
        this.stompY = this.owner.cy;
        var ownerCx: Int = this.owner.cx;
        this.stompLeft = this.stompRight = ownerCx + 0.5;
        var map2: LevelMap = this.owner._level.map;
        var n: Int = this.owner.cx - 1;
        var stompY2: Int = this.stompY;
        var flag: Bool;
        if (!(map2.hasColl(n, stompY2))) {
            var map3: LevelMap = this.owner._level.map;
            var n2: Int = this.owner.cx - 1;
            var n3: Int = this.stompY + 1;
            flag = !(map3.hasColl(n2, n3));
        } else {
            flag = true;
        }
        if (flag) {
            this.stompLeft = -1.0;
        }
        var map5: LevelMap = this.owner._level.map;
        var n4: Int = this.owner.cx + 1;
        var stompY3: Int = this.stompY;
        var flag2: Bool;
        if (!(map5.hasColl(n4, stompY3))) {
            var map4: LevelMap = this.owner._level.map;
            var n5: Int = this.owner.cx + 1;
            var n6: Int = this.stompY + 1;
            flag2 = !(map4.hasColl(n5, n6));
        } else {
            flag2 = true;
        }
        if (flag2) {
            this.stompRight = -1.0;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1377828864);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1379926016, 2.0 * this.cd.baseFps, false);
        (cast this.owner : en.Hero).removeAllAffects(22);
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam205):
                        enumParam = enumParam205;
                    case Active(enumParam206):
                        enumParam = enumParam206;
                    case Talisman(enumParam207):
                        enumParam = enumParam207;
                    case BagItem(enumParam208):
                        enumParam = enumParam208;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam209):
                        enumParam = enumParam209;
                    case PreciousLoot(enumParam210):
                        enumParam = enumParam210;
                    case Meta(enumParam211):
                        enumParam = enumParam211;
                    case Perk(enumParam212):
                        enumParam = enumParam212;
                    case Skin(enumParam213):
                        enumParam = enumParam213;
                    case Head(enumParam214):
                        enumParam = enumParam214;
                    case Aspect(enumParam215):
                        enumParam = enumParam215;
                    case BossRushStatueUnlock(enumParam216):
                        enumParam = enumParam216;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        owner.setAffectS(22, cast(itemData.props.buff, Float));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1382023168) && this.owner.dy >= 0.0) {
            this.owner.dy = 0.0;
        }
        var enumParam: String;
        if (!this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.cd.fastCheck.exists(1379926016)) {
            var prevDx: Float = this.owner.dx;
            var prevBdx: Float = this.owner.bdx;
            var owner5: Entity = this.owner;
            var value: Float = this.startY - (owner5.cy + owner5.yr) * 24.0;
            var dist: Float = (value < 0.0 ? -value : value);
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
                        case Weapon(enumParam611):
                            enumParam = enumParam611;
                        case Active(enumParam612):
                            enumParam = enumParam612;
                        case Talisman(enumParam613):
                            enumParam = enumParam613;
                        case BagItem(enumParam614):
                            enumParam = enumParam614;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam615):
                            enumParam = enumParam615;
                        case PreciousLoot(enumParam616):
                            enumParam = enumParam616;
                        case Meta(enumParam617):
                            enumParam = enumParam617;
                        case Perk(enumParam618):
                            enumParam = enumParam618;
                        case Skin(enumParam619):
                            enumParam = enumParam619;
                        case Head(enumParam620):
                            enumParam = enumParam620;
                        case Aspect(enumParam621):
                            enumParam = enumParam621;
                        case BossRushStatueUnlock(enumParam622):
                            enumParam = enumParam622;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var tie: Float = cast(itemData.props.height, Float) * 24.0;
            this.diveSkill.overrideHeightIgnored((dist < tie ? 0 : 1));
            this.diveSkill.prepare();
            var owner2: en.Hero = (cast this.owner : en.Hero);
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
                        case Weapon(enumParam623):
                            enumParam = enumParam623;
                        case Active(enumParam624):
                            enumParam = enumParam624;
                        case Talisman(enumParam625):
                            enumParam = enumParam625;
                        case BagItem(enumParam626):
                            enumParam = enumParam626;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam627):
                            enumParam = enumParam627;
                        case PreciousLoot(enumParam628):
                            enumParam = enumParam628;
                        case Meta(enumParam629):
                            enumParam = enumParam629;
                        case Perk(enumParam630):
                            enumParam = enumParam630;
                        case Skin(enumParam631):
                            enumParam = enumParam631;
                        case Head(enumParam632):
                            enumParam = enumParam632;
                        case Aspect(enumParam633):
                            enumParam = enumParam633;
                        case BossRushStatueUnlock(enumParam634):
                            enumParam = enumParam634;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            owner2.disableRepellingForS(cast(itemData2.props.duration2, Float), null);
            var owner3: en.Hero = (cast this.owner : en.Hero);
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
                        case Weapon(enumParam635):
                            enumParam = enumParam635;
                        case Active(enumParam636):
                            enumParam = enumParam636;
                        case Talisman(enumParam637):
                            enumParam = enumParam637;
                        case BagItem(enumParam638):
                            enumParam = enumParam638;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam639):
                            enumParam = enumParam639;
                        case PreciousLoot(enumParam640):
                            enumParam = enumParam640;
                        case Meta(enumParam641):
                            enumParam = enumParam641;
                        case Perk(enumParam642):
                            enumParam = enumParam642;
                        case Skin(enumParam643):
                            enumParam = enumParam643;
                        case Head(enumParam644):
                            enumParam = enumParam644;
                        case Aspect(enumParam645):
                            enumParam = enumParam645;
                        case BossRushStatueUnlock(enumParam646):
                            enumParam = enumParam646;
                    }
                    item5._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item5._itemData);
            }
            owner3.setAffectS(11, cast(itemData3.props.duration2, Float));
            var owner4: en.Hero = (cast this.owner : en.Hero);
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
                        case Weapon(enumParam647):
                            enumParam = enumParam647;
                        case Active(enumParam648):
                            enumParam = enumParam648;
                        case Talisman(enumParam649):
                            enumParam = enumParam649;
                        case BagItem(enumParam650):
                            enumParam = enumParam650;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam651):
                            enumParam = enumParam651;
                        case PreciousLoot(enumParam652):
                            enumParam = enumParam652;
                        case Meta(enumParam653):
                            enumParam = enumParam653;
                        case Perk(enumParam654):
                            enumParam = enumParam654;
                        case Skin(enumParam655):
                            enumParam = enumParam655;
                        case Head(enumParam656):
                            enumParam = enumParam656;
                        case Aspect(enumParam657):
                            enumParam = enumParam657;
                        case BossRushStatueUnlock(enumParam658):
                            enumParam = enumParam658;
                    }
                    item6._itemData = dataItem4.byId.get(enumParam);
                }
                itemData4 = (cast item6._itemData);
            }
            owner4.setAffectS(12, cast(itemData4.props.duration2, Float));
            this.owner.dx = prevDx;
            var owner6: Entity = this.owner;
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
                        case Weapon(enumParam659):
                            enumParam = enumParam659;
                        case Active(enumParam660):
                            enumParam = enumParam660;
                        case Talisman(enumParam661):
                            enumParam = enumParam661;
                        case BagItem(enumParam662):
                            enumParam = enumParam662;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam663):
                            enumParam = enumParam663;
                        case PreciousLoot(enumParam664):
                            enumParam = enumParam664;
                        case Meta(enumParam665):
                            enumParam = enumParam665;
                        case Perk(enumParam666):
                            enumParam = enumParam666;
                        case Skin(enumParam667):
                            enumParam = enumParam667;
                        case Head(enumParam668):
                            enumParam = enumParam668;
                        case Aspect(enumParam669):
                            enumParam = enumParam669;
                        case BossRushStatueUnlock(enumParam670):
                            enumParam = enumParam670;
                    }
                    item7._itemData = dataItem5.byId.get(enumParam);
                }
                itemData5 = (cast item7._itemData);
            }
            owner6.bump(prevBdx, cast(itemData5.props.power2, Float), null);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1382023168);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1377828864, 99999.0 * this.cd.baseFps, false);
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(1379926016) && (this.stompLeft != -1.0 || this.stompRight != -1.0)) {
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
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
                        case Weapon(enumParam671):
                            enumParam = enumParam671;
                        case Active(enumParam672):
                            enumParam = enumParam672;
                        case Talisman(enumParam673):
                            enumParam = enumParam673;
                        case BagItem(enumParam674):
                            enumParam = enumParam674;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam675):
                            enumParam = enumParam675;
                        case PreciousLoot(enumParam676):
                            enumParam = enumParam676;
                        case Meta(enumParam677):
                            enumParam = enumParam677;
                        case Perk(enumParam678):
                            enumParam = enumParam678;
                        case Skin(enumParam679):
                            enumParam = enumParam679;
                        case Head(enumParam680):
                            enumParam = enumParam680;
                        case Aspect(enumParam681):
                            enumParam = enumParam681;
                        case BossRushStatueUnlock(enumParam682):
                            enumParam = enumParam682;
                    }
                    item8._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            var value2: Float = cast(itemData6.props.tick, Float) * cd5.baseFps;
            var flag2: Bool;
            if (cd4.fastCheck.exists(1384120320)) {
                flag2 = true;
            } else {
                var value3: Float;
                cd4._setF(1384120320, value2, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var itemData7: Rows.ItemRow2;
            if (this.item == null) {
                itemData7 = null;
            } else {
                var item9: tool.InventItem;
                item9 = this.item;
                if (item9._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var kind8: tool.InventItemKind;
                    kind8 = item9.kind;
                    switch (kind8) {
                        case Weapon(enumParam683):
                            enumParam = enumParam683;
                        case Active(enumParam684):
                            enumParam = enumParam684;
                        case Talisman(enumParam685):
                            enumParam = enumParam685;
                        case BagItem(enumParam686):
                            enumParam = enumParam686;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam687):
                            enumParam = enumParam687;
                        case PreciousLoot(enumParam688):
                            enumParam = enumParam688;
                        case Meta(enumParam689):
                            enumParam = enumParam689;
                        case Perk(enumParam690):
                            enumParam = enumParam690;
                        case Skin(enumParam691):
                            enumParam = enumParam691;
                        case Head(enumParam692):
                            enumParam = enumParam692;
                        case Aspect(enumParam693):
                            enumParam = enumParam693;
                        case BossRushStatueUnlock(enumParam694):
                            enumParam = enumParam694;
                    }
                    item9._itemData = dataItem7.byId.get(enumParam);
                }
                itemData7 = (cast item9._itemData);
            }
            this.stompHit(itemData7, this.stompLeft, this.stompY, -1);
            var itemData8: Rows.ItemRow2;
            if (this.item == null) {
                itemData8 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                if (item10._itemData == null) {
                    var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem8 = Data.item;
                    var kind9: tool.InventItemKind;
                    kind9 = item10.kind;
                    switch (kind9) {
                        case Weapon(enumParam695):
                            enumParam = enumParam695;
                        case Active(enumParam696):
                            enumParam = enumParam696;
                        case Talisman(enumParam697):
                            enumParam = enumParam697;
                        case BagItem(enumParam698):
                            enumParam = enumParam698;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam699):
                            enumParam = enumParam699;
                        case PreciousLoot(enumParam700):
                            enumParam = enumParam700;
                        case Meta(enumParam701):
                            enumParam = enumParam701;
                        case Perk(enumParam702):
                            enumParam = enumParam702;
                        case Skin(enumParam703):
                            enumParam = enumParam703;
                        case Head(enumParam704):
                            enumParam = enumParam704;
                        case Aspect(enumParam705):
                            enumParam = enumParam705;
                        case BossRushStatueUnlock(enumParam706):
                            enumParam = enumParam706;
                    }
                    item10._itemData = dataItem8.byId.get(enumParam);
                }
                itemData8 = (cast item10._itemData);
            }
            this.stompHit(itemData8, this.stompRight, this.stompY, 1);
            if (this.stompLeft != -1.0) {
                var stompLeft2: Float;
                var rtBatchstompLeft = this;
                stompLeft2 = rtBatchstompLeft.stompLeft;
                var itemData9: Rows.ItemRow2;
                if (this.item == null) {
                    itemData9 = null;
                } else {
                    var item11: tool.InventItem;
                    item11 = this.item;
                    if (item11._itemData == null) {
                        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem9 = Data.item;
                        var kind10: tool.InventItemKind;
                        kind10 = item11.kind;
                        switch (kind10) {
                            case Weapon(enumParam707):
                                enumParam = enumParam707;
                            case Active(enumParam708):
                                enumParam = enumParam708;
                            case Talisman(enumParam709):
                                enumParam = enumParam709;
                            case BagItem(enumParam710):
                                enumParam = enumParam710;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam711):
                                enumParam = enumParam711;
                            case PreciousLoot(enumParam712):
                                enumParam = enumParam712;
                            case Meta(enumParam713):
                                enumParam = enumParam713;
                            case Perk(enumParam714):
                                enumParam = enumParam714;
                            case Skin(enumParam715):
                                enumParam = enumParam715;
                            case Head(enumParam716):
                                enumParam = enumParam716;
                            case Aspect(enumParam717):
                                enumParam = enumParam717;
                            case BossRushStatueUnlock(enumParam718):
                                enumParam = enumParam718;
                        }
                        item11._itemData = dataItem9.byId.get(enumParam);
                    }
                    itemData9 = (cast item11._itemData);
                }
                rtBatchstompLeft.stompLeft = stompLeft2 - cast(itemData9.props.speed, Float);
                var stompLeft3: Float;
                stompLeft3 = this.stompLeft;
                var stompStart2: Float;
                stompStart2 = this.stompStart;
                var itemData10: Rows.ItemRow2;
                if (this.item == null) {
                    itemData10 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    if (item12._itemData == null) {
                        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem10 = Data.item;
                        var kind11: tool.InventItemKind;
                        kind11 = item12.kind;
                        switch (kind11) {
                            case Weapon(enumParam719):
                                enumParam = enumParam719;
                            case Active(enumParam720):
                                enumParam = enumParam720;
                            case Talisman(enumParam721):
                                enumParam = enumParam721;
                            case BagItem(enumParam722):
                                enumParam = enumParam722;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam723):
                                enumParam = enumParam723;
                            case PreciousLoot(enumParam724):
                                enumParam = enumParam724;
                            case Meta(enumParam725):
                                enumParam = enumParam725;
                            case Perk(enumParam726):
                                enumParam = enumParam726;
                            case Skin(enumParam727):
                                enumParam = enumParam727;
                            case Head(enumParam728):
                                enumParam = enumParam728;
                            case Aspect(enumParam729):
                                enumParam = enumParam729;
                            case BossRushStatueUnlock(enumParam730):
                                enumParam = enumParam730;
                        }
                        item12._itemData = dataItem10.byId.get(enumParam);
                    }
                    itemData10 = (cast item12._itemData);
                }
                var flag3: Bool;
                if (!(stompStart2 - cast(itemData10.props.distance, Float) >= stompLeft3)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var stompLeft4: Int;
                    stompLeft4 = Std.int(this.stompLeft);
                    var stompY2: Int;
                    stompY2 = this.stompY;
                    flag3 = map2.hasColl(stompLeft4, stompY2) && !this.checkIfCanDestroyCollision(Std.int(this.stompLeft), this.stompY);
                } else {
                    flag3 = true;
                }
                var flag4: Bool;
                if (!flag3) {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var stompLeft5: Int;
                    stompLeft5 = Std.int(this.stompLeft);
                    var n: Int;
                    n = this.stompY + 1;
                    flag4 = !(map3.hasColl(stompLeft5, n));
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    this.stompLeft = -1.0;
                }
            }
            if (this.stompRight != -1.0) {
                var stompRight2: Float;
                var rtBatchstompRight = this;
                stompRight2 = rtBatchstompRight.stompRight;
                var itemData11: Rows.ItemRow2;
                if (this.item == null) {
                    itemData11 = null;
                } else {
                    var item13: tool.InventItem;
                    item13 = this.item;
                    if (item13._itemData == null) {
                        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem11 = Data.item;
                        var kind12: tool.InventItemKind;
                        kind12 = item13.kind;
                        switch (kind12) {
                            case Weapon(enumParam731):
                                enumParam = enumParam731;
                            case Active(enumParam732):
                                enumParam = enumParam732;
                            case Talisman(enumParam733):
                                enumParam = enumParam733;
                            case BagItem(enumParam734):
                                enumParam = enumParam734;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam735):
                                enumParam = enumParam735;
                            case PreciousLoot(enumParam736):
                                enumParam = enumParam736;
                            case Meta(enumParam737):
                                enumParam = enumParam737;
                            case Perk(enumParam738):
                                enumParam = enumParam738;
                            case Skin(enumParam739):
                                enumParam = enumParam739;
                            case Head(enumParam740):
                                enumParam = enumParam740;
                            case Aspect(enumParam741):
                                enumParam = enumParam741;
                            case BossRushStatueUnlock(enumParam742):
                                enumParam = enumParam742;
                        }
                        item13._itemData = dataItem11.byId.get(enumParam);
                    }
                    itemData11 = (cast item13._itemData);
                }
                rtBatchstompRight.stompRight = stompRight2 + cast(itemData11.props.speed, Float);
                var stompRight3: Float;
                stompRight3 = this.stompRight;
                var stompStart3: Float;
                stompStart3 = this.stompStart;
                var itemData12: Rows.ItemRow2;
                if (this.item == null) {
                    itemData12 = null;
                } else {
                    var item14: tool.InventItem;
                    item14 = this.item;
                    if (item14._itemData == null) {
                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem12 = Data.item;
                        var kind13: tool.InventItemKind;
                        kind13 = item14.kind;
                        switch (kind13) {
                            case Weapon(enumParam743):
                                enumParam = enumParam743;
                            case Active(enumParam744):
                                enumParam = enumParam744;
                            case Talisman(enumParam745):
                                enumParam = enumParam745;
                            case BagItem(enumParam746):
                                enumParam = enumParam746;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam747):
                                enumParam = enumParam747;
                            case PreciousLoot(enumParam748):
                                enumParam = enumParam748;
                            case Meta(enumParam749):
                                enumParam = enumParam749;
                            case Perk(enumParam750):
                                enumParam = enumParam750;
                            case Skin(enumParam751):
                                enumParam = enumParam751;
                            case Head(enumParam752):
                                enumParam = enumParam752;
                            case Aspect(enumParam753):
                                enumParam = enumParam753;
                            case BossRushStatueUnlock(enumParam754):
                                enumParam = enumParam754;
                        }
                        item14._itemData = dataItem12.byId.get(enumParam);
                    }
                    itemData12 = (cast item14._itemData);
                }
                var flag5: Bool;
                if (!(stompRight3 >= stompStart3 + cast(itemData12.props.distance, Float))) {
                    var map4: LevelMap;
                    map4 = this.owner._level.map;
                    var stompRight4: Int;
                    stompRight4 = Std.int(this.stompRight);
                    var stompY3: Int;
                    stompY3 = this.stompY;
                    flag5 = map4.hasColl(stompRight4, stompY3) && !this.checkIfCanDestroyCollision(Std.int(this.stompRight), this.stompY);
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var stompRight5: Int;
                    stompRight5 = Std.int(this.stompRight);
                    var n2: Int;
                    n2 = this.stompY + 1;
                    flag6 = !(map5.hasColl(stompRight5, n2));
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    this.stompRight = -1.0;
                }
            }
        }
        if (this.stompLeft == -1.0 && this.stompRight == -1.0 && !this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function checkIfCanDestroyCollision(caseX: Int, caseY: Int): Bool {
        var destroyedCollision: Bool = false;
        var flag: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == caseX && entity.cy == caseY) {
                    var owner2: en.Hero;
                    owner2 = (cast this.owner : en.Hero);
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
                    tool.atk.AttackUtils.createFromHeroAndHit(owner2, itemData.props.power, null, entity);
                    if (Std.is(entity, en.inter.BreakableTile)) {
                        destroyedCollision = true;
                    }
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == caseX && nearEntity.cy == caseY - 1 || nearEntity.cx == caseX && nearEntity.cy == caseY - 2) {
                            var owner3: en.Hero;
                            owner3 = (cast this.owner : en.Hero);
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
                            tool.atk.AttackUtils.createFromHeroAndHit(owner3, itemData2.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
        return destroyedCollision;
    }

    public function stompHit(inf: Rows.ItemRow2, scx: Float, scy: Int, dir: Int): Void {
        if (inf.props.distance != null) {
            var value: Float = scx - this.stompStart;
            var varPow: Float;
            var pow: Float = 1.0 - (value < 0.0 ? -value : value) / cast(inf.props.distance, Float);
            varPow = pow;
        }
        this.owner._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, this.fxRc, this.fxC, this.fxBigRockTile, this.fxSmallRockTile);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this.owner._level.viewport.shakeS(0.0, 0.3, 1.0);
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner) && e1.cy >= scy - 1 && scy >= e1.cy) {
                var value2: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                var flag: Bool;
                if ((value2 < 0.0 ? -value2 : value2) <= 48.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var n: Int;
                    n = 1386217472 | (this.item.permanentId & 2097151);
                    var value3: Float;
                    value3 = cast(inf.props.effectCD, Float) * e1.cd.baseFps;
                    var flag2: Bool;
                    if (e1Cd.fastCheck.exists(n)) {
                        flag2 = true;
                    } else {
                        var value4: Float;
                        e1Cd._setF(n, value3, false);
                        flag2 = false;
                    }
                    flag = !flag2;
                } else {
                    flag = false;
                }
                if (flag) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem((cast this.owner : en.Hero), this.item, inf.props.power);
                    a.addTag(7);
                    a.addTag(9);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var owner3: Entity;
                        owner3 = this.owner;
                        var dir2: Int = (e1 == null ? owner3.dir : ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                        e1.bump(dir2 * cast(inf.props.bump, Float), 0.3, null);
                    }
                }
            }
        }
        var flag3: Bool;
        if (this.owner._level != null) {
            var n2: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (n2 != null) {
                flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
            } else {
                if (null != null) {
                    flag3 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag3 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag3 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag3 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag3 = false;
        }
        if (flag3) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == Std.int(scx + dir) && entity.cy == scy) {
                    tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, entity);
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 1 || nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 2) {
                            tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
    }

    public function getDiveAttackData(): Rows.HeroSkillsRow {
        var rtBatchRecord: { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; } = cast Data.hero.byId.get("Beheaded");
        var rtBatchList = (cast rtBatchRecord.skills : Array<Rows.HeroSkillsRow>);
        var rtBatchPos = 0;
        while (rtBatchPos < rtBatchList.length) {
            var skill = rtBatchList[rtBatchPos++];
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/pow/SeismicStomp.hx", lineNumber: 213, className: "pow.SeismicStomp", methodName: "getDiveAttackData" });
        return null;
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var value: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1377828864)) {
            var cd2: tool.Cooldown = this.cd;
            var value2: Float = 0.001 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1388314624)) {
                flag = true;
            } else {
                cd2._setF(1388314624, value2, false);
                flag = false;
            }
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        if (flag2) {
            tool.OnionSkin.fromEntity(this.owner, null, 16737860, cast 1, 0.5);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.remove(this.destroy);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.remove(this.onOwnerDiveAttackLand);
    }
}
