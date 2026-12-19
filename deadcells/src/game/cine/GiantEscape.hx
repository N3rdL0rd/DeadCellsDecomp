// This file has been completely decompiled.
package cine;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Rand;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class GiantEscape extends GameCinematic {
    public var hero: en.Hero;
    public var diveZone: h2d.col.Bounds;
    public var head: HSprite;
    public var headTargetY: Float;
    public var rng: Rand;

    public function new(h: en.Hero) {
        super();
        this.hero = h;
        this.rng = new Rand(0);
        this.diveZone = new h2d.col.Bounds();
        var var8: Null<Float> = 0.5;
        var var9: Null<Float> = 0.5;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this.hero._level.slib, "rightHeadSide", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var8, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.head = hSprite;
        var hero4: en.Hero = this.hero;
        var var23: Room;
        if (hero4._level == null) {
            var23 = null;
        } else {
            var var25: LevelMap;
            if (hero4._level == null) {
                var25 = null;
            } else {
                var25 = hero4._level.map;
            }
            var23 = var25.getRoomAt(hero4.cx, hero4.cy);
        }
        var m: Marker = var23.getMarker("CustomSpot", "diveZone");
        var diveZone3: h2d.col.Bounds = this.diveZone;
        var hero2: en.Hero = this.hero;
        var var56: Room;
        if (hero2._level == null) {
            var56 = null;
        } else {
            var var58: LevelMap;
            if (hero2._level == null) {
                var58 = null;
            } else {
                var58 = hero2._level.map;
            }
            var56 = var58.getRoomAt(hero2.cx, hero2.cy);
        }
        var var67: Float = (var56.x + m.cx) * 24;
        var hero3: en.Hero = this.hero;
        var var69: Room;
        if (hero3._level == null) {
            var69 = null;
        } else {
            var var71: LevelMap;
            if (hero3._level == null) {
                var71 = null;
            } else {
                var71 = hero3._level.map;
            }
            var69 = var71.getRoomAt(hero3.cx, hero3.cy);
        }
        var var31: Float = (var69.y + m.cy) * 24;
        diveZone3.xMin = var67;
        diveZone3.yMin = var31;
        diveZone3.xMax = var67 + m.width * 24;
        diveZone3.yMax = var31 + m.height * 24;
        pr.Game.ME.curLevel.scroller.addChildAt(this.head, Const.DP_ROOM_WALLS);
        var head2: HSprite = this.head;
        var diveZone4: h2d.col.Bounds = this.diveZone;
        var diveZone2: h2d.col.Bounds = this.diveZone;
        head2.posChanged = true;
        head2.x = this.diveZone.xMin + (diveZone4.xMax - diveZone4.xMin) * 0.5;
        head2.posChanged = true;
        head2.y = this.diveZone.yMin + (diveZone2.yMax - diveZone2.yMin);
        this.headTargetY = this.head.y + 144.0;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.say(Lang.t.get("La vache, il y est pas allé de main morte.", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(this.head.x, this.head.y, null);
    }, 0, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.head.y;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Head: HSprite = this.head;
        arg0Head.posChanged = true;
        arg0Head.y = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, this.headTargetY, null, 2000.0);
    }, 0, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound) : hxd.res.Sound);
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        curLevelLAudio.playEventAt(loadCache2, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 3.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function postUpdate(): Void {
        var cd2: Cooldown = this.cd;
        var var34: Float = 0.06 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(566231040)) {
            var9 = true;
        } else {
            var var37: Float = Math.ffloor(var34 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(566231040);
            if (var13 != null && var37 < var13.frames && false) {
            } else {
                if (var37 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(566231040, true);
                    if (var13 != null) {
                        var13.frames = var37;
                    } else {
                        cd2.cdList.push(new CdInst(566231040, var37));
                    }
                }
                if (null != null) {
                    if (var37 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var56: CdInst;
                        var56 = cd2._getCdObject(566231040);
                        if (var56 == null) {
                            throw 'cannot bind onComplete(${566231040}): cooldown ${566231040} isn\'t running';
                        }
                        var56.cb = null;
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var wid: Int = 120;
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var var72: Float = this.head.x - wid * 0.5;
            var var75: Float = this.diveZone.yMax + 8.0;
            var var76: Float = wid;
            var var85: Null<Int>;
            if (this.hero._level.map != null && this.hero._level.map.biome != null && this.hero._level.map.biome.lavaBg != null) {
                var85 = this.hero._level.map.biome.lavaSurface;
            } else {
                var85 = 16567075;
            }
            var var90: Int = cast(var85, Int);
            var var103: Null<Int>;
            if (this.hero._level.map != null && this.hero._level.map.biome != null && this.hero._level.map.biome.lavaBg != null) {
                var103 = this.hero._level.map.biome.lavaBg;
            } else {
                var103 = 9115141;
            }
            curLevelFx.lavaDive(var72, var75, var76, var90, cast(var103, Int));
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("sawGiantDisapeared", 1);
    }


}
