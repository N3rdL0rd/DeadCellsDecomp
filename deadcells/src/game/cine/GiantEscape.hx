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
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super();
        this.hero = h;
        this.rng = new Rand(0);
        this.diveZone = new h2d.col.Bounds();
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this.hero._level.slib, "rightHeadSide", 0);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.head = hSprite;
        var hero4: en.Hero = this.hero;
        var roomAt: Room;
        if (hero4._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (hero4._level == null ? null : hero4._level.map);
            roomAt = levelMap.getRoomAt(hero4.cx, hero4.cy);
        }
        var m: Marker = roomAt.getMarker("CustomSpot", "diveZone");
        var diveZone3: h2d.col.Bounds = this.diveZone;
        var hero2: en.Hero = this.hero;
        var roomAt2: Room;
        if (hero2._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (hero2._level == null ? null : hero2._level.map);
            roomAt2 = levelMap2.getRoomAt(hero2.cx, hero2.cy);
        }
        var xMin: Float = (roomAt2.x + m.cx) * 24;
        var hero3: en.Hero = this.hero;
        var roomAt3: Room;
        if (hero3._level == null) {
            roomAt3 = null;
        } else {
            var levelMap3: LevelMap = (hero3._level == null ? null : hero3._level.map);
            roomAt3 = levelMap3.getRoomAt(hero3.cx, hero3.cy);
        }
        var yMin: Float = (roomAt3.y + m.cy) * 24;
        diveZone3.xMin = xMin;
        diveZone3.yMin = yMin;
        diveZone3.xMax = xMin + m.width * 24;
        diveZone3.yMax = yMin + m.height * 24;
        pr.Game.ME.curLevel.scroller.addChildAt(this.head, Const.DP_ROOM_WALLS);
        var head: HSprite = this.head;
        var diveZone4: h2d.col.Bounds = this.diveZone;
        var diveZone2: h2d.col.Bounds = this.diveZone;
        head.x = this.diveZone.xMin + (diveZone4.xMax - diveZone4.xMin) * 0.5;
        head.y = this.diveZone.yMin + (diveZone2.yMax - diveZone2.yMin);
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
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.head.y; }, function(_setV: Dynamic) {
        var arg0Head: HSprite = this.head;
        arg0Head.y = cast(_setV, Float);
        }, null, this.headTargetY, null, 2000.0);
    }, 0, null);
        this.cm.__add(function() {
        var curLevelLAudio: LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_giant_fist_lavaout.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        curLevelLAudio.playEventAt(loadCache, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, null, null, null);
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
        var value: Float = 0.06 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(566231040)) {
            flag = true;
        } else {
            cd2._setCd(566231040, value, false, null);
            flag = false;
        }
        if (!flag) {
            var wid: Int = 120;
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var value2: Float = this.head.x - wid * 0.5;
            var value3: Float = this.diveZone.yMax + 8.0;
            var wid2: Float = wid;
            curLevelFx.lavaDive(value2, value3, wid2, cast((this.hero._level.map != null && this.hero._level.map.biome != null && this.hero._level.map.biome.lavaBg != null ? this.hero._level.map.biome.lavaSurface : 16567075), Int), cast((this.hero._level.map != null && this.hero._level.map.biome != null && this.hero._level.map.biome.lavaBg != null ? this.hero._level.map.biome.lavaBg : 9115141), Int));
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        pr.Game.ME.user.story.counters.set("sawGiantDisapeared", 1);
    }
}
