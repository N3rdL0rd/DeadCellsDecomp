// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class DookuExplosiveFireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [57391, 1428, 38538];

    @:s public var color: Int;
    @:s public var scaleM: Float;
    @:s public var explosionRadius: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, delay: Float, c: Int, scaleMultiplier: Float = 0.0) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.scaleM = scaleMultiplier;
        this.radius = 6.0;
        this.explosionRadius = 2.9;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1551892480, delay * this.cd.baseFps, false);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "nucleus");
        this.sprScaleX = this.sprScaleY = 0.7;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var109: Int = Std.int(cast(var32, Float) * 255.0) << 24 | color2;
        sprColor.x = (var109 >> 16 & 255) / 255.0;
        sprColor.y = (var109 >> 8 & 255) / 255.0;
        sprColor.z = (var109 & 255) / 255.0;
        sprColor.w = (var109 >>> 24) / 255.0;
        var color3: Int = this.color;
        var var136: Null<Float> = cast 2;
        if (var136 == null) {
            var136 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(var136, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "explode") {
            this.explode();
        }
    }

    public function explode(): Void {
        var r: Float = this.explosionRadius * 24.0;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 16711680, 10027008);
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.1, 0.1);
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var80: tool.Team = this._team;
            e = var80.opponentsIterator.reset(var80);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var30: Bool;
            if (e1.canBeHitBy(this)) {
                var var86: Float;
                if (e1 == null) {
                    var86 = 99999.0;
                } else {
                    var var92: Float;
                    var92 = (this.cx + this.xr) * 24.0;
                    var var101: Float;
                    var101 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var107: Float;
                    var107 = (e1.cx + e1.xr) * 24.0;
                    var var115: Float;
                    var115 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var86 = (var92 - var107) * (var92 - var107) + (var101 - var115) * (var101 - var115);
                }
                var30 = var86 <= r * r;
            } else {
                var30 = false;
            }
            if (var30) {
                this.atk.addTag(9);
                tool.atk.AttackUtils.hit(this.atk, e1);
                if (this.atk.isSuccess()) {
                    var var127: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e1.bump(var127 * 0.3, -0.2, null);
                }
            }
        }
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var self: DookuExplosiveFireBall = this;
        super.fixedUpdate();
        self.sprScaleX = self.sprScaleY = (self.sprScaleX + self.sprScaleY) * 0.5 + this.scaleM;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.dookuMagicBall(this, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), this.color, false, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuExplosiveFireBall.__eclids;
    }

    public override dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
        e.setAffectS(6, 0.1);
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }
}
