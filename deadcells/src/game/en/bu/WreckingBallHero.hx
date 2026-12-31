// This file has been completely decompiled.
package en.bu;

import libs.Process;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_8858;

class WreckingBallHero extends en.Bullet {
    public static var __eclids: Array<Int> = [54422, 1428, 38538];

    public var fromWeapon: tool.weap.WreckingBall;
    public var isGoingBackToHero: Bool;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;
    public var enemiesKilled: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, fromWeapon: tool.weap.WreckingBall, scale: Float, _isGoingBackToHero: Bool, innerColor: Int, outerColor: Int) {
        super(from, atk, 0.0, cast 0, null);
        this.fromWeapon = fromWeapon;
        this.sprScaleY = scale;
        this.sprScaleX = scale;
        this.setGoingBackToHero(_isGoingBackToHero);
        this.switchToMagicOnPierce = false;
        this.pierceCount += 99999;
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.enemiesKilled = 0;
    }

    public function setGoingBackToHero(_isGoingBackToHero: Bool): Void {
        this.isGoingBackToHero = _isGoingBackToHero;
        this.ignoreWalls = _isGoingBackToHero;
        this.ignoreOneWays = _isGoingBackToHero;
        var var2: Float = (_isGoingBackToHero ? 99999.0 : cast 11);
        this.maxDist = var2 * 24.0;
    }

    public function shootAtAngle(shootX: Float, shootY: Float, ang: Float, spd: Float): Void {
        super.initOrigin(shootX + Math.cos(ang) * 15.0, shootY + Math.sin(ang) * 15.0);
        this.dx = Math.cos(ang) * 0.9 * spd;
        this.dy = Math.sin(ang) * 0.9 * spd;
        super.enableDefaultGravity(null);
        this.isHeavy = true;
        this.ignoreWalls = false;
        this.ignoreOneWays = false;
    }

    public function setPosFluid(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "ServanteBall");
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
        var var101: Null<Float> = 2.0;
        if (var101 == null) {
            var101 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1161471, 1.2 * cast(var101, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function hasAmmoToRetrieve(): Bool {
        if (super.hasAmmoToRetrieve()) {
            return !this.destroyed;
        }
        return false;
    }

    public override function createAmmoDrop(): en.loot.Ammo {
        var ammo: en.bu.WreckingBallHeroAmmo;
        if (this.fromWeapon != null && !this.isGoingBackToHero) {
            ammo = new en.bu.WreckingBallHeroAmmo(this._level, this.cx, this.cy, this.itemAmmoRef, this.fromWeapon, this.glowInnerColor, this.glowOuterColor);
            ammo.init();
            this.ammoDropped = true;
            var ammoCd: tool.Cooldown = ammo.cd;
            ammoCd._setF(371195904, 99999.0 * ammo.cd.baseFps, false);
        } else {
            return null;
        }
        return ammo;
    }

    public override function onHitWall(): Void {
        super.onHitWall();
        this.doGroundShake();
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.doGroundShake();
    }

    public function doGroundShake(): Void {
        this._level.viewport.bumpAng(-Math.PI * 0.5, cast 1);
        this._level.viewport.shakeS(0.3, 0.7, 0.3);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventOn((cast loader.loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, null);
        this._level.fx.groundStones((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, 0.9);
    }

    public override function createFakeBulletSprite(): HSprite {
        var s: HSprite = super.createFakeBulletSprite();
        var assetsGameElements: SpriteLib = Assets.gameElements;
                s.set(assetsGameElements, "ServanteBallNoGlow");
        return s;
    }

    public override function attachFakeBulletBounce(): Void {
        var s: HSprite = this.createFakeBulletSprite();
                var sdx: Float = this.dir * (2.5 + Math.random() * 2.5);
                var sdy: Float = -(3.0 + Math.random() * 2.0);
                var sdr: Float = (this.dir * (0.5 + Math.random() * 0.19999999999999996) : Float);
        var t: Float = 60.0 * (0.4 + Math.random() * 0.19999999999999996);
        this._level.game.createChildProcess(function(__lam0: Process): Void {
            if (s.destroyed) {
                __lam0.destroyed = true;
            }
            var var14: HSprite = s;
            var var18: Float = var14.rotation + sdr * this.get_tmod();
            var14.rotation = var18;
            var var20: HSprite = s;
            var var32: Float = var20.x + sdx * this.get_tmod();
            var20.x = var32;
            var var34: HSprite = s;
            var var46: Float = var34.y + sdy * this.get_tmod();
            var34.y = var46;
            sdy += 0.4 * this.get_tmod();
            sdx *= Math.pow(0.99, (this.get_tmod() : Float));
            sdy *= Math.pow(0.98, (this.get_tmod() : Float));
            sdr *= Math.pow(0.95, (this.get_tmod() : Float));
            t -= this.get_tmod();
            if (t <= 0.0) {
                s.alpha -= 0.03;
                if (s.alpha <= 0.0) {
                    __lam0.destroyed = true;
                }
            }
        }, function(_arg: Process) {
        if (s != null && s.parent != null) {
            s.parent.removeChild(s);
        }
    }, null);
    }

    public override function _isOnScreen(): Bool {
        if (this.parent != null) {
            return this.parent.isOnScreen;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.WreckingBallHero.__eclids;
    }
}
