// This file has been completely decompiled.
package pow;

import libs.MLib;
import libs.data.GetText;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
import Power;
import tool.Weapon;
import en.Active;

@:build(injector.Fx.build())
class BubbleShieldPower extends Power {
    public static function createCounterBullet(owner: en.Hero, item: tool.InventItem, sourceAtk: tool.atk.AttackData, cBullet: en.Bullet): en.Bullet {
        var values: Array<Float> = [80.0];
        var rand:libs.Rand = null;
        var value: Float = Const.rollRange(values);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item, value);
        var source: Entity = sourceAtk.source;
        var ang: Float;
        if (source != null) {
            ang = Math.atan2(source.getCenterY() - cBullet.getCenterY(), source.getFootX() - cBullet.getFootX());
        } else {
            ang = Math.atan2(cBullet.dy + cBullet.bdy, cBullet.dx + cBullet.bdx) + 3.14;
        }
        if (cBullet.isHeavy) {
            var dir: Int;
            if (source != null) {
                dir = (cBullet.getFootX() > source.getFootX() ? 1 : -1);
            } else {
                dir = (cBullet.dx > 0.0 ? 1 : -1);
            }
            ang += Const.value0("CounteredRock") * dir;
        }
        ang += Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var speed: Float = (cBullet.isHeavy ? Const.value1("CounteredRock") : 1.0);
        var color: Int = (cBullet.isHeavy ? 16754944 : (cBullet.ignoreWalls ? 685301 : 2219619));
        var b: en.bu.CounteredBullet = new en.bu.CounteredBullet(owner, cBullet, atk, ang, speed, color);
        b.init();
        b.ignoreWalls = cBullet.ignoreWalls;
        b.ignoreOneWays = cBullet.ignoreOneWays;
        b.ignoreGround = cBullet.ignoreGround;
        if (cBullet.isHeavy) {
            b.isHeavy = true;
            b.enableDefaultGravity(null);
        }
        b.pierceCount += 1;
        return b;
    }

    public var repelGrenadeArea: tool.Area;
    public var parriedSomething: Bool;

    @:inject
    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            itemData = (this.item.getItemData());
        }
        var duration: Null<Float> = itemData.props.duration;
        (cast this.owner : en.Hero).cancelMainSkills(null);
        (cast this.owner : en.Hero).cancelVelocities();
        (cast this.owner : en.Hero).lockControlsS(cast(duration, Float));
        this.setDurationS(cast(duration, Float));
        var fx2: Fx = this.owner._level.fx;
        var ownerX: Float = this.owner.getFootX();
        var ownerCenterY: Float = this.owner.getCenterY();
        var rx: Float = this.owner.radius;
        var ry: Float = this.owner.hei;
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData2 = null;
        } else {
            itemData2 = (this.item.getItemData());
        }
        var color: Null<Int> = itemData2.props.color;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var _updateSrc: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
        var fx: Fx = fx2;
        var x: Float = ownerX;
        var y: Float = ownerCenterY;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var _update: ((HParticle) -> Void) = _updateSrc;
        rx *= 6.1;
        ry *= 2.0;
        var n: Int = 130;
        var c: Int = 54783;
        for (i in 0...n) {
            var a: Float = 6.28 * i / n + rnd(0.0, 0.2, true);
            var t: tool.FxTileCache.FxTile = (irnd(0, 4) == 0 ? _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)] : _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)]);
            var p: HParticle = fx.allocTop(t, x + cos(a) * rx, y + sin(a) * ry, (null : AllocPos));
            p.colorize(c);
            p.setFadeS(rnd(0.2, 0.4), 0.0, rnd(0.1, 0.15));
            p.scaleX = p.scaleY = rnd(0.7, 1.2);
            p.scaleMul = rnd(0.96, 0.97);
            var rnd2: Float = rnd(23.0, 26.0);
            var pY: Float = p.y;
            var dy: Float = y - p.y;
            var pX: Float = p.x;
            var ang: Float = Math.atan2(dy, x - p.x);
            p.moveAng(ang, rnd2);
            p.frictX = p.frictY = rnd(0.62, 0.78);
            p.rotation = a - 1.57;
            p.onUpdate = _update;
        }
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            itemData3 = (this.item.getItemData());
        }
        this.repelGrenadeArea = new tool.Area(cast(itemData3.props.width, Float) * 24.0, null);
        this.repelGrenadeArea.setRelativePos(this.owner, 0.0, 0.0);
        this.owner._level.lAudio.playEvent(hxd.Res.sfx.active.active_cocoon_use, null, null, null);
        this.parriedSomething = false;
    }

    public override function setDurationS(duration: Float): Void {
        var itemData;
        super.setDurationS(duration);
        (cast this.owner : en.Hero).setAffectS(13, duration);
        (cast this.owner : en.Hero).setAffectS(80, duration);
        (cast this.owner : en.Hero).setAffectS(4, duration);
        var owner: en.Hero = (cast this.owner : en.Hero);
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = item.getItemData();
        }
        owner.setAffectS(29, duration + cast(itemData.commonProps.deployTimer, Float));
    }

    @:inject
    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(13);
        (cast this.owner : en.Hero).removeAllAffects(80);
        (cast this.owner : en.Hero).removeAllAffects(4);
        (cast this.owner : en.Hero).removeAllAffects(29);
        var owner4: en.Hero = (cast this.owner : en.Hero);
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        owner4.setAffectS(28, cast(itemData.commonProps.deployTimer, Float));
        var fx2: Fx = this.owner._level.fx;
        var ownerX: Float = this.owner.getFootX();
        var ownerCenterY: Float = this.owner.getCenterY();
        var itemData2: Data.Item;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (item4.getItemData());
        }
        var rx: Float = cast(itemData2.props.range, Float) * 24.0;
        var ry: Float = this.owner.hei;
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            itemData3 = (item5.getItemData());
        }
        var color: Null<Int> = itemData3.props.color;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fx: Fx = fx2;
        var x: Float = ownerX;
        var y: Float = ownerCenterY;
        var _assetsTiles: tool.FxTileCache = assetsFxTile;
        var grid = 24;
        var r: Float = rx * 0.75;
        var p: HParticle = fx2.allocDisk(ownerX, ownerCenterY, r, 16539907, null);
        p.a = 0.5;
        p.lifeS = 0.15;
        p = fx2.allocRadius(ownerX, ownerCenterY, r * 0.5, 16452356, null);
        p.a = 0.5;
        p.ds = 0.7;
        p.dsFrict = 0.4;
        p.lifeS = 0.1;
        var n: Int = 50;
        var c0: Int = 16641137;
        var c1: Int = 16593922;
        for (i in 0...n) {
            var a = 6.28 * i / n + rnd(0.0, 0.3, true);
            var r = r + rnd(0.0, 5.0, true);
            p = fx.allocTop(_assetsTiles._fxDotWhite[Std.random(_assetsTiles._fxDotWhite.length)], x + cos(a) * r, y + sin(a) * r, (null : AllocPos));
            var irnd2: Int = irnd(0, 2);
            var c0_2: Int = (irnd2 == 0 ? c0 : c1);
            p.colorize(c0_2);
            p.alphaFlicker = 0.5;
            p.lifeS = rnd(1.5, 3.0);
        }
        var n2: Int = 10;
        var nr: Int = 8;
        var c02: Int = 14334064;
        var c12 = 16642988;
        for (rIdx in 0...nr) {
            var base: Float = rnd(0.0, 6.28);
            var rFactor: Float = sin(1.57 * rIdx / (nr - 1));
            for (i in 0...n2) {
                var a = base + 6.28 * i / n2 + rnd(0.0, 0.1, true);
                var r = r - 45.0 + rFactor * 45.0 + rnd(0.0, 5.0, true);
                p = fx.allocTop(irnd(0, 4) == 0 ? _assetsTiles._fxHollowFace[Std.random(_assetsTiles._fxHollowFace.length)] : _assetsTiles._fxFace[Std.random(_assetsTiles._fxFace.length)], x + cos(a) * r, y + sin(a) * r, (null : AllocPos));
                var irnd3: Int = irnd(0, 2);
                var c01_2: Int = (irnd3 == 0 ? c02 : c12);
                p.colorize(c01_2);
                p.setFadeS(rnd(0.4, 1.0) * (0.8 - 0.6 * rFactor), rnd(0.0, 0.3), rnd(0.25, 0.5));
                var rnd2: Float = rnd(0.25, 0.7, true);
                p.scaleX = rnd2;
                var rnd3: Float = rnd(0.25, 0.7, true);
                p.scaleY = rnd3;
                var rnd4: Float = rnd(0.96, 0.99);
                p.scaleMul = rnd4;
                p.rotation = a + 1.57 + rnd(0.0, 0.3, true);
                var rnd5: Float = rnd(3.0, 6.0);
                var pY: Float = p.y;
                var dy: Float = y - pY;
                var pX: Float = p.x;
                var ang: Float = Math.atan2(dy, x - pX);
                var cosVal: Float = Math.cos(ang);
                p.dx = -cosVal * rnd5;
                var sinVal: Float = Math.sin(ang);
                p.dy = -sinVal * rnd5;
                p.frictX = p.frictY = rnd(0.8, 0.94);
                var rnd6: Float = rnd(2.0, 4.0);
                p.lifeS = rnd6;
                var rnd7: Float = rnd(0.5, 2.5);
                p.data0 = rnd7 / 30.0;
                var delayedFall: ((HParticle) -> Void) = fx._delayedFall;
                p.onUpdate = delayedFall;
                if (i > n2 * 0.5) {
                    var rnd8: Float = rnd(0.0, 0.2);
                    var pFps: Float = p.fps;
                    var delayF: Float = rnd8 * pFps;
                    p.delayF = delayF;
                }
            }
        }
        Boot.ME.slowMo(0.1, 0.5, null, null);
        var itemData4: Data.Item;
        if (this.item == null) {
            itemData4 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData4 = (item6.getItemData());
        }
        var a: tool.Area = new tool.Area(cast(itemData4.props.range, Float) * 24.0, null);
        a.setAbsolutePos(this.owner.getFootX(), this.owner.getCenterY());
        var owner8: Entity = this.owner;
        var reset: tool.Team.TeamMobIterator;
        if (owner8._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner8._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
            var e: en.Mob = reset.next();
            var visible: Bool;
            if (e.life <= 0 || e.destroyed) {
                visible = false;
            } else {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var hit: Float;
                        if (a.relativeTo == null) {
                            hit = a.x;
                        } else {
                            var hit0Relativeto: Entity = a.relativeTo;
                            hit = hit0Relativeto.getFootX() + a.x * a.relativeTo.dir;
                        }
                        var hit2: Bool;
                        if (hit >= e.getFootX() - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var hit3: Float;
                            if (a.relativeTo == null) {
                                hit3 = a.x;
                            } else {
                                var hit0Relativeto2: Entity = a.relativeTo;
                                hit3 = hit0Relativeto2.getFootX() + a.x * a.relativeTo.dir;
                            }
                            hit2 = hit3 < e.getFootX() + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            hit2 = false;
                        }
                        var hit4: Bool;
                        if (hit2) {
                            var hit5: Float;
                            if (a.relativeTo == null) {
                                hit5 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto3: Entity = a.relativeTo;
                                    hit5 = hit0Relativeto3.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto4: Entity = a.relativeTo;
                                    hit5 = hit0Relativeto4.getCenterY() + a.y;
                                }
                            }
                            hit4 = hit5 >= e.getCenterY() - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            hit4 = false;
                        }
                        if (hit4) {
                            var hit6: Float;
                            if (a.relativeTo == null) {
                                hit6 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto5: Entity = a.relativeTo;
                                    hit6 = hit0Relativeto5.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto6: Entity = a.relativeTo;
                                    hit6 = hit0Relativeto6.getCenterY() + a.y;
                                }
                            }
                            visible = hit6 < e.getCenterY() + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            visible = false;
                        }
                    } else {
                        var hit7: Float;
                        if (a.relativeTo == null) {
                            hit7 = a.x;
                        } else {
                            var hit0Relativeto7: Entity = a.relativeTo;
                            hit7 = hit0Relativeto7.getFootX() + a.x * a.relativeTo.dir;
                        }
                        var hit8: Bool;
                        if (hit7 >= e.getFootX() - e.radius - a.widPx * 0.5) {
                            var hit9: Float;
                            if (a.relativeTo == null) {
                                hit9 = a.x;
                            } else {
                                var hit0Relativeto8: Entity = a.relativeTo;
                                hit9 = hit0Relativeto8.getFootX() + a.x * a.relativeTo.dir;
                            }
                            hit8 = hit9 < e.getFootX() + e.radius + a.widPx * 0.5;
                        } else {
                            hit8 = false;
                        }
                        var hit10: Bool;
                        if (hit8) {
                            var hit11: Float;
                            if (a.relativeTo == null) {
                                hit11 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto9: Entity = a.relativeTo;
                                    hit11 = hit0Relativeto9.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto10: Entity = a.relativeTo;
                                    hit11 = hit0Relativeto10.getCenterY() + a.y;
                                }
                            }
                            hit10 = hit11 >= e.getCenterY() - e.hei * 0.5 - a.heiPx * 0.5;
                        } else {
                            hit10 = false;
                        }
                        if (hit10) {
                            var hit12: Float;
                            if (a.relativeTo == null) {
                                hit12 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto11: Entity = a.relativeTo;
                                    hit12 = hit0Relativeto11.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto12: Entity = a.relativeTo;
                                    hit12 = hit0Relativeto12.getCenterY() + a.y;
                                }
                            }
                            visible = hit12 < e.getCenterY() + e.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            visible = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var hit13: Float;
                        if (a.relativeTo == null) {
                            hit13 = a.x;
                        } else {
                            var hit0Relativeto13: Entity = a.relativeTo;
                            hit13 = hit0Relativeto13.getFootX() + a.x * a.relativeTo.dir;
                        }
                        var hit14: Float;
                        if (a.relativeTo == null) {
                            hit14 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                var hit0Relativeto14: Entity = a.relativeTo;
                                hit14 = hit0Relativeto14.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var hit0Relativeto15: Entity = a.relativeTo;
                                hit14 = hit0Relativeto15.getCenterY() + a.y;
                            }
                        }
                        var hit15: Float = e.getFootX();
                        var hit16: Float = e.getCenterY();
                        visible = (hit13 - hit15) * (hit13 - hit15) + (hit14 - hit16) * (hit14 - hit16) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var hit17: Float;
                        if (a.relativeTo == null) {
                            hit17 = a.x;
                        } else {
                            var hit0Relativeto16: Entity = a.relativeTo;
                            hit17 = hit0Relativeto16.getFootX() + a.x * a.relativeTo.dir;
                        }
                        var hit18: Bool;
                        if (e.getFootX() >= hit17 - a.widPx * 0.5 - e.radius * 0.75) {
                            var hit19: Float;
                            if (a.relativeTo == null) {
                                hit19 = a.x;
                            } else {
                                var hit0Relativeto17: Entity = a.relativeTo;
                                hit19 = hit0Relativeto17.getFootX() + a.x * a.relativeTo.dir;
                            }
                            hit18 = e.getFootX() < hit19 + a.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            hit18 = false;
                        }
                        var hit20: Bool;
                        if (hit18) {
                            var hit21: Float;
                            if (a.relativeTo == null) {
                                hit21 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto18: Entity = a.relativeTo;
                                    hit21 = hit0Relativeto18.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto19: Entity = a.relativeTo;
                                    hit21 = hit0Relativeto19.getCenterY() + a.y;
                                }
                            }
                            hit20 = e.getCenterY() >= hit21 - a.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            hit20 = false;
                        }
                        if (hit20) {
                            var hit22: Float;
                            if (a.relativeTo == null) {
                                hit22 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto20: Entity = a.relativeTo;
                                    hit22 = hit0Relativeto20.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit0Relativeto21: Entity = a.relativeTo;
                                    hit22 = hit0Relativeto21.getCenterY() + a.y;
                                }
                            }
                            visible = e.getCenterY() < hit22 + a.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            visible = false;
                        }
                    }
                }
            }
            if (!visible) {
                continue;
            }
            var itemData5: Data.Item;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem = this.item;
                if (item7._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item7.kind;
                    var kindId: String;
                    switch (kind6) {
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
                    var byId2: haxe.ds.StringMap<Dynamic> = dataItem5.byId;
                    item7._itemData = byId2.get(kindId);
                }
                itemData5 = (item7._itemData);
            }
            e.setAffectS(8, cast(itemData5.props.duration2, Float));
            var owner9: Entity = this.owner;
            var itemData6: Data.Item;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem = this.item;
                if (item8._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind7: tool.InventItemKind = item8.kind;
                    var kindId: String;
                    switch (kind7) {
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
                    var byId3: haxe.ds.StringMap<Dynamic> = dataItem6.byId;
                    item8._itemData = byId3.get(kindId);
                }
                itemData6 = (item8._itemData);
            }
            e.bumpAwayFrom(owner9, itemData6.props.bump, null);
        }
        for (e in this.owner._level.getEntities(en.Grenade)) {
            var visible: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.life <= 0 || e.destroyed) {
                    visible = false;
                } else {
                    if (e.useRectHitbox) {
                        if (a.isCircle) {
                            var hit23: Float;
                            if (a.relativeTo == null) {
                                hit23 = a.x;
                            } else {
                                var hit1Relativeto: Entity = a.relativeTo;
                                hit23 = hit1Relativeto.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit24: Bool;
                            if (hit23 >= e.getFootX() - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit25: Float;
                                if (a.relativeTo == null) {
                                    hit25 = a.x;
                                } else {
                                    var hit1Relativeto2: Entity = a.relativeTo;
                                    hit25 = hit1Relativeto2.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit24 = hit25 < e.getFootX() + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit24 = false;
                            }
                            var hit26: Bool;
                            if (hit24) {
                                var hit27: Float;
                                if (a.relativeTo == null) {
                                    hit27 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto3: Entity = a.relativeTo;
                                        hit27 = hit1Relativeto3.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto4: Entity = a.relativeTo;
                                        hit27 = hit1Relativeto4.getCenterY() + a.y;
                                    }
                                }
                                hit26 = hit27 >= e.getCenterY() - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit26 = false;
                            }
                            if (hit26) {
                                var hit28: Float;
                                if (a.relativeTo == null) {
                                    hit28 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto5: Entity = a.relativeTo;
                                        hit28 = hit1Relativeto5.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto6: Entity = a.relativeTo;
                                        hit28 = hit1Relativeto6.getCenterY() + a.y;
                                    }
                                }
                                visible = hit28 < e.getCenterY() + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                visible = false;
                            }
                        } else {
                            var hit29: Float;
                            if (a.relativeTo == null) {
                                hit29 = a.x;
                            } else {
                                var hit1Relativeto7: Entity = a.relativeTo;
                                hit29 = hit1Relativeto7.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit30: Bool;
                            if (hit29 >= e.getFootX() - e.radius - a.widPx * 0.5) {
                                var hit31: Float;
                                if (a.relativeTo == null) {
                                    hit31 = a.x;
                                } else {
                                    var hit1Relativeto8: Entity = a.relativeTo;
                                    hit31 = hit1Relativeto8.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit30 = hit31 < e.getFootX() + e.radius + a.widPx * 0.5;
                            } else {
                                hit30 = false;
                            }
                            var hit32: Bool;
                            if (hit30) {
                                var hit33: Float;
                                if (a.relativeTo == null) {
                                    hit33 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto9: Entity = a.relativeTo;
                                        hit33 = hit1Relativeto9.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto10: Entity = a.relativeTo;
                                        hit33 = hit1Relativeto10.getCenterY() + a.y;
                                    }
                                }
                                hit32 = hit33 >= e.getCenterY() - e.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                hit32 = false;
                            }
                            if (hit32) {
                                var hit34: Float;
                                if (a.relativeTo == null) {
                                    hit34 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto11: Entity = a.relativeTo;
                                        hit34 = hit1Relativeto11.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto12: Entity = a.relativeTo;
                                        hit34 = hit1Relativeto12.getCenterY() + a.y;
                                    }
                                }
                                visible = hit34 < e.getCenterY() + e.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                visible = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var hit35: Float;
                            if (a.relativeTo == null) {
                                hit35 = a.x;
                            } else {
                                var hit1Relativeto13: Entity = a.relativeTo;
                                hit35 = hit1Relativeto13.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit36: Float;
                            if (a.relativeTo == null) {
                                hit36 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit1Relativeto14: Entity = a.relativeTo;
                                    hit36 = hit1Relativeto14.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit1Relativeto15: Entity = a.relativeTo;
                                    hit36 = hit1Relativeto15.getCenterY() + a.y;
                                }
                            }
                            var hit37: Float = e.getFootX();
                            var hit38: Float = e.getCenterY();
                            visible = (hit35 - hit37) * (hit35 - hit37) + (hit36 - hit38) * (hit36 - hit38) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var hit39: Float;
                            if (a.relativeTo == null) {
                                hit39 = a.x;
                            } else {
                                var hit1Relativeto16: Entity = a.relativeTo;
                                hit39 = hit1Relativeto16.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit40: Bool;
                            if (e.getFootX() >= hit39 - a.widPx * 0.5 - e.radius * 0.75) {
                                var hit41: Float;
                                if (a.relativeTo == null) {
                                    hit41 = a.x;
                                } else {
                                    var hit1Relativeto17: Entity = a.relativeTo;
                                    hit41 = hit1Relativeto17.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit40 = e.getFootX() < hit41 + a.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                hit40 = false;
                            }
                            var hit42: Bool;
                            if (hit40) {
                                var hit43: Float;
                                if (a.relativeTo == null) {
                                    hit43 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto18: Entity = a.relativeTo;
                                        hit43 = hit1Relativeto18.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto19: Entity = a.relativeTo;
                                        hit43 = hit1Relativeto19.getCenterY() + a.y;
                                    }
                                }
                                hit42 = e.getCenterY() >= hit43 - a.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                hit42 = false;
                            }
                            if (hit42) {
                                var hit44: Float;
                                if (a.relativeTo == null) {
                                    hit44 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto20: Entity = a.relativeTo;
                                        hit44 = hit1Relativeto20.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit1Relativeto21: Entity = a.relativeTo;
                                        hit44 = hit1Relativeto21.getCenterY() + a.y;
                                    }
                                }
                                visible = e.getCenterY() < hit44 + a.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                visible = false;
                            }
                        }
                    }
                }
            } else {
                visible = false;
            }
            if (visible && this.owner.isOpponent(e)) {
                for (g in e.counter(this.item, this.tier, false)) {
                    var owner10: Entity = this.owner;
                    g.dx = (e == null ? owner10.dir : (owner10.getFootX() > e.getFootX() ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996);
                }
                (cast this.owner : en.Hero).resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        for (e in this.owner._level.getEntities(en.Bullet)) {
            var visible: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.life <= 0 || e.destroyed) {
                    visible = false;
                } else {
                    if (e.useRectHitbox) {
                        if (a.isCircle) {
                            var hit45: Float;
                            if (a.relativeTo == null) {
                                hit45 = a.x;
                            } else {
                                var hit2Relativeto: Entity = a.relativeTo;
                                hit45 = hit2Relativeto.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit46: Bool;
                            if (hit45 >= e.getFootX() - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit47: Float;
                                if (a.relativeTo == null) {
                                    hit47 = a.x;
                                } else {
                                    var hit2Relativeto2: Entity = a.relativeTo;
                                    hit47 = hit2Relativeto2.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit46 = hit47 < e.getFootX() + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit46 = false;
                            }
                            var hit48: Bool;
                            if (hit46) {
                                var hit49: Float;
                                if (a.relativeTo == null) {
                                    hit49 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto3: Entity = a.relativeTo;
                                        hit49 = hit2Relativeto3.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto4: Entity = a.relativeTo;
                                        hit49 = hit2Relativeto4.getCenterY() + a.y;
                                    }
                                }
                                hit48 = hit49 >= e.getCenterY() - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit48 = false;
                            }
                            if (hit48) {
                                var hit50: Float;
                                if (a.relativeTo == null) {
                                    hit50 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto5: Entity = a.relativeTo;
                                        hit50 = hit2Relativeto5.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto6: Entity = a.relativeTo;
                                        hit50 = hit2Relativeto6.getCenterY() + a.y;
                                    }
                                }
                                visible = hit50 < e.getCenterY() + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                visible = false;
                            }
                        } else {
                            var hit51: Float;
                            if (a.relativeTo == null) {
                                hit51 = a.x;
                            } else {
                                var hit2Relativeto7: Entity = a.relativeTo;
                                hit51 = hit2Relativeto7.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit52: Bool;
                            if (hit51 >= e.getFootX() - e.radius - a.widPx * 0.5) {
                                var hit53: Float;
                                if (a.relativeTo == null) {
                                    hit53 = a.x;
                                } else {
                                    var hit2Relativeto8: Entity = a.relativeTo;
                                    hit53 = hit2Relativeto8.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit52 = hit53 < e.getFootX() + e.radius + a.widPx * 0.5;
                            } else {
                                hit52 = false;
                            }
                            var hit54: Bool;
                            if (hit52) {
                                var hit55: Float;
                                if (a.relativeTo == null) {
                                    hit55 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto9: Entity = a.relativeTo;
                                        hit55 = hit2Relativeto9.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto10: Entity = a.relativeTo;
                                        hit55 = hit2Relativeto10.getCenterY() + a.y;
                                    }
                                }
                                hit54 = hit55 >= e.getCenterY() - e.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                hit54 = false;
                            }
                            if (hit54) {
                                var hit56: Float;
                                if (a.relativeTo == null) {
                                    hit56 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto11: Entity = a.relativeTo;
                                        hit56 = hit2Relativeto11.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto12: Entity = a.relativeTo;
                                        hit56 = hit2Relativeto12.getCenterY() + a.y;
                                    }
                                }
                                visible = hit56 < e.getCenterY() + e.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                visible = false;
                            }
                        }
                    } else {
                        if (a.isCircle) {
                            var hit57: Float;
                            if (a.relativeTo == null) {
                                hit57 = a.x;
                            } else {
                                var hit2Relativeto13: Entity = a.relativeTo;
                                hit57 = hit2Relativeto13.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit58: Float;
                            if (a.relativeTo == null) {
                                hit58 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var hit2Relativeto14: Entity = a.relativeTo;
                                    hit58 = hit2Relativeto14.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var hit2Relativeto15: Entity = a.relativeTo;
                                    hit58 = hit2Relativeto15.getCenterY() + a.y;
                                }
                            }
                            var hit59: Float = e.getFootX();
                            var hit60: Float = e.getCenterY();
                            visible = (hit57 - hit59) * (hit57 - hit59) + (hit58 - hit60) * (hit58 - hit60) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var hit61: Float;
                            if (a.relativeTo == null) {
                                hit61 = a.x;
                            } else {
                                var hit2Relativeto16: Entity = a.relativeTo;
                                hit61 = hit2Relativeto16.getFootX() + a.x * a.relativeTo.dir;
                            }
                            var hit62: Bool;
                            if (e.getFootX() >= hit61 - a.widPx * 0.5 - e.radius * 0.75) {
                                var hit63: Float;
                                if (a.relativeTo == null) {
                                    hit63 = a.x;
                                } else {
                                    var hit2Relativeto17: Entity = a.relativeTo;
                                    hit63 = hit2Relativeto17.getFootX() + a.x * a.relativeTo.dir;
                                }
                                hit62 = e.getFootX() < hit63 + a.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                hit62 = false;
                            }
                            var hit64: Bool;
                            if (hit62) {
                                var hit65: Float;
                                if (a.relativeTo == null) {
                                    hit65 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto18: Entity = a.relativeTo;
                                        hit65 = hit2Relativeto18.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto19: Entity = a.relativeTo;
                                        hit65 = hit2Relativeto19.getCenterY() + a.y;
                                    }
                                }
                                hit64 = e.getCenterY() >= hit65 - a.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                hit64 = false;
                            }
                            if (hit64) {
                                var hit66: Float;
                                if (a.relativeTo == null) {
                                    hit66 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto20: Entity = a.relativeTo;
                                        hit66 = hit2Relativeto20.getFootY() - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var hit2Relativeto21: Entity = a.relativeTo;
                                        hit66 = hit2Relativeto21.getCenterY() + a.y;
                                    }
                                }
                                visible = e.getCenterY() < hit66 + a.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                visible = false;
                            }
                        }
                    }
                }
            } else {
                visible = false;
            }
            if (visible && this.owner.isOpponent(e) && !e.noParry) {
                var owner12: Entity = this.owner;
                var ang = e == null ? 0.0 : Math.atan2(e.getCenterY() - owner12.getCenterY(), e.getFootX() - owner12.getFootX());
                var owner13: Entity = this.owner;
                var itemData7: Data.Item;
                if (this.item == null) {
                    itemData7 = null;
                } else {
                    var item11: tool.InventItem = this.item;
                    if (item11._itemData == null) {
                        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind8: tool.InventItemKind = item11.kind;
                        var kindId: String;
                        switch (kind8) {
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
                        var byId4: haxe.ds.StringMap<Dynamic> = dataItem7.byId;
                        item11._itemData = byId4.get(kindId);
                    }
                    itemData7 = (item11._itemData);
                }
                var props: Data.Item_props;
                props = itemData7.props;
                var propsPower: Dynamic = props.power3;
                var tier: Int = this.tier;
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(owner13, propsPower, tier);
                var b = new en.bu.CounteredBullet(this.owner, e, atk, ang, 1.0, 4361932);
                b.init();
                var bPierceCount: Int = b.pierceCount;
                var pierceCount: Int = bPierceCount + 1;
                b.pierceCount = pierceCount;
                e.destroy();
                (cast this.owner : en.Hero).resetCooldownForItem(this.item);
                this.parriedSomething = true;
            }
        }
        if (this.parriedSomething) {
            (cast this.owner : en.Hero).popText(Lang.t._("Parade !"), 65535);
            if (this.item.hasAffix("ParryStreak")) {
                this.item.addAffix("GenericCounter", true);
            }
        } else {
            if (this.item.hasAffix("ParryStreak")) {
                var item13: tool.InventItem = this.item;
                var affixName = "GenericCounter";
                var parryStreak: Int = 0;
                for (i2 in 0...item13.affixes.length) {
                    if (item13.affixes[i2] == affixName) {
                        parryStreak++;
                    }
                }
                var propsDuration: Dynamic = Data.affix.byId.get("ParryStreak").props.duration;
                var secPerStreak: Float = Const.toFloat(propsDuration);
                (cast this.owner : en.Hero).reduceCooldownForItem(this.item, parryStreak * secPerStreak);
                this.item.removeAllAffixes("GenericCounter");
            }
        }
    }

    public override function fixedUpdate(): Void {
        var itemData;
        var item4: tool.InventItem;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("repelGrenades")) {
            flag = true;
        } else {
            cd2.setF("repelGrenades", frames, false);
            flag = false;
        }
        if (!flag) {
            var owner: en.Hero = (cast this.owner : en.Hero);
            var repelGrenadeArea: tool.Area = this.repelGrenadeArea;
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                itemData = null;
            } else {
                item4 = this.item;
                itemData = item4.getItemData();
            }
            owner.tryToKickGrenades(repelGrenadeArea, item3, cast(itemData.commonProps.grenadeKickPow, Float), this.tier, null, () -> (cast this.owner : en.Hero).resetCooldownForItem(this.item));
        }
    }

    public function _killParticlesOnEndUpdate(p: HParticle): Void {
        if (this.destroyed) {
            p.kill();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("shieldFxTick")) {
            flag = true;
        } else {
            cd2.setF("shieldFxTick", frames, false);
            flag = false;
        }
        if (!flag) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var pow = Math.pow;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin: ((Int, Int) -> Int) = MLib.min;
            var floor: ((Float) -> Int) = MLib.floor;
            var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
            var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
            var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
            var deg: ((Float) -> Float) = MLib.toDeg;
            var cos: ((Float) -> Float) = Math.cos;
            var fx2: Fx = this.owner._level.fx;
            var owner3: Entity = this.owner;
            var ownerCellX: Float = owner3.cx + owner3.xr;
            var ownerCenterY: Float = this.owner.getCenterY();
            var rx: Float = this.owner.radius;
            var ownerHei: Float = this.owner.hei;
            var itemData: Data.Item;
            if (this.item == null) {
                itemData = null;
            } else {
                var item: tool.InventItem = this.item;
                itemData = (item.getItemData());
            }
            var propsColor: Null<Int> = itemData.props.color;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var fx: Fx = fx2;
            var x: Float = ownerCellX * 24.0;
            var x2: Float = ownerCenterY;
            var y: Float = ownerHei;
            var ry: Null<Int> = propsColor;
            var color: tool.FxTileCache = assetsFxTile;
            var _update: ((HParticle) -> Void) = this._killParticlesOnEndUpdate;
            rx *= 3.0;
            var p: HParticle = fx.allocMid(color._fxShieldBubble[Std.random(color._fxShieldBubble.length)], x, x2, (null : AllocPos));
            var color2: Int = cast(ry, Int);
            p.colorize(color2);
            p.setFadeS(rnd(0.3, 0.4), 0.1, 0.1);
            var t: tool.FxTileCache.FxTile;
            p.scaleX = rx * 2.0 / p.t.width + rnd(0.0, 0.02, true);
            p.scaleY = y * 2.0 / p.t.height + rnd(0.0, 0.02, true);
            p.lifeS = 0.1;
            p.onUpdate = _update;
            var n: Int = irnd(15, 20);
            var time: Float = fx.ftime * 0.06;
            for (i in 0...n) {
                var a: Float = -1.57 - 3.14 * i / (n - 1) + rnd(0.0, 0.07, true);
                if (irnd(0, 4) == 0) {
                    t = color._fxHollowFace[Std.random(color._fxHollowFace.length)];
                } else {
                    t = color._fxFace[Std.random(color._fxFace.length)];
                }
                p = fx.allocMid(t, x + cos(a) * rx * 0.9 * sin(1.57 + time), x2 + sin(a) * y * 0.9, (null : AllocPos));
                var color3: Int = cast(ry, Int);
                p.colorize(color3);
                p.setFadeS(rnd(0.3, 0.4) * (0.1 + 0.9 * sin(3.14 * i / (n - 1))), rnd(0.1, 0.3), rnd(0.2, 0.5));
                var a2: Float = p.maxAlpha * (0.7 + 0.3 * sin(time));
                p.maxAlpha = a2;
                p.rotation = rnd(0.0, 6.28);
                var rnd2: Float = rnd(0.6, 0.8);
                var value4: Float = 0.7 + 0.3 * sin(time);
                p.scaleX = p.scaleY = rnd2 * value4;
                p.lifeS = rnd(0.1, 0.2);
                p.onUpdate = _update;
            }
        }
    }

    public function applyOwnerAttackResult(a: tool.atk.AttackData): Void {
        if (a.hitResult != HitResult.Block) {
            return;
        }
        var frames: Float = this.cd.getF("duration");
        var value: Float = frames / this.cd.baseFps;
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        this.setDurationS(value + cast(itemData.props.bonus, Float));
        if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            var aSource2: Entity = a.source;
            aSource2.dx *= 0.5;
            var aSource3: Entity = a.source;
            aSource3.dy *= 0.5;
            a.source.bump(this.owner.dir * 0.05, 0.0, null);
            if (!a.hasTag(22)) {
                var aSource4: Entity = a.source;
                var itemData2: Data.Item;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (item4.getItemData());
                }
                aSource4.setAffectS(8, cast(itemData2.props.duration2, Float));
            }
        }
        this.owner._level.fx.flashMask(9353156, 0.2, 0.1);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner4: Entity = this.owner;
        var owner5: Entity = this.owner;
        var owner2: Entity = this.owner;
        var aSource: Entity = a.source;
        var fx2: Fx = this.owner._level.fx;
        fx2.hitLines((owner4.cx + owner4.xr) * 24.0, ((owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5), (aSource == null ? owner2.dir : ((aSource.cx + aSource.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1)), 16777215, null);
        this.owner.recoil(a.dirSourceToTarget() * 7);
        if (a.carrier != null) {
            var carrier: Entity;
            if (a.carrier != null) {
                carrier = a.carrier;
            } else {
                carrier = a.source;
            }
            var is2: Bool = Std.is(carrier, en.Bullet);
            if (is2) {
                var owner3: en.Hero = (cast this.owner : en.Hero);
                var item5: tool.InventItem = this.item;
                var carrier2: Entity;
                if (a.carrier != null) {
                    carrier2 = a.carrier;
                } else {
                    carrier2 = a.source;
                }
                pow.BubbleShieldPower.createCounterBullet(owner3, item5, a, (cast carrier2 : en.Bullet));
            }
        }
        var aSourceAlive: Bool;
        if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            aSourceAlive = false;
        } else {
            var aSource5: Entity = a.source;
            aSourceAlive = aSource5.life > 0 && !aSource5.destroyed;
        }
        if (aSourceAlive) {
            this.shieldCounterAttack(a, true);
        }
        this.parriedSomething = true;
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item6: tool.InventItem = this.item;
            itemData3 = (item6.getItemData());
        }
        if (cast(itemData3.props.lock, Float) <= 0.0) {
            (cast this.owner : en.Hero).resetCooldownForItem(this.item);
        } else {
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var item7: tool.InventItem = this.item;
            var itemData4: Data.Item;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item8: tool.InventItem = this.item;
                itemData4 = (item8.getItemData());
            }
            owner6.startCooldownForItem(item7, itemData4.props.lock);
        }
    }

    public function shieldCounterAttack(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var owner: en.Hero = (cast this.owner : en.Hero);
        var item3: tool.InventItem = this.item;
        var itemData;
        if (this.item == null) {
            itemData = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData = item4.getItemData();
        }
        var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner, item3, itemData.props.power);
        ar.addTag(13);
        ar.setTag(25, fullParry);
        ar.setTag(2, fullParry);
        tool.atk.AttackUtils.hit(ar, sourceAtk.source);
    }
}
