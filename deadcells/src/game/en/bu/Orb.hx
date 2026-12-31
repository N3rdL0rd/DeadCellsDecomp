// This file has been completely decompiled.
package en.bu;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.SpriteLib;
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
        this.item = item;
        var item2: tool.InventItem = this.item;
        this.speed = cast(item2.getItemData().props.speed, Float);
        var item3: tool.InventItem = this.item;
        this.tickrate = cast(item3.getItemData().props.tick, Float);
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
        this.radius = cast(item4.getItemData().props.size, Float) * 24.0;
        this.curDmg = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var item5: tool.InventItem = this.item;
        cd2.setF("orbAlive", cast(item5.getItemData().props.duration, Float) * cd3.baseFps, false);
        this._level.lAudio.playEvent(hxd.Res.sfx.active.active_orb, null, null, null);
        var e: Event = this._level.lAudio.playEventOn(hxd.Res.sfx.active.spell_thunder, this, 0.5, null, null);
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
        if (!this.cd.hasSetF("fx", 0.06 * this.cd.baseFps, false)) {
            var startColor: Int = (this.cd.has("pause") ? 16745984 : this.startColor);
            var endColor: Int = this.endColor;
            var value: Float = 1.0 - this.cd._getRatio(this.cd.key("orbAlive"));
            var red: Float = ((startColor >>> 16 : UInt));
            var mixedRed: Float = red + ((((endColor >>> 16 : UInt))) - red) * value;
            var green: Float = ((startColor >>> 8 & 255 : UInt));
            var mixedGreen: Float = green + ((((endColor >>> 8 & 255 : UInt))) - green) * value;
            var blue: Float = (startColor & 255 : UInt);
            var mixedBlue: Float = blue + (((endColor & 255 : UInt)) - blue) * value;
            var color: Int = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0)));
            this._level.fx.orb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx * 24.0, this.radius, color);
        }
    }

    public function explode(): Void {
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
            var e2: Entity;
            e2 = e.next();
            var dist: Float;
            if (e2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (e2.cx + e2.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e2.cy + e2.yr - 0.020833333333333332 * e2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (r >= dist) {
                var item: tool.InventItem = this.item;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, item.getItemData().props.power, null, e2);
                e2.bump(this.dir * (a.isSuccess() ? 0.3 : 0.1), 0.0, null);
            }
        }
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_grenade_flash, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var flag4: Bool;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var cy3: Int;
        var hasColl: Bool;
        super.fixedUpdate();
        if (this.cd.has("pause")) {
            this.dx = this.dir * this.speed * 0.02;
        } else {
            this.dx = this.dir * this.speed;
        }
        if (!this.cd.hasSetS("tick", this.tickrate, false)) {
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
                var e2: Entity;
                e2 = e.next();
                var flag2: Bool;
                if (e2 == null) {
                    flag2 = false;
                } else {
                    var distSq: Float;
                    if (e2 == null) {
                        distSq = 99999.0;
                    } else {
                        var xPx: Float;
                        xPx = (this.cx + this.xr) * 24.0;
                        var centerY: Float;
                        centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var eX: Float;
                        eX = (e2.cx + e2.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                        distSq = (xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY);
                    }
                    flag2 = distSq <= (this.radius + e2.radius) * (this.radius + e2.radius);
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
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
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
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    a = tool.atk.AttackUtils.createFromHeroItem(parent3, item2, propsDps2 * cast(item4._itemData.props.tick, Float));
                    a.carrier = this;
                    a.removeTag(1);
                    tool.atk.AttackUtils.hit(a, e2);
                    if (a.isSuccess()) {
                        this.curDmg += a.finalDmg;
                        cd3 = this.cd;
                        cd3.setF("pause", this.tickrate * 0.75 * this.cd.baseFps, false);
                        if (!e2.cd.hasSetS("orbStun", 15.0, false)) {
                            e2.setAffectS(8, 0.5);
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
                dist = 99999.0;
            } else {
                if (parent5 == null) {
                    distSq = 99999.0;
                } else {
                    dx = this.cx + this.xr - (parent5.cx + parent5.xr);
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            flag4 = dist >= cast(item5._itemData.props.distance, Float);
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
            var cx: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(cx, cy2))) {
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
        if (!this.cd.has("orbAlive")) {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Orb.__eclids;
    }
}
