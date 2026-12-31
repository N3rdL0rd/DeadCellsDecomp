// This file has been completely decompiled.
package en.ltrap;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Spikes extends en.LevelTrap {
    public static var __eclids: Array<Int> = [22462, 41441, 38538];

    @:s public var blood: Bool;
    @:s public var ang: Float;
    @:s public var inGround: Bool;
    public var onOut: (Void -> Void);
    @:s public var natural: Bool;
    @:s public var variant: String;
    @:s public var spikeDirection: Int;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, inGround: Null<Bool> = false, variant: String = "") {
        this.natural = cast(natural, Bool);
        super(l, x, y);
        this.ang = ang;
        this.spikeDirection = spikeDirection;
        this.inGround = cast(inGround, Bool);
        this.variant = variant;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = 6.0;
        this.blood = false;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        levelMap.addPlatformOccupation(this.cx, this.cy, 1);
        this.onScreenPadding = 24;
    }

    public function get_normalSprite(): String {
        return (this.natural ? "secretThorns" : "secretSpikes") + this.variant;
    }

    public function get_bloodySprite(): String {
        return this.get_normalSprite() + "Blood";
    }

    public override function init(): Void {
        if (this.variant == null) {
            this.variant = "";
        }
        super.init();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var value: Float = Math.cos(this.ang - 1.57);
        var n: Int = cx2 + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var value2: Float = Math.sin(this.ang - 1.57);
        levelMap.addSpot(13, n, cy2 + Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))));
        var ang: Float = this.ang;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        var value3: Float = 1.57;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        var value4: Float = ang - value3;
        while (value4 < -3.141592653589793) {
            value4 += 6.283185307179586;
        }
        while (value4 > 3.141592653589793) {
            value4 -= 6.283185307179586;
        }
        var flag: Bool;
        if (!(0.2 >= (value4 < 0.0 ? -value4 : value4))) {
            var ang2: Float = this.ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value5: Float = -1.57;
            while (value5 < -3.141592653589793) {
                value5 += 6.283185307179586;
            }
            while (value5 > 3.141592653589793) {
                value5 -= 6.283185307179586;
            }
            var value6: Float = ang2 - value5;
            while (value6 < -3.141592653589793) {
                value6 += 6.283185307179586;
            }
            while (value6 > 3.141592653589793) {
                value6 -= 6.283185307179586;
            }
            flag = (value6 < 0.0 ? -value6 : value6) <= 0.2;
        } else {
            flag = true;
        }
        if (flag) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.addSpot(21, this.cx, this.cy);
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            levelMap3.addSpot(21, this.cx, this.cy + 1);
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            levelMap4.addSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = (this.variant == "" ? Assets.gameElements : Assets.common);
        var bloodySprite: String = (this.blood && Main.ME != null && Main.ME.options.noBlood == false ? this.get_bloodySprite() : this.get_normalSprite());
        this.initSprite(lib, bloodySprite, 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        var w2_2: Float;
        if (w2 < 0.0) {
            w2_2 = 0.0;
        } else {
            if (w2 > 1.0) {
                w2_2 = 1.0;
            } else {
                w2_2 = w2;
            }
        }
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else {
            if (x2 > 1.0) {
                x2_2 = 1.0;
            } else {
                x2_2 = x2;
            }
        }
        var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else {
            if (y2 > 1.0) {
                y2_2 = 1.0;
            } else {
                y2_2 = y2;
            }
        }
        var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else {
            if (z2 > 1.0) {
                z2_2 = 1.0;
            } else {
                z2_2 = z2;
            }
        }
        super.colorize(n3 | Std.int(z2_2 * 255.0 + 0.499) & 16777215, 0.3);
        var spr: HSprite = this.spr;
        spr.rotation = this.ang;
        if (this.inGround) {
            this.goIn(true);
        } else {
            this.goOut(true);
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineSpikesColor;
        if (Main.ME.options.outlineSpikes) {
            super.enableOutline();
        }
    }

    public function goIn(instant: Bool): Void {
        if (instant) {
            this.sprScaleY = 0.25;
        } else {
            var _tween: Tween = this.tw.create_(function():Dynamic { return this.sprScaleY; }, function(_setV:Dynamic):Void { this.sprScaleY = cast(_setV, Float); }, null, 0.25, TType.TBurnOut, 100.0);
        }
        this.inGround = true;
    }

    public function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        if (instant) {
            this.sprScaleY = 1.0;
        } else {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprScaleY; }, function(_setV: Dynamic): Void { this.sprScaleY = cast(_setV, Float); }, null, 1.0, TType.TElasticEnd, 50.0);
        }
        this.inGround = false;
        var viewport: Viewport = this._level.viewport;
        var value: Float = (this.cx + this.xr) * 24.0 - viewport.x;
        var flag: Bool;
        if (((viewport.wid >> 1) + 48 : Float) >= (value < 0.0 ? -value : value)) {
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
            flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + 48 : Float);
        } else {
            flag = false;
        }
        if (flag) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_spike.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
        }
        if (!ignoreOnOut && this.onOut != null) {
            this.onOut();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "goOut") {
            this.goOut(false);
        }
        if (k == "goIn") {
            this.goIn(false);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var map: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var value: Float = Math.cos(this.ang - 1.57);
        var n: Int = cx2 + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var value2: Float = Math.sin(this.ang - 1.57);
        map.removeSpot(13, n, cy2 + Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))));
    }

    public override function onTouch(e: Entity): Void {
        var insensitiveSpike: Bool;
        var dmg: Float;
        var cd: Float;
        var a: tool.atk.AttackData;
        var pivot: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var angB: Float;
        super.onTouch(e);
        if (this.inGround) {
            return;
        }
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (e.affects[1].length > 0) {
            return;
        }
        if (e.cd.fastCheck.exists(1826619392)) {
            return;
        }
        if (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) && !Std.is(e, en.inter.ExplosiveBarrel) && !Std.is(e, pow.PolloPower)) {
            return;
        }
        if (Std.is(e, en.Mob)) {
            var mob: en.Mob = (cast e : en.Mob);
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            insensitiveSpike = cast(mob._infos.props.insensitiveSpike, Bool);
        } else {
            insensitiveSpike = false;
        }
        if (insensitiveSpike) {
            return;
        }
        if (Std.is(e, en.Hero) && !this.checkAngleCollision(e)) {
            return;
        }
        if (Std.is(e, en.Mob)) {
            dmg = Cdb.rollRange([25.0]);
        } else {
            dmg = Cdb.rollRange([22.0]);
        }
        cd = (Std.is(e, en.Mob) ? 0.2 : cast 2);
        if (e.collisionMode == CollisionMode.WallGrab) {
            cd *= 0.6;
        }
        a = (e._team != this._level.teamHero ? tool.atk.AttackUtils.createFromHero(this, dmg, null) : tool.atk.AttackUtils.createFromMob(this, dmg, null));
        a.addTag(19);
        a.addTag(7);
        var ang: Float = this.ang;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        var value: Float = -3.14;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var value2: Float = ang - value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        a.setTag(9, (value2 < 0.0 ? -value2 : value2) > 0.2);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            if (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower)) {
                this.onHitHero();
                e.setAffectS(8, 0.5);
            }
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(1826619392, (cd + (Main.ME.options.assistMode.easyTrap ? cd : 0.0)) * e.cd.baseFps, false);
            this.blood = true;
            if (Main.ME != null && Main.ME.options.noBlood == false) {
                var spr: HSprite = this.spr;
                var bloodySprite: String = this.get_bloodySprite();
                                spr.set(null, bloodySprite);
            }
        }
        angB = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        e.bump(Math.cos(angB) * 0.1, Math.sin(angB) * 0.1, null);
        if (e.cd.fastCheck.exists(593494016)) {
            Achievements.setAchievement(EAchievement.FEAT_HANDHOOK_SPIKES);
        }
    }

    public function checkAngleCollision(e: Entity): Bool {
        if (this.spikeDirection == 9 && e.dy >= 0.0 || this.spikeDirection == 1 && e.dy <= 0.0 || this.spikeDirection == 4 && e.dx >= 0.0) {
            return true;
        }
        return this.spikeDirection == 6 && e.dx <= 0.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        var x: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang + 1.57) * 24.0 * 0.5;
        var y: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang + 1.57) * 24.0 * 0.5;
        spr.x = x;
        spr.y = y;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.inGround) {
            en.Homunculus.cancelIfHere(this.cx, this.cy);
        }
    }

    public function onHitHero(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Spikes.__eclids;
    }
}
