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
        var spr: HSprite = this.spr;
                spr.set(null, "nucleus");
        this.sprScaleX = this.sprScaleY = 0.7;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | color2;
        sprColor.x = (n >> 16 & 255) / 255.0;
        sprColor.y = (n >> 8 & 255) / 255.0;
        sprColor.z = (n & 255) / 255.0;
        sprColor.w = (n >>> 24) / 255.0;
        var color3: Int = this.color;
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1.canBeHitBy(this)) {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= r * r;
            } else {
                flag = false;
            }
            if (flag) {
                this.atk.addTag(9);
                tool.atk.AttackUtils.hit(this.atk, e1);
                if (this.atk.isSuccess()) {
                    var dir: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e1.bump(dir * 0.3, -0.2, null);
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
