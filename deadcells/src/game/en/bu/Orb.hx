// This file has been completely decompiled.
package en.bu;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Orb extends en.Bullet {
    public static var __eclids: Array<Int> = [37167, 1428, 38538];

    @:s public var item: tool.InventItem;
    public var startColor: Int;
    public var endColor: Int;
    @:s public var curDmg: Float;
    @:s public var speed: Float;
    @:s public var tickrate: Float;

    public function new(from: Entity, item: tool.InventItem) {
        var enumParam: String;
        this.item = item;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam182):
                    enumParam = enumParam182;
                case Active(enumParam183):
                    enumParam = enumParam183;
                case Talisman(enumParam184):
                    enumParam = enumParam184;
                case BagItem(enumParam185):
                    enumParam = enumParam185;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam186):
                    enumParam = enumParam186;
                case PreciousLoot(enumParam187):
                    enumParam = enumParam187;
                case Meta(enumParam188):
                    enumParam = enumParam188;
                case Perk(enumParam189):
                    enumParam = enumParam189;
                case Skin(enumParam190):
                    enumParam = enumParam190;
                case Head(enumParam191):
                    enumParam = enumParam191;
                case Aspect(enumParam192):
                    enumParam = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    enumParam = enumParam193;
            }
            item2._itemData = dataItem.byId.get(enumParam);
        }
        this.speed = cast(item2._itemData.props.speed, Float);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam194):
                    enumParam = enumParam194;
                case Active(enumParam195):
                    enumParam = enumParam195;
                case Talisman(enumParam196):
                    enumParam = enumParam196;
                case BagItem(enumParam197):
                    enumParam = enumParam197;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam198):
                    enumParam = enumParam198;
                case PreciousLoot(enumParam199):
                    enumParam = enumParam199;
                case Meta(enumParam200):
                    enumParam = enumParam200;
                case Perk(enumParam201):
                    enumParam = enumParam201;
                case Skin(enumParam202):
                    enumParam = enumParam202;
                case Head(enumParam203):
                    enumParam = enumParam203;
                case Aspect(enumParam204):
                    enumParam = enumParam204;
                case BossRushStatueUnlock(enumParam205):
                    enumParam = enumParam205;
            }
            item3._itemData = dataItem2.byId.get(enumParam);
        }
        this.tickrate = cast(item3._itemData.props.tick, Float);
        if (item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickrate *= 0.5;
        }
        super(from, tool.atk.AttackUtils.createFromHero(null, 0, null), (from.dir == 1 ? 0.0 : 3.14), this.speed, null);
        var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.maxDist = 2399976.0;
        this.pierceCount += 99999;
        this.switchToMagicOnPierce = false;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item4.kind;
            switch (kind4) {
                case Weapon(enumParam206):
                    enumParam = enumParam206;
                case Active(enumParam207):
                    enumParam = enumParam207;
                case Talisman(enumParam208):
                    enumParam = enumParam208;
                case BagItem(enumParam209):
                    enumParam = enumParam209;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam210):
                    enumParam = enumParam210;
                case PreciousLoot(enumParam211):
                    enumParam = enumParam211;
                case Meta(enumParam212):
                    enumParam = enumParam212;
                case Perk(enumParam213):
                    enumParam = enumParam213;
                case Skin(enumParam214):
                    enumParam = enumParam214;
                case Head(enumParam215):
                    enumParam = enumParam215;
                case Aspect(enumParam216):
                    enumParam = enumParam216;
                case BossRushStatueUnlock(enumParam217):
                    enumParam = enumParam217;
            }
            item4._itemData = dataItem3.byId.get(enumParam);
        }
        this.radius = cast(item4._itemData.props.size, Float) * 24.0;
        this.curDmg = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item5.kind;
            switch (kind5) {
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
            item5._itemData = dataItem4.byId.get(enumParam);
        }
        cd2._setF(-1979711488, cast(item5._itemData.props.duration, Float) * cd3.baseFps, false);
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEvent((cast loader1.loadCache("sfx/active/active_orb.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventOn((cast loader.loadCache("sfx/active/spell_thunder.wav", hxd.res.Sound) : hxd.res.Sound), this, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "empty");
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(10207982, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.startColor = 7819992;
        this.endColor = 12455956;
    }

    public override function block(byEnt: Bool): Void {
    }

    public override function onTouchValidTarget(e: Entity): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            var startColor: Int = (this.cd.fastCheck.exists(-1927282688) ? 16745984 : this.startColor);
            var endColor: Int = this.endColor;
            var value: Float = 1.0 - this.cd._getRatio(-1979711488);
            var value2: Float = ((startColor >>> 16 : UInt));
            var value3: Float = value2 + ((((endColor >>> 16 : UInt))) - value2) * value;
            var value4: Float = ((startColor >>> 8 & 255 : UInt));
            var value5: Float = value4 + ((((endColor >>> 8 & 255 : UInt))) - value4) * value;
            var value6: Float = (startColor & 255 : UInt);
            var value7: Float = value6 + (((endColor & 255 : UInt)) - value6) * value;
            var color: Int = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
            this._level.fx.orb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx * 24.0, this.radius, color);
        }
    }

    public function explode(): Void {
        var enumParam: String;
        var r: Int = 3;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24 * r, this.startColor, this.startColor);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.startColor, 24 * r * 2, cast 2, null, null);
        var value: Null<Float> = 0.1;
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(this.startColor, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
        super.destroy();
        var parent: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent._team == null) {
            e = null;
        } else {
            var team: tool.Team = parent._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var value2: Float;
            if (e1 == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                if (e1 == null) {
                    value3 = 99999.0;
                } else {
                    var value4: Float;
                    value4 = this.cx + this.xr - (e1.cx + e1.xr);
                    var value5: Float;
                    value5 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    value3 = value4 * value4 + value5 * value5;
                }
                value2 = Math.sqrt(value3);
            }
            if (r >= value2) {
                var item: tool.InventItem = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam175):
                            enumParam = enumParam175;
                        case Active(enumParam176):
                            enumParam = enumParam176;
                        case Talisman(enumParam177):
                            enumParam = enumParam177;
                        case BagItem(enumParam178):
                            enumParam = enumParam178;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam179):
                            enumParam = enumParam179;
                        case PreciousLoot(enumParam180):
                            enumParam = enumParam180;
                        case Meta(enumParam181):
                            enumParam = enumParam181;
                        case Perk(enumParam182):
                            enumParam = enumParam182;
                        case Skin(enumParam183):
                            enumParam = enumParam183;
                        case Head(enumParam184):
                            enumParam = enumParam184;
                        case Aspect(enumParam185):
                            enumParam = enumParam185;
                        case BossRushStatueUnlock(enumParam186):
                            enumParam = enumParam186;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, item._itemData.props.power, null, e1);
                e1.bump(this.dir * (a.isSuccess() ? 0.3 : 0.1), 0.0, null);
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
}

    public override function fixedUpdate(): Void {
        var enumParam: String;
        var propsDps: Dynamic;
        var rand: libs.Rand;
        rand = null;
        var flag: Bool;
        flag = false;
        var propsDps2: Float;
        var typeof: Type.ValueType;
        var propsDps3: String;
        var propsDps4: Array<Float>;
        var propsDp: Float;
        var value: Float;
        var seed: Float;
        var value2: Float;
        var value3: Float;
        var propsDp2: Float;
        var propsDp3: Float;
        var seed2: Float;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var a: tool.atk.AttackData;
        var cd3: tool.Cooldown;
        var flag3: Bool;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var value7: Float;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var flag4: Bool;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var cy3: Int;
        var hasColl: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1927282688)) {
            this.dx = this.dir * this.speed * 0.02;
        } else {
            this.dx = this.dir * this.speed;
        }
        if (!this.cd._hasSetF(1463812096, this.tickrate * this.cd.baseFps, false)) {
            var parent2: Entity = this.parent;
            var e: tool.Team.TeamIterator;
            if (parent2._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = parent2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag2: Bool;
                if (e1 == null) {
                    flag2 = false;
                } else {
                    var value8: Float;
                    if (e1 == null) {
                        value8 = 99999.0;
                    } else {
                        var value9: Float;
                        value9 = (this.cx + this.xr) * 24.0;
                        var value10: Float;
                        value10 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var value11: Float;
                        value11 = (e1.cx + e1.xr) * 24.0;
                        var value12: Float;
                        value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        value8 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12);
                    }
                    flag2 = value8 <= (this.radius + e1.radius) * (this.radius + e1.radius);
                }
                if (flag2) {
                    var parent3: Entity;
                    parent3 = this.parent;
                    var item2: tool.InventItem;
                    item2 = this.item;
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam498):
                                enumParam = enumParam498;
                            case Active(enumParam499):
                                enumParam = enumParam499;
                            case Talisman(enumParam500):
                                enumParam = enumParam500;
                            case BagItem(enumParam501):
                                enumParam = enumParam501;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam502):
                                enumParam = enumParam502;
                            case PreciousLoot(enumParam503):
                                enumParam = enumParam503;
                            case Meta(enumParam504):
                                enumParam = enumParam504;
                            case Perk(enumParam505):
                                enumParam = enumParam505;
                            case Skin(enumParam506):
                                enumParam = enumParam506;
                            case Head(enumParam507):
                                enumParam = enumParam507;
                            case Aspect(enumParam508):
                                enumParam = enumParam508;
                            case BossRushStatueUnlock(enumParam509):
                                enumParam = enumParam509;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    propsDps = item3._itemData.props.dps;
                    if (propsDps == null) {
                        propsDps2 = 0.0;
                    } else {
                        typeof = Type.typeof(propsDps);
                        switch (typeof) {
                            case TInt, TFloat:
                                propsDps2 = cast(propsDps, Float);
                            case TBool:
                                propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var45):
                                if (var45 != hl.types.ArrayBase) {
                                    if (var45 != String) {
                                        propsDps2 = 0.0;
                                    } else {
                                        if (propsDps == null) {
                                            propsDps3 = null;
                                        } else {
                                            propsDps3 = Std.string(propsDps);
                                        }
                                        enumParam = propsDps3.substr(1, 999);
                                        propsDps2 = cast(Std.parseInt("0x" + enumParam), Int);
                                    }
                                } else {
                                    propsDps4 = propsDps;
                                    if (propsDps4.length == 1) {
                                        if (flag || Cdb.NO_RANDOM) {
                                            propsDps2 = propsDps4[0];
                                        } else {
                                            propsDp = propsDps4[0];
                                            if (rand == null) {
                                                value = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed = (rand.seed * 16807.0) % 2147483647.0;
                                                rand.seed = seed;
                                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            value2 = propsDp * value;
                                            if (Type.typeof(propsDps4[0]) == Type.ValueType.TInt) {
                                                value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                            } else {
                                                value3 = value2;
                                            }
                                            propsDps2 = value3;
                                        }
                                    } else {
                                        if (flag) {
                                            propsDps2 = (propsDps4[0] + propsDps4[1]) * 0.5;
                                        } else {
                                            if (rand == null) {
                                                propsDp2 = propsDps4[0];
                                                var propsDp4: Float;
                                                propsDp4 = propsDps4[1];
                                                propsDps2 = propsDp2 + Math.random() * (propsDp4 - propsDp2);
                                            } else {
                                                propsDp3 = propsDps4[0];
                                                seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                                rand.seed = seed2;
                                                propsDps2 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps4[1] - propsDp3);
                                            }
                                        }
                                    }
                                }
                            default:
                                propsDps2 = 0.0;
                        }
                    }
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam510):
                                enumParam = enumParam510;
                            case Active(enumParam511):
                                enumParam = enumParam511;
                            case Talisman(enumParam512):
                                enumParam = enumParam512;
                            case BagItem(enumParam513):
                                enumParam = enumParam513;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam514):
                                enumParam = enumParam514;
                            case PreciousLoot(enumParam515):
                                enumParam = enumParam515;
                            case Meta(enumParam516):
                                enumParam = enumParam516;
                            case Perk(enumParam517):
                                enumParam = enumParam517;
                            case Skin(enumParam518):
                                enumParam = enumParam518;
                            case Head(enumParam519):
                                enumParam = enumParam519;
                            case Aspect(enumParam520):
                                enumParam = enumParam520;
                            case BossRushStatueUnlock(enumParam521):
                                enumParam = enumParam521;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    a = tool.atk.AttackUtils.createFromHeroItem(parent3, item2, propsDps2 * cast(item4._itemData.props.tick, Float));
                    a.carrier = this;
                    a.removeTag(1);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        this.curDmg += a.finalDmg;
                        cd3 = this.cd;
                        cd3._setF(-1927282688, this.tickrate * 0.75 * this.cd.baseFps, false);
                        if (!e1.cd._hasSetF(-1925185536, 15.0 * e1.cd.baseFps, false)) {
                            e1.setAffectS(8, 0.5);
                        }
                    }
                }
            }
        }
        if (this.parent != null) {
            var parent4: Entity = this.parent;
            flag3 = !(parent4.life > 0 && !parent4.destroyed);
        } else {
            flag3 = true;
        }
        if (!flag3) {
            var parent5: Entity = this.parent;
            if (parent5 == null) {
                value4 = 99999.0;
            } else {
                if (parent5 == null) {
                    value5 = 99999.0;
                } else {
                    value6 = this.cx + this.xr - (parent5.cx + parent5.xr);
                    value7 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    value5 = value6 * value6 + value7 * value7;
                }
                value4 = Math.sqrt(value5);
            }
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam522):
                        enumParam = enumParam522;
                    case Active(enumParam523):
                        enumParam = enumParam523;
                    case Talisman(enumParam524):
                        enumParam = enumParam524;
                    case BagItem(enumParam525):
                        enumParam = enumParam525;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam526):
                        enumParam = enumParam526;
                    case PreciousLoot(enumParam527):
                        enumParam = enumParam527;
                    case Meta(enumParam528):
                        enumParam = enumParam528;
                    case Perk(enumParam529):
                        enumParam = enumParam529;
                    case Skin(enumParam530):
                        enumParam = enumParam530;
                    case Head(enumParam531):
                        enumParam = enumParam531;
                    case Aspect(enumParam532):
                        enumParam = enumParam532;
                    case BossRushStatueUnlock(enumParam533):
                        enumParam = enumParam533;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            flag4 = value4 >= cast(item5._itemData.props.distance, Float);
        } else {
            flag4 = true;
        }
        if (flag4) {
            this.explode();
        }
        if (!this.ignoreWalls) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var n: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(n, cy2))) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                cx2 = this.cx;
                cy3 = this.cy;
                hasColl = levelMap2.hasColl(cx2, cy3);
            } else {
                hasColl = true;
            }
        } else {
            hasColl = false;
        }
        if (hasColl) {
            this.explode();
        }
        if (!this.cd.fastCheck.exists(-1979711488)) {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Orb.__eclids;
    }
}
