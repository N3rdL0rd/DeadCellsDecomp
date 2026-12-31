// This file has been completely decompiled.
package en.mob.boss.death;

import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class SoulOrb extends Entity {
    @:generated public static var __eclids: Array<Int> = [23627, 38538];

    @:s public var angOffset: Float;
    @:s public var speed: Float = 0.05;
    @:s public var curDist: Float = 3.0;
    @:s public var initPos: Bool = true;
    public var startX: Float;
    public var startY: Float;
    public var initPosRatio: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, death: en.mob.boss.death.Death, offset: Float) {
        super(lvl, x, y);
        this.parent = death;
        this.angOffset = offset;
        super.disableAllPhysics(true);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(757071872, 99999.0 * this.cd.baseFps, false);
    }

    public function get_parentDeath(): en.mob.boss.death.Death {
        return (cast this.parent : en.mob.boss.death.Death);
    }

    public override function init(): Void {
        var var7: Int;
        super.init();
        if (this.initPos) {
            var gameHero: en.Hero = this._level.game.hero;
            var parent2: Entity = this.parent;
            if (parent2 == null) {
                var7 = gameHero.dir;
            } else {
                var7 = ((parent2.cx + parent2.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var var38: Int = (var7 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var38) {
                this.onDirChange(var38);
            }
            @:bypassAccessor this.dir = var38;
            this.startX = this._level.game.hero.get_headX();
            this.startY = this._level.game.hero.get_headY() + 18.0;
            this.setPosPixel(this.startX, this.startY);
            super.updateLastSprPos();
            var _tween: Tween = this.tw.create_(function(): Dynamic {
                return this.initPosRatio;
            }, function(_setV: Dynamic): Void {
                this.initPosRatio = cast(_setV, Float);
            }, null, 1.0, TType.TEase, 1500.0);
            var initTw: Tween = _tween;
            _tween.onEnd = function() {
        this.initPos = false;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
        this.spr.get_anim().play("soulShard", null, null).loop(null);
    };
        } else {
            var curAng: Float = pr.Game.ME.ftime * this.speed + this.angOffset;
            var parentDeath: en.mob.boss.death.Death = this.get_parentDeath();
            var destX: Float = (parentDeath.cx + parentDeath.xr) * 24.0 + Math.cos(curAng) * this.curDist * 24.0;
            var parentDeath2: en.mob.boss.death.Death = this.get_parentDeath();
            var destY: Float = (parentDeath2.cy + parentDeath2.yr) * 24.0 - parentDeath2.hei * 0.5 + Math.sin(curAng) * this.curDist * 24.0;
            this.setPosPixel(destX, destY);
            super.updateLastSprPos();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "soulShard", 0.5, 1.0, null, false, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.8);
        if (this.initPos) {
            this.spr.get_anim().play("FXAtkDrain", null, null).play("FXAtkDrain_loop", 99999, true);
        } else {
            this.spr.get_anim().play("soulShard", null, null).loop(null);
        }
        super.set_easeSpritePos(true);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1604321280)) {
            return;
        }
        var curAng: Float = pr.Game.ME.ftime * this.speed + this.angOffset;
        var var26: Float = 1.0 - this.curDist / 3.0;
        var spiralLerpRatio: Float = (var26 > 0.0 ? var26 : 0.0);
        var parentDeath: en.mob.boss.death.Death = this.get_parentDeath();
        var var32: Float = (parentDeath.cx + parentDeath.xr) * 24.0;
        var destX: Float = var32 + (this.get_parentDeath().coreX() - var32) * spiralLerpRatio + Math.cos(curAng) * this.curDist * 24.0;
        var parentDeath2: en.mob.boss.death.Death = this.get_parentDeath();
        var var49: Float = (parentDeath2.cy + parentDeath2.yr) * 24.0 - parentDeath2.hei * 0.5;
        var destY: Float = var49 + (this.get_parentDeath().coreY() - var49) * spiralLerpRatio + Math.sin(curAng) * this.curDist * 24.0;
        if (this.initPos) {
            this.setPosPixel(this.startX + (destX - this.startX) * this.initPosRatio, this.startY + (destY - this.startY) * this.initPosRatio);
        } else {
            this.setPosPixel(destX, destY);
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        var spr2: HSprite = this.spr;
        var targetSprPosX: Float = super.get_targetSprPosX();
        var targetSprPosY: Float = super.get_targetSprPosY();
        spr2.x = targetSprPosX;
        spr2.y = targetSprPosY;
    }

    public function startSpiral(duration: Float): Void {
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return this.curDist;
        }, function(_setV: Dynamic): Void {
            this.curDist = cast(_setV, Float);
        }, null, 0.0, TType.TElasticEnd, duration * 1000.0);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.SoulOrb.__eclids;
    }
}
