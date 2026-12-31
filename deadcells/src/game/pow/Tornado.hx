// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;

class Tornado extends Power {
    @:s public var dir: Int;
    @:s public var dx: Float;
    @:s public var curX: Float;
    @:s public var curY: Float;
    @:s public var onGround: Bool;
    @:s public var speed: Float;
    @:s public var tickRate: Float;
    @:s public var sharknado: Bool = false;
    public var area: tool.Area;

    public function new(e: Entity, i: tool.InventItem) {
        super(e, i);
        this.onGround = true;
        var owner2: Entity = this.owner;
        this.curX = (owner2.cx + owner2.xr) * 24.0;
        var owner3: Entity = this.owner;
        this.curY = (owner3.cy + owner3.yr) * 24.0;
        @:bypassAccessor this.dir = this.owner.dir;
        this.dx = 0.0;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam115):
                        enumParam = enumParam115;
                    case Active(enumParam116):
                        enumParam = enumParam116;
                    case Talisman(enumParam117):
                        enumParam = enumParam117;
                    case BagItem(enumParam118):
                        enumParam = enumParam118;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam119):
                        enumParam = enumParam119;
                    case PreciousLoot(enumParam120):
                        enumParam = enumParam120;
                    case Meta(enumParam121):
                        enumParam = enumParam121;
                    case Perk(enumParam122):
                        enumParam = enumParam122;
                    case Skin(enumParam123):
                        enumParam = enumParam123;
                    case Head(enumParam124):
                        enumParam = enumParam124;
                    case Aspect(enumParam125):
                        enumParam = enumParam125;
                    case BossRushStatueUnlock(enumParam126):
                        enumParam = enumParam126;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        super.setDurationS(cast(itemData.props.duration, Float));
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var enumParam: String;
                switch (kind3) {
                    case Weapon(enumParam127):
                        enumParam = enumParam127;
                    case Active(enumParam128):
                        enumParam = enumParam128;
                    case Talisman(enumParam129):
                        enumParam = enumParam129;
                    case BagItem(enumParam130):
                        enumParam = enumParam130;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam131):
                        enumParam = enumParam131;
                    case PreciousLoot(enumParam132):
                        enumParam = enumParam132;
                    case Meta(enumParam133):
                        enumParam = enumParam133;
                    case Perk(enumParam134):
                        enumParam = enumParam134;
                    case Skin(enumParam135):
                        enumParam = enumParam135;
                    case Head(enumParam136):
                        enumParam = enumParam136;
                    case Aspect(enumParam137):
                        enumParam = enumParam137;
                    case BossRushStatueUnlock(enumParam138):
                        enumParam = enumParam138;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var propsSpeed: Null<Float> = itemData2.props.speed;
        this.speed = cast(propsSpeed, Float);
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                var enumParam: String;
                switch (kind4) {
                    case Weapon(enumParam139):
                        enumParam = enumParam139;
                    case Active(enumParam140):
                        enumParam = enumParam140;
                    case Talisman(enumParam141):
                        enumParam = enumParam141;
                    case BagItem(enumParam142):
                        enumParam = enumParam142;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam143):
                        enumParam = enumParam143;
                    case PreciousLoot(enumParam144):
                        enumParam = enumParam144;
                    case Meta(enumParam145):
                        enumParam = enumParam145;
                    case Perk(enumParam146):
                        enumParam = enumParam146;
                    case Skin(enumParam147):
                        enumParam = enumParam147;
                    case Head(enumParam148):
                        enumParam = enumParam148;
                    case Aspect(enumParam149):
                        enumParam = enumParam149;
                    case BossRushStatueUnlock(enumParam150):
                        enumParam = enumParam150;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        this.tickRate = cast(itemData3.props.tick, Float);
        if (this.item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickRate *= 0.5;
        }
    }

    public function updateSoundPosition(c: hxd.snd.Channel): Void {
        var s: hxd.snd.effect.Spatialization = (cast c.getEffect(hxd.snd.effect.Spatialization) : hxd.snd.effect.Spatialization);
        s.position.x = this.curX / 24.0;
        s.position.y = this.curY / 24.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var viewport: Viewport = this.owner._level.viewport;
        var value: Float = this.curX - viewport.x;
        var flag: Bool;
        if (((viewport.wid >> 1) + 200 : Float) >= (value < 0.0 ? -value : value)) {
            var value2: Float = this.curY - viewport.y;
            flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + 200 : Float);
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            var value3: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(-1937768448)) {
                flag2 = true;
            } else {
                var value4: Float;
                cd2._setF(-1937768448, value3, false);
                flag2 = false;
            }
            if (!flag2) {
                var enumParam: String;
                if (this.sharknado) {
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var curX2: Float;
                    curX2 = this.curX;
                    var curY2: Float;
                    curY2 = this.curY;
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
                                case Weapon(enumParam373):
                                    enumParam = enumParam373;
                                case Active(enumParam374):
                                    enumParam = enumParam374;
                                case Talisman(enumParam375):
                                    enumParam = enumParam375;
                                case BagItem(enumParam376):
                                    enumParam = enumParam376;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam377):
                                    enumParam = enumParam377;
                                case PreciousLoot(enumParam378):
                                    enumParam = enumParam378;
                                case Meta(enumParam379):
                                    enumParam = enumParam379;
                                case Perk(enumParam380):
                                    enumParam = enumParam380;
                                case Skin(enumParam381):
                                    enumParam = enumParam381;
                                case Head(enumParam382):
                                    enumParam = enumParam382;
                                case Aspect(enumParam383):
                                    enumParam = enumParam383;
                                case BossRushStatueUnlock(enumParam384):
                                    enumParam = enumParam384;
                            }
                            item3._itemData = dataItem.byId.get(enumParam);
                        }
                        itemData = (cast item3._itemData);
                    }
                    var value5: Float;
                    value5 = 24.0 * cast(itemData.props.width, Float);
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
                            item4._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData2 = (cast item4._itemData);
                    }
                    fx2.tornado(curX2, curY2, value5, 24.0 * cast(itemData2.props.height, Float), this.dx, 3594456, 3048661);
                } else {
                    var fx3: Fx;
                    fx3 = this.owner._level.fx;
                    var curX3: Float;
                    curX3 = this.curX;
                    var curY3: Float;
                    curY3 = this.curY;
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
                            item5._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item5._itemData);
                    }
                    var value6: Float;
                    value6 = 24.0 * cast(itemData3.props.width, Float);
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
                            item6._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item6._itemData);
                    }
                    fx3.tornado(curX3, curY3, value6, 24.0 * cast(itemData4.props.height, Float), this.dx, 12075813, 8078903);
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var value7: Float = 0.06 * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.fastCheck.exists(-1935671296)) {
                flag3 = true;
            } else {
                var value8: Float;
                cd3._setF(-1935671296, value7, false);
                flag3 = false;
            }
            var flag4: Bool;
            if (!flag3) {
                var map: LevelMap;
                map = this.owner._level.map;
                var n: Int;
                n = Std.int(this.curX / 24.0);
                var n2: Int;
                n2 = Std.int((this.curY - 5.0) / 24.0) - 2;
                flag4 = map.getGroundY(n, n2) - n2 <= 4;
            } else {
                flag4 = false;
            }
            if (flag4) {
                if (this.sharknado) {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 3594456, 3279611);
                } else {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 14179133, 10377799);
                }
            }
            var flag5: Bool;
            if (this.sharknado && !this.cd.fastCheck.exists(-1933574144)) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                var value9: Float;
                value9 = 0.7 * this.cd.baseFps;
                var flag6: Bool;
                if (cd4.fastCheck.exists(-1931476992)) {
                    flag6 = true;
                } else {
                    var value10: Float;
                    cd4._setF(-1931476992, value9, false);
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            if (flag5) {
                var hero: en.Hero;
                hero = (cast this.owner : en.Hero);
                var sharkW: tool.Cooldown.Weapon;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var i: Int;
                    i = 0;
                    var n3: Int;
                    n3 = Std.int((1.0 - (1.0 - this.cd._getRatio(241172480))) * cast((cast Data.truelle.byId.get("SharkTornado") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0[1], Float)) + 1;
                    while (i < n3) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.area == null) {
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
                        case Weapon(enumParam84):
                            enumParam = enumParam84;
                        case Active(enumParam85):
                            enumParam = enumParam85;
                        case Talisman(enumParam86):
                            enumParam = enumParam86;
                        case BagItem(enumParam87):
                            enumParam = enumParam87;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam88):
                            enumParam = enumParam88;
                        case PreciousLoot(enumParam89):
                            enumParam = enumParam89;
                        case Meta(enumParam90):
                            enumParam = enumParam90;
                        case Perk(enumParam91):
                            enumParam = enumParam91;
                        case Skin(enumParam92):
                            enumParam = enumParam92;
                        case Head(enumParam93):
                            enumParam = enumParam93;
                        case Aspect(enumParam94):
                            enumParam = enumParam94;
                        case BossRushStatueUnlock(enumParam95):
                            enumParam = enumParam95;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var value: Float = cast(itemData.props.width, Float) * 24.0;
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
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            this.area = new tool.Area(value, cast(itemData2.props.height, Float) * 24.0);
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            var sfx: Event = audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_tornado.wav", hxd.res.Sound) : hxd.res.Sound), this.curX, this.curY, 0.4, null, null);
            sfx.holdWhile(() -> !this.destroyed, true, 0.2, this.updateSoundPosition);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var value: Float = Std.int(this.curX / 24.0);
        var value2: Float = Std.int((this.curY - 5.0) / 24.0) - 2;
        var value3: Float = owner2.cx + owner2.xr;
        var value4: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei;
        var value5: Float = value + 0.5;
        var rpY = value2 + 0.5;
        var value6: Float = Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - rpY) * (value4 - rpY));
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam3504):
                        enumParam = enumParam3504;
                    case Active(enumParam3505):
                        enumParam = enumParam3505;
                    case Talisman(enumParam3506):
                        enumParam = enumParam3506;
                    case BagItem(enumParam3507):
                        enumParam = enumParam3507;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam3508):
                        enumParam = enumParam3508;
                    case PreciousLoot(enumParam3509):
                        enumParam = enumParam3509;
                    case Meta(enumParam3510):
                        enumParam = enumParam3510;
                    case Perk(enumParam3511):
                        enumParam = enumParam3511;
                    case Skin(enumParam3512):
                        enumParam = enumParam3512;
                    case Head(enumParam3513):
                        enumParam = enumParam3513;
                    case Aspect(enumParam3514):
                        enumParam = enumParam3514;
                    case BossRushStatueUnlock(enumParam3515):
                        enumParam = enumParam3515;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        if (cast(itemData.props.width, Float) * 0.5 >= value6) {
            (cast this.owner : en.Hero).pushScarf(Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        }
        var map2: LevelMap = this.owner._level.map;
        var n: Int = Std.int(this.curX / 24.0);
        var n2: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
        var flag: Bool = (n >= 0 && n < map2.wid && n2 >= 0 && n2 < map2.hei ? map2.collisions[n + n2 * map2.wid] & 1 != 0 : true);
        if (!flag) {
            this.onGround = false;
        }
        if (!this.onGround) {
            this.curY += 10.0;
            var map3: LevelMap = this.owner._level.map;
            var n3: Int = Std.int(this.curX / 24.0);
            var n4: Int = Std.int((this.curY - 5.0) / 24.0);
            if (map3.hasColl(n3, n4)) {
                this.onGround = true;
                var curY: Int;
                curY = Std.int((this.curY - 5.0) / 24.0) * 24 - 1;
                this.curY = curY;
            }
        }
        if (this.onGround) {
            var hasColl: Bool;
            if (this.dir == 1) {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var n5: Int;
                n5 = Std.int(this.curX / 24.0);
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
                        var enumParam: String;
                        switch (kind3) {
                            case Weapon(enumParam3516):
                                enumParam = enumParam3516;
                            case Active(enumParam3517):
                                enumParam = enumParam3517;
                            case Talisman(enumParam3518):
                                enumParam = enumParam3518;
                            case BagItem(enumParam3519):
                                enumParam = enumParam3519;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam3520):
                                enumParam = enumParam3520;
                            case PreciousLoot(enumParam3521):
                                enumParam = enumParam3521;
                            case Meta(enumParam3522):
                                enumParam = enumParam3522;
                            case Perk(enumParam3523):
                                enumParam = enumParam3523;
                            case Skin(enumParam3524):
                                enumParam = enumParam3524;
                            case Head(enumParam3525):
                                enumParam = enumParam3525;
                            case Aspect(enumParam3526):
                                enumParam = enumParam3526;
                            case BossRushStatueUnlock(enumParam3527):
                                enumParam = enumParam3527;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item4._itemData);
                }
                var n6: Int;
                n6 = n5 + Std.int(cast(itemData2.props.width, Float) * 0.5);
                var n7: Int;
                n7 = Std.int((this.curY - 5.0) / 24.0) + -1;
                hasColl = map4.hasColl(n6, n7);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                @:bypassAccessor this.dir = -1;
            } else {
                var hasColl2: Bool;
                if (this.dir == -1) {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var n8: Int;
                    n8 = Std.int(this.curX / 24.0);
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
                            var enumParam: String;
                            switch (kind4) {
                                case Weapon(enumParam3528):
                                    enumParam = enumParam3528;
                                case Active(enumParam3529):
                                    enumParam = enumParam3529;
                                case Talisman(enumParam3530):
                                    enumParam = enumParam3530;
                                case BagItem(enumParam3531):
                                    enumParam = enumParam3531;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam3532):
                                    enumParam = enumParam3532;
                                case PreciousLoot(enumParam3533):
                                    enumParam = enumParam3533;
                                case Meta(enumParam3534):
                                    enumParam = enumParam3534;
                                case Perk(enumParam3535):
                                    enumParam = enumParam3535;
                                case Skin(enumParam3536):
                                    enumParam = enumParam3536;
                                case Head(enumParam3537):
                                    enumParam = enumParam3537;
                                case Aspect(enumParam3538):
                                    enumParam = enumParam3538;
                                case BossRushStatueUnlock(enumParam3539):
                                    enumParam = enumParam3539;
                            }
                            item5._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item5._itemData);
                    }
                    var n9: Int;
                    n9 = n8 - Std.int(cast(itemData3.props.width, Float) * 0.5);
                    var n10: Int;
                    n10 = Std.int((this.curY - 5.0) / 24.0) + -1;
                    hasColl2 = map5.hasColl(n9, n10);
                } else {
                    hasColl2 = false;
                }
                if (hasColl2) {
                    @:bypassAccessor this.dir = 1;
                }
            }
            {
                var hasColl3: Bool;
                if (this.dir == 1) {
                    var map6: LevelMap;
                    map6 = this.owner._level.map;
                    var n11: Int;
                    n11 = Std.int(this.curX / 24.0);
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
                            var enumParam: String;
                            switch (kind5) {
                                case Weapon(enumParam3540):
                                    enumParam = enumParam3540;
                                case Active(enumParam3541):
                                    enumParam = enumParam3541;
                                case Talisman(enumParam3542):
                                    enumParam = enumParam3542;
                                case BagItem(enumParam3543):
                                    enumParam = enumParam3543;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam3544):
                                    enumParam = enumParam3544;
                                case PreciousLoot(enumParam3545):
                                    enumParam = enumParam3545;
                                case Meta(enumParam3546):
                                    enumParam = enumParam3546;
                                case Perk(enumParam3547):
                                    enumParam = enumParam3547;
                                case Skin(enumParam3548):
                                    enumParam = enumParam3548;
                                case Head(enumParam3549):
                                    enumParam = enumParam3549;
                                case Aspect(enumParam3550):
                                    enumParam = enumParam3550;
                                case BossRushStatueUnlock(enumParam3551):
                                    enumParam = enumParam3551;
                            }
                            item6._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item6._itemData);
                    }
                    var n12: Int;
                    n12 = n11 + Std.int(cast(itemData4.props.width, Float) * 0.5);
                    var n13: Int;
                    n13 = Std.int((this.curY - 5.0) / 24.0);
                    hasColl3 = map6.hasColl(n12, n13);
                } else {
                    hasColl3 = false;
                }
                if (hasColl3) {
                    @:bypassAccessor this.dir = -1;
                } else {
                    var hasColl4: Bool;
                    if (this.dir == -1) {
                        var map7: LevelMap;
                        map7 = this.owner._level.map;
                        var n14: Int;
                        n14 = Std.int(this.curX / 24.0);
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
                                var enumParam: String;
                                switch (kind6) {
                                    case Weapon(enumParam3552):
                                        enumParam = enumParam3552;
                                    case Active(enumParam3553):
                                        enumParam = enumParam3553;
                                    case Talisman(enumParam3554):
                                        enumParam = enumParam3554;
                                    case BagItem(enumParam3555):
                                        enumParam = enumParam3555;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam3556):
                                        enumParam = enumParam3556;
                                    case PreciousLoot(enumParam3557):
                                        enumParam = enumParam3557;
                                    case Meta(enumParam3558):
                                        enumParam = enumParam3558;
                                    case Perk(enumParam3559):
                                        enumParam = enumParam3559;
                                    case Skin(enumParam3560):
                                        enumParam = enumParam3560;
                                    case Head(enumParam3561):
                                        enumParam = enumParam3561;
                                    case Aspect(enumParam3562):
                                        enumParam = enumParam3562;
                                    case BossRushStatueUnlock(enumParam3563):
                                        enumParam = enumParam3563;
                                }
                                item7._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData5 = (cast item7._itemData);
                        }
                        var n15: Int;
                        n15 = n14 - Std.int(cast(itemData5.props.width, Float) * 0.5);
                        var n16: Int;
                        n16 = Std.int((this.curY - 5.0) / 24.0);
                        hasColl4 = map7.hasColl(n15, n16);
                    } else {
                        hasColl4 = false;
                    }
                    if (hasColl4) {
                        @:bypassAccessor this.dir = 1;
                    }
                }
            }
            var flag2: Bool;
            if (this.dir == 1) {
                var map8: LevelMap;
                map8 = this.owner._level.map;
                var n17: Int;
                n17 = Std.int(this.curX / 24.0) + this.dir;
                var n18: Int;
                n18 = Std.int((this.curY - 5.0) / 24.0) + 1;
                flag2 = !(map8.hasColl(n17, n18));
            } else {
                flag2 = false;
            }
            if (flag2) {
                @:bypassAccessor this.dir = -1;
            }
            if (this.dir == -1) {
                var map9: LevelMap;
                map9 = this.owner._level.map;
                var n19: Int;
                n19 = Std.int(this.curX / 24.0) + this.dir;
                var n20: Int;
                n20 = Std.int((this.curY - 5.0) / 24.0) + 1;
                flag2 = !(map9.hasColl(n19, n20));
            } else {
                flag2 = false;
            }
            if (flag2) {
                @:bypassAccessor this.dir = 1;
            }
            this.dx += this.dir * this.speed;
            this.curX += this.dx;
            var rpSelf = this;
            var dx2: Float = rpSelf.dx;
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
                    var enumParam: String;
                    switch (kind7) {
                        case Weapon(enumParam3564):
                            enumParam = enumParam3564;
                        case Active(enumParam3565):
                            enumParam = enumParam3565;
                        case Talisman(enumParam3566):
                            enumParam = enumParam3566;
                        case BagItem(enumParam3567):
                            enumParam = enumParam3567;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam3568):
                            enumParam = enumParam3568;
                        case PreciousLoot(enumParam3569):
                            enumParam = enumParam3569;
                        case Meta(enumParam3570):
                            enumParam = enumParam3570;
                        case Perk(enumParam3571):
                            enumParam = enumParam3571;
                        case Skin(enumParam3572):
                            enumParam = enumParam3572;
                        case Head(enumParam3573):
                            enumParam = enumParam3573;
                        case Aspect(enumParam3574):
                            enumParam = enumParam3574;
                        case BossRushStatueUnlock(enumParam3575):
                            enumParam = enumParam3575;
                    }
                    item8._itemData = dataItem6.byId.get(enumParam);
                }
                itemData6 = (cast item8._itemData);
            }
            rpSelf.dx = dx2 * cast(itemData6.props.frict, Float);
            this.area.setAbsolutePos(this.curX, this.curY - this.area.heiPx * 0.5);
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var area2: tool.Area;
            area2 = this.area;
            var flag3: Bool;
            if (e.life <= 0 || e.destroyed) {
                flag3 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area2.isCircle) {
                        var rpHit0Var17: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var17 = area2.x;
                        } else {
                            var rpHit0Relativeto2: Entity;
                            rpHit0Relativeto2 = area2.relativeTo;
                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var22: Bool;
                        if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var rpHit0Var64: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var64 = area2.x;
                            } else {
                                var rpHit0Relativeto3: Entity;
                                rpHit0Relativeto3 = area2.relativeTo;
                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var22 = false;
                        }
                        var rpHit0Var26: Bool;
                        if (rpHit0Var22) {
                            var rpHit0Var95: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var95 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto4: Entity;
                                    rpHit0Relativeto4 = area2.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto5: Entity;
                                    rpHit0Relativeto5 = area2.relativeTo;
                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            rpHit0Var26 = false;
                        }
                        if (rpHit0Var26) {
                            var rpHit0Var153: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var153 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto6: Entity;
                                    rpHit0Relativeto6 = area2.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto7: Entity;
                                    rpHit0Relativeto7 = area2.relativeTo;
                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area2.y;
                                }
                            }
                            flag3 = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        var rpHit0Var215: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var215 = area2.x;
                        } else {
                            var rpHit0Relativeto8: Entity;
                            rpHit0Relativeto8 = area2.relativeTo;
                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var266: Bool;
                        if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx * 0.5) {
                            var rpHit0Var241: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var241 = area2.x;
                            } else {
                                var rpHit0Relativeto9: Entity;
                                rpHit0Relativeto9 = area2.relativeTo;
                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx * 0.5;
                        } else {
                            rpHit0Var266 = false;
                        }
                        var rpHit0Var321: Bool;
                        if (rpHit0Var266) {
                            var rpHit0Var268: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var268 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto10: Entity;
                                    rpHit0Relativeto10 = area2.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto11: Entity;
                                    rpHit0Relativeto11 = area2.relativeTo;
                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            rpHit0Var321 = false;
                        }
                        if (rpHit0Var321) {
                            var rpHit0Var323: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var323 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto12: Entity;
                                    rpHit0Relativeto12 = area2.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto13: Entity;
                                    rpHit0Relativeto13 = area2.relativeTo;
                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area2.y;
                                }
                            }
                            flag3 = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var rpHit0Var16: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var16 = area2.x;
                        } else {
                            var rpHit0Relativeto14: Entity;
                            rpHit0Relativeto14 = area2.relativeTo;
                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var396: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var396 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var rpHit0Relativeto15: Entity;
                                rpHit0Relativeto15 = area2.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var rpHit0Relativeto16: Entity;
                                rpHit0Relativeto16 = area2.relativeTo;
                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area2.y;
                            }
                        }
                        var rpHit0Var438: Float;
                        rpHit0Var438 = (e.cx + e.xr) * 24.0;
                        var rpHit0Var448: Float;
                        rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag3 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var rpHit0Var476: Float;
                        if (area2.relativeTo == null) {
                            rpHit0Var476 = area2.x;
                        } else {
                            var rpHit0Relativeto17: Entity;
                            rpHit0Relativeto17 = area2.relativeTo;
                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var rpHit0Var534: Bool;
                        if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - area2.widPx * 0.5 - e.radius * 0.75) {
                            var rpHit0Var506: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var506 = area2.x;
                            } else {
                                var rpHit0Relativeto18: Entity;
                                rpHit0Relativeto18 = area2.relativeTo;
                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + area2.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            rpHit0Var534 = false;
                        }
                        var rpHit0Var592: Bool;
                        if (rpHit0Var534) {
                            var rpHit0Var537: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var537 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto19: Entity;
                                    rpHit0Relativeto19 = area2.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto20: Entity;
                                    rpHit0Relativeto20 = area2.relativeTo;
                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area2.y;
                                }
                            }
                            rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - area2.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            rpHit0Var592 = false;
                        }
                        if (rpHit0Var592) {
                            var rpHit0Var595: Float;
                            if (area2.relativeTo == null) {
                                rpHit0Var595 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto21: Entity;
                                    rpHit0Relativeto21 = area2.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var rpHit0Relativeto22: Entity;
                                    rpHit0Relativeto22 = area2.relativeTo;
                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area2.y;
                                }
                            }
                            flag3 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + area2.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag3 = false;
                        }
                    }
                }
            }
            if (flag3 && Std.is(e, en.bu.Shark) && (cast e : en.bu.Shark).sharknadoed == false) {
                this.sharknado = true;
                var hero: en.Hero;
                hero = (cast this.owner : en.Hero);
                var shark: en.bu.Shark;
                shark = (cast e : en.bu.Shark);
                shark.sharknadoed = true;
                var sharkW: tool.Cooldown.Weapon;
                sharkW = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var cd2 = this.cd;
                    cd2._setF(-1933574144, 0.8 * this.cd.baseFps, false);
                    var i: Int;
                    i = 0;
                    var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataTruelle = Data.truelle;
                    var get3: Dynamic;
                    get3 = dataTruelle.byId.get("SharkTornado");
                    var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                    get2 = get3;
                    var dyn: Dynamic;
                    dyn = get2.value0[0];
                    var dyn2: Int;
                    dyn2 = cast(dyn, Int);
                    while (i < dyn2) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var value7: Float = this.tickRate * this.cd.baseFps;
        var flag4: Bool;
        if (cd4.fastCheck.exists(1463812096)) {
            flag4 = true;
        } else {
            cd4._setF(1463812096, value7, false);
            flag4 = false;
        }
        if (!flag4) {
            var owner5: Entity = this.owner;
            var e1: tool.Team.TeamIterator;
            if (owner5._team == null) {
                e1 = null;
            } else {
                var team: tool.Team;
                team = owner5._team;
                e1 = team.opponentsIterator.reset(team);
            }
            while (e1.hasNext()) {
                var e3: Entity;
                e3 = e1.next();
                var flag5: Bool;
                if (e3.canBeHitBy(this.owner)) {
                    var area3: tool.Area;
                    area3 = this.area;
                    if (e3.life <= 0 || e3.destroyed) {
                        flag5 = false;
                    } else {
                        if (e3.useRectHitbox) {
                            if (area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var17 = area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (e3.cx + e3.xr) * 24.0 - e3.radius - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var64 = area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (e3.cx + e3.xr) * 24.0 + e3.radius + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var95 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 - e3.hei * 0.5 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var153 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + area3.y;
                                        }
                                    }
                                    flag5 = rpHit1Var153 < (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 + e3.hei * 0.5 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var215 = area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (e3.cx + e3.xr) * 24.0 - e3.radius - area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var241 = area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (e3.cx + e3.xr) * 24.0 + e3.radius + area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var268 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 - e3.hei * 0.5 - area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var323 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + area3.y;
                                        }
                                    }
                                    flag5 = rpHit1Var323 < (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 + e3.hei * 0.5 + area3.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                            }
                        } else {
                            if (area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var16 = area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var396 = area3.y;
                                } else {
                                    if (area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (e3.cx + e3.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5;
                                flag5 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area3.widPx / 24.0 * 24.0 * 0.5 + e3.radius) * (area3.widPx / 24.0 * 24.0 * 0.5 + e3.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (area3.relativeTo == null) {
                                    rpHit1Var476 = area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((e3.cx + e3.xr) * 24.0 >= rpHit1Var476 - area3.widPx * 0.5 - e3.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var506 = area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area3.x * area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (e3.cx + e3.xr) * 24.0 < rpHit1Var506 + area3.widPx * 0.5 + e3.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var537 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 >= rpHit1Var537 - area3.heiPx * 0.5 - e3.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (area3.relativeTo == null) {
                                        rpHit1Var595 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + area3.y;
                                        }
                                    }
                                    flag5 = (e3.cy + e3.yr) * 24.0 - e3.hei * 0.5 < rpHit1Var595 + area3.heiPx * 0.5 + e3.radius * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            }
                        }
                    }
                } else {
                    flag5 = false;
                }
                var hasColl4: Bool;
                if (flag5) {
                    var n21: Int;
                    n21 = Std.int(this.curX / 24.0);
                    hasColl4 = e3.sightCheckCase(n21, Std.int((this.curY - 5.0) / 24.0) - 2, (null:Null<Int>));
                } else {
                    hasColl4 = false;
                }
                if (hasColl4) {
                    var owner6: Entity;
                    owner6 = this.owner;
                    var item9: tool.InventItem;
                    item9 = this.item;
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
                                case Weapon(enumParam3576):
                                    enumParam = enumParam3576;
                                case Active(enumParam3577):
                                    enumParam = enumParam3577;
                                case Talisman(enumParam3578):
                                    enumParam = enumParam3578;
                                case BagItem(enumParam3579):
                                    enumParam = enumParam3579;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam3580):
                                    enumParam = enumParam3580;
                                case PreciousLoot(enumParam3581):
                                    enumParam = enumParam3581;
                                case Meta(enumParam3582):
                                    enumParam = enumParam3582;
                                case Perk(enumParam3583):
                                    enumParam = enumParam3583;
                                case Skin(enumParam3584):
                                    enumParam = enumParam3584;
                                case Head(enumParam3585):
                                    enumParam = enumParam3585;
                                case Aspect(enumParam3586):
                                    enumParam = enumParam3586;
                                case BossRushStatueUnlock(enumParam3587):
                                    enumParam = enumParam3587;
                            }
                            item10._itemData = dataItem7.byId.get(enumParam);
                        }
                        itemData7 = (cast item10._itemData);
                    }
                    var propsDps: Dynamic;
                    propsDps = itemData7.props.dps;
                    var propsDps2: Float;
                    var rand: libs.Rand = null;
                    var flag6: Bool = false;
                    if (propsDps == null) {
                        propsDps2 = 0.0;
                    } else {
                        var typeof2D: Type.ValueType = Type.typeof(propsDps);
                        switch (typeof2D) {
                            case TInt, TFloat:
                                propsDps2 = cast(propsDps, Float);
                            case TBool:
                                propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsDps3: Array<Float>;
                                propsDps3 = propsDps;
                                if (propsDps3.length == 1) {
                                    if (flag6 || Cdb.NO_RANDOM) {
                                        propsDps2 = propsDps3[0];
                                    } else {
                                        var propsDp: Float = propsDps3[0];
                                        var value8: Float;
                                        if (rand == null) {
                                            value8 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value8 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value9: Float = propsDp * value8;
                                        propsDps2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                                    }
                                } else {
                                    if (flag6) {
                                        propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var propsDp2: Float = propsDps3[0];
                                            var propsDp3: Float = propsDps3[1];
                                            propsDps2 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                        } else {
                                            var propsDp4: Float = propsDps3[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsDps2 = propsDp4 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps3[1] - propsDp4);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                            default:
                                propsDps2 = 0.0;
                        }
                    }
                    var itemData8: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData8 = null;
                    } else {
                        var item11: tool.InventItem;
                        item11 = this.item;
                        if (item11._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem8 = Data.item;
                            var kind9: tool.InventItemKind;
                            kind9 = item11.kind;
                            var enumParam: String;
                            switch (kind9) {
                                case Weapon(enumParam3588):
                                    enumParam = enumParam3588;
                                case Active(enumParam3589):
                                    enumParam = enumParam3589;
                                case Talisman(enumParam3590):
                                    enumParam = enumParam3590;
                                case BagItem(enumParam3591):
                                    enumParam = enumParam3591;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam3592):
                                    enumParam = enumParam3592;
                                case PreciousLoot(enumParam3593):
                                    enumParam = enumParam3593;
                                case Meta(enumParam3594):
                                    enumParam = enumParam3594;
                                case Perk(enumParam3595):
                                    enumParam = enumParam3595;
                                case Skin(enumParam3596):
                                    enumParam = enumParam3596;
                                case Head(enumParam3597):
                                    enumParam = enumParam3597;
                                case Aspect(enumParam3598):
                                    enumParam = enumParam3598;
                                case BossRushStatueUnlock(enumParam3599):
                                    enumParam = enumParam3599;
                            }
                            item11._itemData = dataItem8.byId.get(enumParam);
                        }
                        itemData8 = (cast item11._itemData);
                    }
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, propsDps2 * cast(itemData8.props.tick, Float));
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e3);
                    if (a.isSuccess()) {
                        this.dx *= 0.4;
                        var dir: Int;
                        dir = this.dir;
                        var itemData9: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData9 = null;
                        } else {
                            var item12: tool.InventItem;
                            item12 = this.item;
                            if (item12._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem9 = Data.item;
                                var kind10: tool.InventItemKind;
                                kind10 = item12.kind;
                                var enumParam: String;
                                switch (kind10) {
                                    case Weapon(enumParam3600):
                                        enumParam = enumParam3600;
                                    case Active(enumParam3601):
                                        enumParam = enumParam3601;
                                    case Talisman(enumParam3602):
                                        enumParam = enumParam3602;
                                    case BagItem(enumParam3603):
                                        enumParam = enumParam3603;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam3604):
                                        enumParam = enumParam3604;
                                    case PreciousLoot(enumParam3605):
                                        enumParam = enumParam3605;
                                    case Meta(enumParam3606):
                                        enumParam = enumParam3606;
                                    case Perk(enumParam3607):
                                        enumParam = enumParam3607;
                                    case Skin(enumParam3608):
                                        enumParam = enumParam3608;
                                    case Head(enumParam3609):
                                        enumParam = enumParam3609;
                                    case Aspect(enumParam3610):
                                        enumParam = enumParam3610;
                                    case BossRushStatueUnlock(enumParam3611):
                                        enumParam = enumParam3611;
                                }
                                item12._itemData = dataItem9.byId.get(enumParam);
                            }
                            itemData9 = (cast item12._itemData);
                        }
                        var dir3: Float;
                        dir3 = dir;
                        var propsBump: Float;
                        propsBump = cast(itemData9.props.bump, Float);
                        e3.bump(dir3 * propsBump * (0.75 + Math.random() * 0.25), 0.0, null);
                    }
                }
            }
        }
        var cd5: tool.Cooldown = this.cd;
        var value10: Float = this.tickRate * 2.0 * this.cd.baseFps;
        var flag7: Bool;
        if (cd5.fastCheck.exists(-1929379840)) {
            flag7 = true;
        } else {
            cd5._setF(-1929379840, value10, false);
            flag7 = false;
        }
        if (!flag7) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var area4: tool.Area;
                area4 = this.area;
                var flag8: Bool;
                if (e.life <= 0 || e.destroyed) {
                    flag8 = false;
                } else {
                    if (e.useRectHitbox) {
                        if (area4.isCircle) {
                            var rpHit2Var17: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var17 = area4.x;
                            } else {
                                var rpHit2Relativeto2: Entity;
                                rpHit2Relativeto2 = area4.relativeTo;
                                rpHit2Var17 = (rpHit2Relativeto2.cx + rpHit2Relativeto2.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var22: Bool;
                            if (rpHit2Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit2Var64: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var64 = area4.x;
                                } else {
                                    var rpHit2Relativeto3: Entity;
                                    rpHit2Relativeto3 = area4.relativeTo;
                                    rpHit2Var64 = (rpHit2Relativeto3.cx + rpHit2Relativeto3.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var22 = rpHit2Var64 < (e.cx + e.xr) * 24.0 + e.radius + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var22 = false;
                            }
                            var rpHit2Var26: Bool;
                            if (rpHit2Var22) {
                                var rpHit2Var95: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var95 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto4: Entity;
                                        rpHit2Relativeto4 = area4.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto4.cy + rpHit2Relativeto4.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto5: Entity;
                                        rpHit2Relativeto5 = area4.relativeTo;
                                        rpHit2Var95 = (rpHit2Relativeto5.cy + rpHit2Relativeto5.yr) * 24.0 - rpHit2Relativeto5.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var26 = rpHit2Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit2Var26 = false;
                            }
                            if (rpHit2Var26) {
                                var rpHit2Var153: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var153 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto6: Entity;
                                        rpHit2Relativeto6 = area4.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto6.cy + rpHit2Relativeto6.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto7: Entity;
                                        rpHit2Relativeto7 = area4.relativeTo;
                                        rpHit2Var153 = (rpHit2Relativeto7.cy + rpHit2Relativeto7.yr) * 24.0 - rpHit2Relativeto7.hei * 0.5 + area4.y;
                                    }
                                }
                                flag8 = rpHit2Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag8 = false;
                            }
                        } else {
                            var rpHit2Var215: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var215 = area4.x;
                            } else {
                                var rpHit2Relativeto8: Entity;
                                rpHit2Relativeto8 = area4.relativeTo;
                                rpHit2Var215 = (rpHit2Relativeto8.cx + rpHit2Relativeto8.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var266: Bool;
                            if (rpHit2Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area4.widPx * 0.5) {
                                var rpHit2Var241: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var241 = area4.x;
                                } else {
                                    var rpHit2Relativeto9: Entity;
                                    rpHit2Relativeto9 = area4.relativeTo;
                                    rpHit2Var241 = (rpHit2Relativeto9.cx + rpHit2Relativeto9.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var266 = rpHit2Var241 < (e.cx + e.xr) * 24.0 + e.radius + area4.widPx * 0.5;
                            } else {
                                rpHit2Var266 = false;
                            }
                            var rpHit2Var321: Bool;
                            if (rpHit2Var266) {
                                var rpHit2Var268: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var268 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto10: Entity;
                                        rpHit2Relativeto10 = area4.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto10.cy + rpHit2Relativeto10.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto11: Entity;
                                        rpHit2Relativeto11 = area4.relativeTo;
                                        rpHit2Var268 = (rpHit2Relativeto11.cy + rpHit2Relativeto11.yr) * 24.0 - rpHit2Relativeto11.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var321 = rpHit2Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area4.heiPx * 0.5;
                            } else {
                                rpHit2Var321 = false;
                            }
                            if (rpHit2Var321) {
                                var rpHit2Var323: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var323 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto12: Entity;
                                        rpHit2Relativeto12 = area4.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto12.cy + rpHit2Relativeto12.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto13: Entity;
                                        rpHit2Relativeto13 = area4.relativeTo;
                                        rpHit2Var323 = (rpHit2Relativeto13.cy + rpHit2Relativeto13.yr) * 24.0 - rpHit2Relativeto13.hei * 0.5 + area4.y;
                                    }
                                }
                                flag8 = rpHit2Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area4.heiPx * 0.5;
                            } else {
                                flag8 = false;
                            }
                        }
                    } else {
                        if (area4.isCircle) {
                            var rpHit2Var16: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var16 = area4.x;
                            } else {
                                var rpHit2Relativeto14: Entity;
                                rpHit2Relativeto14 = area4.relativeTo;
                                rpHit2Var16 = (rpHit2Relativeto14.cx + rpHit2Relativeto14.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var396: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var396 = area4.y;
                            } else {
                                if (area4.relativeTo.affects[0].length > 0) {
                                    var rpHit2Relativeto15: Entity;
                                    rpHit2Relativeto15 = area4.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto15.cy + rpHit2Relativeto15.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                } else {
                                    var rpHit2Relativeto16: Entity;
                                    rpHit2Relativeto16 = area4.relativeTo;
                                    rpHit2Var396 = (rpHit2Relativeto16.cy + rpHit2Relativeto16.yr) * 24.0 - rpHit2Relativeto16.hei * 0.5 + area4.y;
                                }
                            }
                            var rpHit2Var438: Float;
                            rpHit2Var438 = (e.cx + e.xr) * 24.0;
                            var rpHit2Var448: Float;
                            rpHit2Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            flag8 = (rpHit2Var16 - rpHit2Var438) * (rpHit2Var16 - rpHit2Var438) + (rpHit2Var396 - rpHit2Var448) * (rpHit2Var396 - rpHit2Var448) <= (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var rpHit2Var476: Float;
                            if (area4.relativeTo == null) {
                                rpHit2Var476 = area4.x;
                            } else {
                                var rpHit2Relativeto17: Entity;
                                rpHit2Relativeto17 = area4.relativeTo;
                                rpHit2Var476 = (rpHit2Relativeto17.cx + rpHit2Relativeto17.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                            }
                            var rpHit2Var534: Bool;
                            if ((e.cx + e.xr) * 24.0 >= rpHit2Var476 - area4.widPx * 0.5 - e.radius * 0.75) {
                                var rpHit2Var506: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var506 = area4.x;
                                } else {
                                    var rpHit2Relativeto18: Entity;
                                    rpHit2Relativeto18 = area4.relativeTo;
                                    rpHit2Var506 = (rpHit2Relativeto18.cx + rpHit2Relativeto18.xr) * 24.0 + area4.x * area4.relativeTo.dir;
                                }
                                rpHit2Var534 = (e.cx + e.xr) * 24.0 < rpHit2Var506 + area4.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                rpHit2Var534 = false;
                            }
                            var rpHit2Var592: Bool;
                            if (rpHit2Var534) {
                                var rpHit2Var537: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var537 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto19: Entity;
                                        rpHit2Relativeto19 = area4.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto19.cy + rpHit2Relativeto19.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto20: Entity;
                                        rpHit2Relativeto20 = area4.relativeTo;
                                        rpHit2Var537 = (rpHit2Relativeto20.cy + rpHit2Relativeto20.yr) * 24.0 - rpHit2Relativeto20.hei * 0.5 + area4.y;
                                    }
                                }
                                rpHit2Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit2Var537 - area4.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                rpHit2Var592 = false;
                            }
                            if (rpHit2Var592) {
                                var rpHit2Var595: Float;
                                if (area4.relativeTo == null) {
                                    rpHit2Var595 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var rpHit2Relativeto21: Entity;
                                        rpHit2Relativeto21 = area4.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto21.cy + rpHit2Relativeto21.yr) * 24.0 - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var rpHit2Relativeto22: Entity;
                                        rpHit2Relativeto22 = area4.relativeTo;
                                        rpHit2Var595 = (rpHit2Relativeto22.cy + rpHit2Relativeto22.yr) * 24.0 - rpHit2Relativeto22.hei * 0.5 + area4.y;
                                    }
                                }
                                flag8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit2Var595 + area4.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                        }
                    }
                }
                if (flag8 && this.owner.isOpponent(e)) {
                    e.block(true);
                }
            }
            for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
                var area5: tool.Area;
                area5 = this.area;
                var flag9: Bool;
                if (e2.life <= 0 || e2.destroyed) {
                    flag9 = false;
                } else {
                    if (e2.useRectHitbox) {
                        if (area5.isCircle) {
                            var rpHit3Var17: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var17 = area5.x;
                            } else {
                                var rpHit3Relativeto2: Entity;
                                rpHit3Relativeto2 = area5.relativeTo;
                                rpHit3Var17 = (rpHit3Relativeto2.cx + rpHit3Relativeto2.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var22: Bool;
                            if (rpHit3Var17 >= (e2.cx + e2.xr) * 24.0 - e2.radius - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit3Var64: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var64 = area5.x;
                                } else {
                                    var rpHit3Relativeto3: Entity;
                                    rpHit3Relativeto3 = area5.relativeTo;
                                    rpHit3Var64 = (rpHit3Relativeto3.cx + rpHit3Relativeto3.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var22 = rpHit3Var64 < (e2.cx + e2.xr) * 24.0 + e2.radius + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit3Var22 = false;
                            }
                            var rpHit3Var26: Bool;
                            if (rpHit3Var22) {
                                var rpHit3Var95: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var95 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto4: Entity;
                                        rpHit3Relativeto4 = area5.relativeTo;
                                        rpHit3Var95 = (rpHit3Relativeto4.cy + rpHit3Relativeto4.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto5: Entity;
                                        rpHit3Relativeto5 = area5.relativeTo;
                                        rpHit3Var95 = (rpHit3Relativeto5.cy + rpHit3Relativeto5.yr) * 24.0 - rpHit3Relativeto5.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var26 = rpHit3Var95 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit3Var26 = false;
                            }
                            if (rpHit3Var26) {
                                var rpHit3Var153: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var153 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto6: Entity;
                                        rpHit3Relativeto6 = area5.relativeTo;
                                        rpHit3Var153 = (rpHit3Relativeto6.cy + rpHit3Relativeto6.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto7: Entity;
                                        rpHit3Relativeto7 = area5.relativeTo;
                                        rpHit3Var153 = (rpHit3Relativeto7.cy + rpHit3Relativeto7.yr) * 24.0 - rpHit3Relativeto7.hei * 0.5 + area5.y;
                                    }
                                }
                                flag9 = rpHit3Var153 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var rpHit3Var215: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var215 = area5.x;
                            } else {
                                var rpHit3Relativeto8: Entity;
                                rpHit3Relativeto8 = area5.relativeTo;
                                rpHit3Var215 = (rpHit3Relativeto8.cx + rpHit3Relativeto8.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var266: Bool;
                            if (rpHit3Var215 >= (e2.cx + e2.xr) * 24.0 - e2.radius - area5.widPx * 0.5) {
                                var rpHit3Var241: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var241 = area5.x;
                                } else {
                                    var rpHit3Relativeto9: Entity;
                                    rpHit3Relativeto9 = area5.relativeTo;
                                    rpHit3Var241 = (rpHit3Relativeto9.cx + rpHit3Relativeto9.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var266 = rpHit3Var241 < (e2.cx + e2.xr) * 24.0 + e2.radius + area5.widPx * 0.5;
                            } else {
                                rpHit3Var266 = false;
                            }
                            var rpHit3Var321: Bool;
                            if (rpHit3Var266) {
                                var rpHit3Var268: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var268 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto10: Entity;
                                        rpHit3Relativeto10 = area5.relativeTo;
                                        rpHit3Var268 = (rpHit3Relativeto10.cy + rpHit3Relativeto10.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto11: Entity;
                                        rpHit3Relativeto11 = area5.relativeTo;
                                        rpHit3Var268 = (rpHit3Relativeto11.cy + rpHit3Relativeto11.yr) * 24.0 - rpHit3Relativeto11.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var321 = rpHit3Var268 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area5.heiPx * 0.5;
                            } else {
                                rpHit3Var321 = false;
                            }
                            if (rpHit3Var321) {
                                var rpHit3Var323: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var323 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto12: Entity;
                                        rpHit3Relativeto12 = area5.relativeTo;
                                        rpHit3Var323 = (rpHit3Relativeto12.cy + rpHit3Relativeto12.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto13: Entity;
                                        rpHit3Relativeto13 = area5.relativeTo;
                                        rpHit3Var323 = (rpHit3Relativeto13.cy + rpHit3Relativeto13.yr) * 24.0 - rpHit3Relativeto13.hei * 0.5 + area5.y;
                                    }
                                }
                                flag9 = rpHit3Var323 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area5.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                        }
                    } else {
                        if (area5.isCircle) {
                            var rpHit3Var16: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var16 = area5.x;
                            } else {
                                var rpHit3Relativeto14: Entity;
                                rpHit3Relativeto14 = area5.relativeTo;
                                rpHit3Var16 = (rpHit3Relativeto14.cx + rpHit3Relativeto14.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var396: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var396 = area5.y;
                            } else {
                                if (area5.relativeTo.affects[0].length > 0) {
                                    var rpHit3Relativeto15: Entity;
                                    rpHit3Relativeto15 = area5.relativeTo;
                                    rpHit3Var396 = (rpHit3Relativeto15.cy + rpHit3Relativeto15.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                } else {
                                    var rpHit3Relativeto16: Entity;
                                    rpHit3Relativeto16 = area5.relativeTo;
                                    rpHit3Var396 = (rpHit3Relativeto16.cy + rpHit3Relativeto16.yr) * 24.0 - rpHit3Relativeto16.hei * 0.5 + area5.y;
                                }
                            }
                            var rpHit3Var438: Float;
                            rpHit3Var438 = (e2.cx + e2.xr) * 24.0;
                            var rpHit3Var448: Float;
                            rpHit3Var448 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                            flag9 = (rpHit3Var16 - rpHit3Var438) * (rpHit3Var16 - rpHit3Var438) + (rpHit3Var396 - rpHit3Var448) * (rpHit3Var396 - rpHit3Var448) <= (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var rpHit3Var476: Float;
                            if (area5.relativeTo == null) {
                                rpHit3Var476 = area5.x;
                            } else {
                                var rpHit3Relativeto17: Entity;
                                rpHit3Relativeto17 = area5.relativeTo;
                                rpHit3Var476 = (rpHit3Relativeto17.cx + rpHit3Relativeto17.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                            }
                            var rpHit3Var534: Bool;
                            if ((e2.cx + e2.xr) * 24.0 >= rpHit3Var476 - area5.widPx * 0.5 - e2.radius * 0.75) {
                                var rpHit3Var506: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var506 = area5.x;
                                } else {
                                    var rpHit3Relativeto18: Entity;
                                    rpHit3Relativeto18 = area5.relativeTo;
                                    rpHit3Var506 = (rpHit3Relativeto18.cx + rpHit3Relativeto18.xr) * 24.0 + area5.x * area5.relativeTo.dir;
                                }
                                rpHit3Var534 = (e2.cx + e2.xr) * 24.0 < rpHit3Var506 + area5.widPx * 0.5 + e2.radius * 0.75;
                            } else {
                                rpHit3Var534 = false;
                            }
                            var rpHit3Var592: Bool;
                            if (rpHit3Var534) {
                                var rpHit3Var537: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var537 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto19: Entity;
                                        rpHit3Relativeto19 = area5.relativeTo;
                                        rpHit3Var537 = (rpHit3Relativeto19.cy + rpHit3Relativeto19.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto20: Entity;
                                        rpHit3Relativeto20 = area5.relativeTo;
                                        rpHit3Var537 = (rpHit3Relativeto20.cy + rpHit3Relativeto20.yr) * 24.0 - rpHit3Relativeto20.hei * 0.5 + area5.y;
                                    }
                                }
                                rpHit3Var592 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= rpHit3Var537 - area5.heiPx * 0.5 - e2.radius * 0.75;
                            } else {
                                rpHit3Var592 = false;
                            }
                            if (rpHit3Var592) {
                                var rpHit3Var595: Float;
                                if (area5.relativeTo == null) {
                                    rpHit3Var595 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var rpHit3Relativeto21: Entity;
                                        rpHit3Relativeto21 = area5.relativeTo;
                                        rpHit3Var595 = (rpHit3Relativeto21.cy + rpHit3Relativeto21.yr) * 24.0 - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var rpHit3Relativeto22: Entity;
                                        rpHit3Relativeto22 = area5.relativeTo;
                                        rpHit3Var595 = (rpHit3Relativeto22.cy + rpHit3Relativeto22.yr) * 24.0 - rpHit3Relativeto22.hei * 0.5 + area5.y;
                                    }
                                }
                                flag9 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < rpHit3Var595 + area5.heiPx * 0.5 + e2.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                        }
                    }
                }
                if (flag9 && this.owner.isOpponent(e2)) {
                    e2.counter(this.item, this.tier, false);
                }
            }
        }
    }

    public function spawnShark(sharkW: tool.Cooldown.Weapon): en.bu.Shark {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(sharkW, null);
        var enumParam: String;
        var sharkWItem: tool.InventItem = sharkW.item;
        if (sharkWItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = sharkWItem.kind;
            switch (kind) {
                case Weapon(enumParam84):
                    enumParam = enumParam84;
                case Active(enumParam85):
                    enumParam = enumParam85;
                case Talisman(enumParam86):
                    enumParam = enumParam86;
                case BagItem(enumParam87):
                    enumParam = enumParam87;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam88):
                    enumParam = enumParam88;
                case PreciousLoot(enumParam89):
                    enumParam = enumParam89;
                case Meta(enumParam90):
                    enumParam = enumParam90;
                case Perk(enumParam91):
                    enumParam = enumParam91;
                case Skin(enumParam92):
                    enumParam = enumParam92;
                case Head(enumParam93):
                    enumParam = enumParam93;
                case Aspect(enumParam94):
                    enumParam = enumParam94;
                case BossRushStatueUnlock(enumParam95):
                    enumParam = enumParam95;
            }
            sharkWItem._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = (cast sharkWItem._itemData);
        var sharknadoInf: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("SharkTornado");
        var owner: Entity = this.owner;
        var value: Float = -Math.PI / 3.0;
        var value2: Float = -Math.PI + Math.PI / 3.0;
        var value3: Float = value + Math.random() * (value2 - value);
        var dyn: Float = cast(sharknadoInf.value1[0], Float);
        var dyn2: Float = cast(sharknadoInf.value1[1], Float);
        var b: en.bu.Shark = new en.bu.Shark(owner, atk, value3, dyn + Math.random() * (dyn2 - dyn));
        b.init();
        b.sharknadoed = true;
        b.setPosPixel(this.curX + (-48.0 + Math.random() * 96.0), this.curY - (50.0 + Math.random() * 100.0));
        return b;
    }
}
