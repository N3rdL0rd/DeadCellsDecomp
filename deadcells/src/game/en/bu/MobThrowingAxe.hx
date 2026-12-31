// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MobThrowingAxe extends en.Bullet {
    public static var __eclids: Array<Int> = [55674, 1428, 38538];

    public var rot: Float;
    @:s public var rotDir: Int;
    @:s public var accel: Float;
    @:s public var comingBack: Bool;
    public var retinas: Array<HSprite>;

    public function new(from: en.Mob, atk: tool.atk.AttackData, throwDir: Int, dCase: Float) {
        super(from, atk, (throwDir == 1 ? 0.0 : 3.14), 0.5, null);
        this.comingBack = false;
        this.pierceCount += 999;
        this.radius = 19.200000000000003;
        this.maxDist = dCase * 24.0;
        this.accel = 0.05;
        this.frict = 0.94;
        this.hitFrequency = 0.1;
        this.autoSetDir = false;
        var dir: Int = (throwDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.rotDir = throwDir;
        this.switchToMagicOnPierce = false;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr: HSprite = this.spr;
        spr.set(null, "axe");
        this.rot = this.spr.rotation;
        var m: en.Mob = (cast this.parent : en.Mob);
        if (m._infos == null) {
            m._infos = Data.mob.byId.get(m.type);
        }
        var glowInnerColor: Null<Int> = m._infos.glowInnerColor;
        if (m._infos == null) {
            m._infos = Data.mob.byId.get(m.type);
        }
        super.setGlowColor(cast(glowInnerColor, Int), m._infos.glowOuterColor, null, null);
        var retinas: Array<HSprite> = ([] : Array<HSprite>);
        retinas[2] = cast null;
        this.retinas = retinas;
        for (i in 0...this.retinas.length) {
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var parent: Dynamic = null;
            var smooth: Null<Bool> = null;
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "axe", n);
            if (parent != null) {
                parent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (smooth != null) {
                e.smooth = smooth;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.scaleX = this.rotDir;
            e.alpha = 0.2 + 0.35 * (1.0 - i / (this.retinas.length - 1));
            e.blendMode = h2d.BlendMode.Add;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function onHitWall(): Void {
        if (this.comingBack && !this.cd.fastCheck.exists(-2078277632)) {
            super.block(false);
            return;
        }
        this.comeBack();
        this.dx = 0.0;
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_blade.wav", hxd.res.Sound); }) : hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, 0.5, null, null);
        while (true) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(cx2, cy2))) {
                break;
            }
            this.xr = (this.dir == -1 ? 0.9 : 0.1);
            this.cx += this.dir;
        }
    }

    public function comeBack(): Void {
        if (this.comingBack) {
            return;
        }
        var mob: en.bu.MobThrowingAxe = this;
        var dir: Int = (mob.dir * -1 >= 0 ? 1 : -1);
        if (mob.onDirChange != null && mob.dir != dir) {
            mob.onDirChange(dir);
        }
        @:bypassAccessor mob.dir = dir;
        var cd2: tool.Cooldown = mob.cd;
        cd2._setF(-2078277632, 0.25 * mob.cd.baseFps, false);
        this.comingBack = true;
    }

    public override function reachMaxDist(): Void {
        this.comeBack();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX = this.rotDir;
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var retina: HSprite;
            retina = this.retinas[i];
            retina.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            retina.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var retina2: HSprite;
            retina2 = this.retinas[i];
            retina2.rotation = this.rot - 3 * (i + 1) / this.retinas.length * this.rotDir;
        }
        var spr3: HSprite = this.spr;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.dx += this.dir * this.accel;
        var flag: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            flag = parent2.life > 0 && !parent2.destroyed;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && this.comingBack) {
            var parent3: Entity = this.parent;
            var value: Float;
            if (parent3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (parent3 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (parent3.cx + parent3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent3.cy + parent3.yr - 0.020833333333333332 * parent3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag2 = value <= 1.3;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.parent.isUnconscious()) {
            if (this.parent.affects[23].length <= 0) {
                (cast this.parent : en.mob.AxeThrower).onCatch(this);
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MobThrowingAxe.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
