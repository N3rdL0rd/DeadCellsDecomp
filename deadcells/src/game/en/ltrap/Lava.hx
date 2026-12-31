// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class Lava extends en.LevelTrap {
    public static function moveNeighbourLavaDownTo(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>, ref: tool.CRect): Void {
        for (l in lavas) {
            var flag: Bool;
            if (l.rect != ref && l.rect.cy < ref.cy) {
                var lRect: tool.CRect;
                lRect = l.rect;
                flag = ref.cx >= lRect.cx - (ref.wid - 1) && ref.cx <= lRect.cx + lRect.wid - 1 && ref.cy >= lRect.cy - (ref.hei - 1) && ref.cy <= lRect.cy + lRect.hei - 1;
            } else {
                flag = false;
            }
            if (flag) {
                var old: Int;
                old = l.rect.cy;
                var room: Room;
                room = map.getRoomAt(l.rect.cx + 1, l.rect.cy);
                var n: Int;
                n = room.y + room.hei - 4;
                var refCy: Int;
                refCy = ref.cy;
                l.rect.cy = n < refCy ? n : refCy;
                l.rect.hei = l.rect.hei - (l.rect.cy - old);
                en.ltrap.Lava.moveNeighbourLavaDownTo(map, lavas, l.rect);
            }
        }
    }

    public static function adjustLavaBounds(map: LevelMap, lavas: Array<{ var e: en.ltrap.Lava; var rect: tool.CRect; }>): Void {
        lavas.sort((a, b) -> -Reflect.compare(a.rect.cy, b.rect.cy));
        for (a in lavas) {
            var touchesLava: Bool = false;
            for (b in lavas) {
                var flag: Bool;
                if (a != b) {
                    var aRect: tool.CRect = a.rect;
                    var bRect: tool.CRect = b.rect;
                    flag = bRect.cx >= aRect.cx - (bRect.wid - 1) && aRect.cx + aRect.wid - 1 >= bRect.cx && bRect.cy >= aRect.cy - (bRect.hei - 1) && aRect.cy + aRect.hei - 1 >= bRect.cy;
                } else {
                    flag = false;
                }
                if (flag) {
                    touchesLava = true;
                    break;
                }
            }
            if (!touchesLava) {
                var originCy: Int = a.rect.cy;
                a.rect.cy = a.rect.cy + a.rect.hei - 1;
                a.rect.hei = 1;
                while (originCy < a.rect.cy && (map.hasColl(a.rect.cx - 1, a.rect.cy - 1) || map.hasColl(a.rect.cx, a.rect.cy - 1)) && (map.hasColl(a.rect.cx + a.rect.wid, a.rect.cy - 1) || map.hasColl(a.rect.cx + a.rect.wid - 1, a.rect.cy - 1))) {
                    a.rect.cy--;
                    a.rect.hei++;
                }
            }
            for (b in lavas) {
                var flag2: Bool;
                if (a != b) {
                    var aRect5: tool.CRect = a.rect;
                    var bRect2: tool.CRect = b.rect;
                    flag2 = bRect2.cx >= aRect5.cx - (bRect2.wid - 1) && aRect5.cx + aRect5.wid - 1 >= bRect2.cx && bRect2.cy >= aRect5.cy - (bRect2.hei - 1) && aRect5.cy + aRect5.hei - 1 >= bRect2.cy;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    en.ltrap.Lava.moveNeighbourLavaDownTo(map, lavas, a.rect);
                }
            }
        }
    }

    @:s public var cwid: Int;
    @:s public var chei: Int;
    public var surface: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int) {
        super(lvl, x, y);
        this.xr = 0.0;
        this.yr = 0.2;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.cwid = w;
        this.chei = h;
        this.onScreenPadding = 50;
        super.setAffectS(73, 99999.0);
    }

    public static var __eclids: Array<Int> = [5471, 41441, 38538];

    public override function canBeHit(): Bool {
        return false;
    }

    public function finalizeBounds(x: Int, y: Int, w: Int, h: Int): Void {
        this.cx = x;
        this.cy = y;
        this.cwid = w;
        this.chei = h;
        var n: Int = this.cx + this.cwid;
        for (x2 in this.cx...n) {
            var n2: Int;
            n2 = this.cy + this.chei;
            for (y2 in this.cy...n2) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                levelMap.addSpot(23, x2, y2);
            }
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "lavaBg", cast 0, cast 0, Const.DP_ROOM_BACK, null, null, null);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var lavaBg: Null<Int>;
        if (levelMap != null) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap2.biome != null) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap3.biome.lavaBg == null) {
                    lavaBg = 9115141;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    lavaBg = levelMap4.biome.lavaBg;
                }
            } else {
                lavaBg = 9115141;
            }
        } else {
            lavaBg = 9115141;
        }
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | cast(lavaBg, Int);
        sprColor.x = (n >> 16 & 255) / 255.0;
        sprColor.y = (n >> 8 & 255) / 255.0;
        sprColor.z = (n & 255) / 255.0;
        sprColor.w = (n >>> 24) / 255.0;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "lavaSurface", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.surface = hSprite;
        this._level.scroller.addChildAt(this.surface, Const.DP_ROOM_BACK);
        var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
        var lavaSurface: Null<Int>;
        if (levelMap5 != null) {
            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap6.biome != null) {
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap7.biome.lavaBg == null) {
                    lavaSurface = 16567075;
                } else {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    lavaSurface = levelMap8.biome.lavaSurface;
                }
            } else {
                lavaSurface = 16567075;
            }
        } else {
            lavaSurface = 16567075;
        }
        var surfaceColor: h3d.Vector = this.surface.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | cast(lavaSurface, Int);
        surfaceColor.x = (n2 >> 16 & 255) / 255.0;
        surfaceColor.y = (n2 >> 8 & 255) / 255.0;
        surfaceColor.z = (n2 & 255) / 255.0;
        surfaceColor.w = (n2 >>> 24) / 255.0;
        this.surface.blendMode = h2d.BlendMode.Add;
    }

    public override function dispose(): Void {
        super.dispose();
        var surface: HSprite = this.surface;
        if (surface != null && surface.parent != null) {
            surface.parent.removeChild(surface);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var n: Int = this.cwid * 24;
        var spr3: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr3.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawW3: Float = spr3.rawTile.width;
            var rawH3: Float = spr3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (spr3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(spr3.pivot.coordX);
                iPoint.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (spr3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawW3 * spr3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawH3 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = iPoint.x;
        spr3.rawTile.dy = iPoint.y;
        spr2.scaleX = n / spr3.rawTile.width;
        var spr4: HSprite = this.spr;
        var n2: Int = this.chei * 24 - 5;
        var spr5: HSprite = this.spr;
        var iPoint2: h2d.col.IPoint;
        if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
            var frameData3: FrameData = spr5.frameData;
            spr5.rawTile.setPosition(frameData3.x, frameData3.y);
            spr5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(spr5.pivot.coordX + realX3);
                iPoint2.y = -Std.int(spr5.pivot.coordY + realY3);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(realWid3 * spr5.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * spr5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawW5: Float = spr5.rawTile.width;
            var rawH5: Float = spr5.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            if (spr5.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(spr5.pivot.coordX);
                iPoint2.y = -Std.int(spr5.pivot.coordY);
            } else {
                if (spr5.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(rawW5 * spr5.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawH5 * spr5.pivot.centerFactorY);
                }
            }
        }
        spr5.rawTile.dx = iPoint2.x;
        spr5.rawTile.dy = iPoint2.y;
        spr4.scaleY = n2 / spr5.rawTile.height;
        var surface2: HSprite = this.surface;
        surface2.x = ((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0));
        surface2.y = ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0));
        var surface3: HSprite = this.surface;
        var n3: Int = this.cwid * 24;
        var surface4: HSprite = this.surface;
        var iPoint3: h2d.col.IPoint;
        if (!surface4.destroyed && surface4.lib != null && surface4.groupName != null && surface4.frameData != null) {
            var frameData4: FrameData = surface4.frameData;
            surface4.rawTile.setPosition(frameData4.x, frameData4.y);
            surface4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(surface4.pivot.coordX + realX4);
                iPoint3.y = -Std.int(surface4.pivot.coordY + realY4);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(realWid4 * surface4.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * surface4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawW4: Float = surface4.rawTile.width;
            var rawH4: Float = surface4.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            if (surface4.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(surface4.pivot.coordX);
                iPoint3.y = -Std.int(surface4.pivot.coordY);
            } else {
                if (surface4.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(rawW4 * surface4.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawH4 * surface4.pivot.centerFactorY);
                }
            }
        }
        surface4.rawTile.dx = iPoint3.x;
        surface4.rawTile.dy = iPoint3.y;
        surface3.scaleX = n3 / surface4.rawTile.width;
        if (!this.cd._hasSetF(968884224, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.lava(((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), (this.cwid * 24), (this.chei * 24), cast(((((this._level == null ? null : this._level.map)) != null ? (((this._level == null ? null : this._level.map)).biome != null ? (((this._level == null ? null : this._level.map)).biome.lavaBg == null ? 16567075 : ((this._level == null ? null : this._level.map)).biome.lavaSurface) : 16567075) : 16567075)), Int), cast(((((this._level == null ? null : this._level.map)) != null ? (((this._level == null ? null : this._level.map)).biome != null ? (((this._level == null ? null : this._level.map)).biome.lavaBg == null ? 9115141 : ((this._level == null ? null : this._level.map)).biome.lavaBg) : 9115141) : 9115141)), Int));
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                var viewport: Viewport;
                viewport = this._level.viewport;
                var value: Float;
                value = (this.cx + this.xr) * 24.0;
                var value2: Float;
                value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var onScreenPadding: Int;
                onScreenPadding = this.onScreenPadding;
                if (!(viewport.x + (viewport.wid >> 1) + onScreenPadding < value) && !(value + this.cwid * 24 < viewport.x - (viewport.wid >> 1) - onScreenPadding)) {
                    if (!(viewport.y + (viewport.hei >> 1) + onScreenPadding < value2) && !(value2 + this.chei * 24 < viewport.y - (viewport.hei >> 1) - onScreenPadding)) {
                        return true;
                    }
                    return false;
                }
                return false;
            }
            return false;
        } else {
            return false;
        }
    }

    public function getRespawnPoint(e: Entity): { var x: Int; var y: Int; } {
        var ref: tool.CPoint = e.lastStablePt.clone();
        var value: Float = ref.cy - this.cy;
        if ((value < 0.0 ? -value : value) <= 2.0) {
            while (true) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var refCx: Int = ref.cx;
                var n: Int = ref.cy - 1;
                if (levelMap.hasColl(refCx, n)) {
                    break;
                }
                ref.cy--;
            }
        }
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(ref.cx, ref.cy, 10) : Array<h2d.col.IPoint>));
        dh.keepOnly(function(element1) {
            var hasColl: Bool;
            if (element1.y < this.cy) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var x3: Int = element1.x;
                var n2: Int = element1.y + 1;
                hasColl = levelMap2.hasColl(x3, n2);
            } else {
                hasColl = false;
            }
            var flag: Bool;
            if (hasColl) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var x4: Int = element1.x;
                var y3: Int = element1.y;
                flag = !(levelMap3.hasColl(x4, y3));
            } else {
                flag = false;
            }
            var result: Bool;
            if (flag) {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int = element1.x + element1.y * levelMap4.wid;
                var flag2: Bool;
                if (n3 >= levelMap4.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap4.fastSpots[n3];
                    var spotK: Int = 27;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                }
                result = !flag2;
            } else {
                result = false;
            }
            return result;
        });
        dh.remove(function(element2) return element2.y == this.cy - 1);
        dh.score(function(element3) {
            var x2: Null<Float> = (element3.x : Float);
            var y2: Null<Float> = (element3.y : Float);
            var value2: Float;
            if (null != null) {
                var refCx2: Float = ref.cx;
                var refCy: Float = ref.cy;
                var cx2: Float = null.cx;
                var cy2: Float = null.cy;
                value2 = Math.sqrt((refCx2 - cx2) * (refCx2 - cx2) + (refCy - cy2) * (refCy - cy2));
            } else {
                var refCx3: Float = ref.cx;
                var refCy2: Float = ref.cy;
                var x2_2: Float = cast(x2, Float);
                var y2_2: Float = cast(y2, Float);
                value2 = Math.sqrt((refCx3 - x2_2) * (refCx3 - x2_2) + (refCy2 - y2_2) * (refCy2 - y2_2));
            }
            return -value2 * 0.3;
        });
        dh.score(function(element4) {
            var value3: Float = e.cx + e.xr;
            var value4: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
            var value5: Float = element4.x + 0.5;
            var value6: Float = element4.y + 0.5;
            return -Math.sqrt((value3 - value5) * (value3 - value5) + (value4 - value6) * (value4 - value6)) * 0.1;
        });
        return cast dh.getBest();
    }

    public override function fixedUpdate(): Void {
        var e1: en.Hero;
        var a: tool.atk.AttackData;
        var pollo: pow.PolloPower;
        var r: Float;
        var to: { var x: Int; var y: Int; };
        var from: tool.FPoint;
        var e1LastStablePt: tool.CPoint;
        super.cancelVelocities();
        super.fixedUpdate();
        if (!this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed) {
                    if (e.affects[73].length > 0 || e.cx < this.cx || e.cx >= this.cx + this.cwid || e.cy < this.cy || e.cy >= this.cy + this.chei) {
                        continue;
                    }
                    if (Std.is(e, en.Hero)) {
                        e1 = (cast e : en.Hero);
                        a = tool.atk.AttackUtils.createFromMob(this, (30 : Float), null);
                        a.addTag(19);
                        a.addTag(8);
                        a.addTag(7);
                        a.addTag(9);
                        if (e1.cd.fastCheck.exists(354418688)) {
                            pollo = (cast pr.Level.inlineL41(this._level.entitiesByClass, 40423) : Array<pow.PolloPower>)[0];
                            if (pollo != null) {
                                tool.atk.AttackUtils.hit(a, pollo);
                            }
                        } else {
                            tool.atk.AttackUtils.hit(a, e1);
                        }
                        if (a.isSuccess()) {
                            e1.cancelMainSkills(null);
                            e1.stopClimbing();
                        }
                    }
                    e.cancelVelocities();
                    r = (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) ? 0.1 : 1.0);
                    this._level.fx.disintegrate(e, 54015, r);
                    this._level.fx.lavaHeavyHit((e.cx + e.xr) * 24.0, (this.cy + this.yr) * 24.0);
                    if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower) || e.life <= 0 || e.destroyed) {
                        if (!Std.is(e, en.loot.Blueprint) && !Std.is(e, en.inter.ItemDrop)) {
                            if (Std.is(e, en.gr.Pokebomb)) {
                                this.resolveTerarriaSkin();
                                e.kill();
                            } else {
                                e.kill();
                            }
                        } else {
                            this.resolveTerarriaSkin();
                            to = this.getRespawnPoint(e);
                            if (to != null) {
                                e.setPosCase(to.x, to.y, null, null);
                            } else {
                                e.setPosCase(e.lastStablePt.cx, e.lastStablePt.cy, null, null);
                            }
                            e.bump(0.0, -0.2, null);
                            this._level.fx.lootSpawn(e, 1.0, 1, 16552707);
                        }
                    } else {
                        if (Std.is(e, en.Hero)) {
                            e1 = (cast e : en.Hero);
                        } else {
                            e1 = (cast e : pow.PolloPower).pHero;
                        }
                        from = new tool.FPoint((e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5);
                        to = this.getRespawnPoint(e1);
                        if (to != null) {
                            e1LastStablePt = e1.lastStablePt;
                            e1LastStablePt.cx = to.x;
                            e1LastStablePt.cy = to.y;
                        }
                        e1.respawnOnLastStable(false, 2.0);
                        this._level.fx.entityTeleport(from.x, from.y, (e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, 16711680);
                        this._level.fx.heroRespawnArrival((e1.cx + e1.xr) * 24.0 + e1.dir * 5, (e1.cy + e1.yr) * 24.0, 13796397);
                    }
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 0.33, null, null);
                }
            }
        }
    }

    public function resolveTerarriaSkin(): Void {
        if (!this._level.game.user.itemMeta.hasRevealedItem("Terraria") && !this._level.game.hero.hasBlueprint("Terraria")) {
            this._level.game.user.itemMeta.unlockItem("Terraria");
            this._level.game.log.blueprint("Terraria", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            var gameHero2: en.Hero = this._level.game.hero;
            var gameHero: en.Hero = this._level.game.hero;
            this._level.fx.dust((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5, (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5, 48.0, 60, 16777215);
            var value: Null<Float> = 0.3;
            var value2: Null<Float> = cast 1;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Lava.__eclids;
    }
}
