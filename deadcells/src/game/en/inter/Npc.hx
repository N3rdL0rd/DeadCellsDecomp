// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;

class Npc extends en.Interactive {
    public static var __eclids: Array<Int> = [151, 47977, 38538];

    public var h: en.Hero;
    @:s public var progress: Int;
    @:s public var npcId: NpcId;
    @:s public var greetDistance: Int;
    @:s public var requireNoMobAround: Bool;

    public function new(lvl: pr.Level, id: NpcId) {
        super(lvl, 0, 0);
        this.requireNoMobAround = true;
        this.npcId = id;
        var user: User = this.getUser();
        this.progress = cast(user.story.getNpcProgress(this.npcId), Int);
        this.radius = 26.400000000000002;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.greetDistance = 7;
        super.disableAllPhysics();
        super.setAffectS(31, 99999.0);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineNPCsColor;
        if (Main.ME.options.outlineNPCs) {
            super.enableOutline();
        }
    }

    public override function toString(): String {
        return '${Std.string(this.npcId)}(${this.progress})';
    }

    public function autoPlace(r: Room, npcMarkerId: String, dir: Null<Int>): Void {
        if (dir != null) {
            this.dir = cast(dir, Int);
        }
        var rawMarkers = r.getMarkersOfType("Npc");
        var markers: Array<Marker> = (rawMarkers : Array<Marker>);
        var all: Array<Marker> = ([] : Array<Marker>);
        for (marker in markers) {
            if (npcMarkerId == null && marker.customId == null || npcMarkerId == marker.customId) {
                all.push(marker);
            }
        }
        var m: Marker = all[Std.random(all.length)];
        if (m == null && rawMarkers.length > 0) {
            m = rawMarkers[Std.random(rawMarkers.length)];
        }
        if (m != null) {
            super.setPosCase(r.x + m.cx, r.y + m.cy, null, null);
            if (m.dir != 0) {
                this.dir = r.flags.toInt() & 4 != 0 ? -m.dir : m.dir;
            }
        } else {
            var pfs: Array<Platform> = r.map.getRoomPlatforms(r.id, false);
            var spots: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (pf in pfs) {
                if (pf.wid <= 3) {
                    continue;
                }
                for (cx in (pf.left > r.x ? pf.left : r.x)...(pf.left + pf.wid - 1 < r.x + r.wid ? pf.left + pf.wid - 1 : r.x + r.wid)) {
                    if ((cx - pf.left < pf.left + pf.wid - 1 - cx ? cx - pf.left : pf.left + pf.wid - 1 - cx) == 0) {
                        continue;
                    }
                    if (pf.occupations != null && pf.occupations.exists(cx - pf.left)) {
                        continue;
                    }
                    spots.push(new tool.CPoint(cx, pf.walkY));
                }
            }
            if (spots.length == 0) {
                throw 'No spot for NPC ${Std.string(this)} in ${Std.string(r)}, markerId=$npcMarkerId';
            }
            var pt: tool.CPoint = spots[Std.random(spots.length)];
            super.setPosCase(pt.cx, pt.cy, null, null);
        }
    }

    public function stopTalking(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("talking");
    }

    public function talkFor(s: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("talking", s * this.cd.baseFps, false);
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.talkFor(str.length * 0.02);
    }

    public override function dispose(): Void {
        super.dispose();
        this.h = null;
    }

    public function closeAllSays(): Void {
        for (e in this._level.getEntities(Entity)) {
            e.closeSay();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Parler"), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        if (this.requireNoMobAround && by.inDanger()) {
            by.popError(Lang.t._("Eliminez d'abord les ennemis proches !"), null);
            return;
        }
        this.h = by;
        super.onActivate(by, lp);
    }

    public function checkCanGreet(): Void {
        var flag: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= this.greetDistance;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2 && this.canGreet(this._level.game.hero) && !this.cd.hasSetS("greet", 99999.0, false)) {
            this.onGreet(this._level.game.hero);
        }
    }

    public function onGreet(h: en.Hero): Void {
        this.h = h;
    }

    public function canGreet(h: en.Hero): Bool {
        return true;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= this.greetDistance;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2 && this.canGreet(this._level.game.hero) && !this.cd.hasSetS("greet", 99999.0, false)) {
            this.onGreet(this._level.game.hero);
        }
        this.checkCanGreet();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Npc.__eclids;
    }
}
