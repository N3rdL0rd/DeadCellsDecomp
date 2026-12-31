// This file has been completely decompiled.
package en.ltrap;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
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
        var var16: LevelMap = (this._level == null ? null : this._level.map);
        var16.addPlatformOccupation(this.cx, this.cy, 1);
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
        var var3: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var var32: Float = Math.cos(this.ang - 1.57);
        var var8: Int = cx2 + Std.int((var32 > 0.0 ? var32 + 0.5 : (var32 < 0.0 ? var32 - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var var41: Float = Math.sin(this.ang - 1.57);
        var3.addSpot(13, var8, cy2 + Std.int((var41 > 0.0 ? var41 + 0.5 : (var41 < 0.0 ? var41 - 0.5 : 0.0))));
        var var49: Float = this.ang;
        while (var49 < -3.141592653589793) {
            var49 += 6.283185307179586;
        }
        while (var49 > 3.141592653589793) {
            var49 -= 6.283185307179586;
        }
        var var55: Float = 1.57;
        while (var55 < -3.141592653589793) {
            var55 += 6.283185307179586;
        }
        while (var55 > 3.141592653589793) {
            var55 -= 6.283185307179586;
        }
        var var61: Float = var49 - var55;
        while (var61 < -3.141592653589793) {
            var61 += 6.283185307179586;
        }
        while (var61 > 3.141592653589793) {
            var61 -= 6.283185307179586;
        }
        var var27: Bool;
        if (!(0.2 >= (var61 < 0.0 ? -var61 : var61))) {
            var var22: Float = this.ang;
            while (var22 < -3.141592653589793) {
                var22 += 6.283185307179586;
            }
            while (var22 > 3.141592653589793) {
                var22 -= 6.283185307179586;
            }
            var var76: Float = -1.57;
            while (var76 < -3.141592653589793) {
                var76 += 6.283185307179586;
            }
            while (var76 > 3.141592653589793) {
                var76 -= 6.283185307179586;
            }
            var var82: Float = var22 - var76;
            while (var82 < -3.141592653589793) {
                var82 += 6.283185307179586;
            }
            while (var82 > 3.141592653589793) {
                var82 -= 6.283185307179586;
            }
            var27 = (var82 < 0.0 ? -var82 : var82) <= 0.2;
        } else {
            var27 = true;
        }
        if (var27) {
            var var11: LevelMap = (this._level == null ? null : this._level.map);
            var11.addSpot(21, this.cx, this.cy);
            var var98: LevelMap = (this._level == null ? null : this._level.map);
            var98.addSpot(21, this.cx, this.cy + 1);
            var var108: LevelMap = (this._level == null ? null : this._level.map);
            var108.addSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = (this.variant == "" ? Assets.gameElements : Assets.common);
        var var50: String = (this.blood && Main.ME != null && Main.ME.options.noBlood == false ? this.get_bloodySprite() : this.get_normalSprite());
        this.initSprite(lib, var50, 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        var var26: Float;
        if (w2 < 0.0) {
            var26 = 0.0;
        } else {
            if (w2 > 1.0) {
                var26 = 1.0;
            } else {
                var26 = w2;
            }
        }
        var var59: Int = Std.int(var26 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        var var31: Float;
        if (x2 < 0.0) {
            var31 = 0.0;
        } else {
            if (x2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = x2;
            }
        }
        var var65: Int = var59 | Std.int(var31 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        var var37: Float;
        if (y2 < 0.0) {
            var37 = 0.0;
        } else {
            if (y2 > 1.0) {
                var37 = 1.0;
            } else {
                var37 = y2;
            }
        }
        var var72: Int = var65 | Std.int(var37 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        var var42: Float;
        if (z2 < 0.0) {
            var42 = 0.0;
        } else {
            if (z2 > 1.0) {
                var42 = 1.0;
            } else {
                var42 = z2;
            }
        }
        super.colorize(var72 | Std.int(var42 * 255.0 + 0.499) & 16777215, 0.3);
        var spr2: HSprite = this.spr;
        spr2.rotation = this.ang;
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
        var viewport2: Viewport = this._level.viewport;
        var var40: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var var23: Bool;
        if (((viewport2.wid >> 1) + 48 : Float) >= (var40 < 0.0 ? -var40 : var40)) {
            var var57: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var23 = (var57 < 0.0 ? -var57 : var57) <= ((viewport2.hei >> 1) + 48 : Float);
        } else {
            var23 = false;
        }
        if (var23) {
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
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var15: Float = Math.cos(this.ang - 1.57);
        var var7: Int = cx2 + Std.int((var15 > 0.0 ? var15 + 0.5 : (var15 < 0.0 ? var15 - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var var24: Float = Math.sin(this.ang - 1.57);
        map2.removeSpot(13, var7, cy2 + Std.int((var24 > 0.0 ? var24 + 0.5 : (var24 < 0.0 ? var24 - 0.5 : 0.0))));
    }

    public override function onTouch(e: Entity): Void {
        var var25: Bool;
        var dmg: Float;
        var cd: Float;
        var a: tool.atk.AttackData;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var410: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var414: LibGroup;
        var var417: FrameData;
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
            var var17: en.Mob = (cast e : en.Mob);
            if (var17._infos == null) {
                var17._infos = Data.mob.byId.get(var17.type);
            }
            var25 = cast(var17._infos.props.insensitiveSpike, Bool);
        } else {
            var25 = false;
        }
        if (var25) {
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
        var var320: Float = this.ang;
        while (var320 < -3.141592653589793) {
            var320 += 6.283185307179586;
        }
        while (var320 > 3.141592653589793) {
            var320 -= 6.283185307179586;
        }
        var var328: Float = -3.14;
        while (var328 < -3.141592653589793) {
            var328 += 6.283185307179586;
        }
        while (var328 > 3.141592653589793) {
            var328 -= 6.283185307179586;
        }
        var var334: Float = var320 - var328;
        while (var334 < -3.141592653589793) {
            var334 += 6.283185307179586;
        }
        while (var334 > 3.141592653589793) {
            var334 -= 6.283185307179586;
        }
        a.setTag(9, (var334 < 0.0 ? -var334 : var334) > 0.2);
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
                var spr2: HSprite = this.spr;
                var bloodySprite: String = this.get_bloodySprite();
                                spr2.set(null, bloodySprite);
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
        var spr2: HSprite = this.spr;
        var var19: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang + 1.57) * 24.0 * 0.5;
        var var37: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang + 1.57) * 24.0 * 0.5;
        spr2.x = var19;
        spr2.y = var37;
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
