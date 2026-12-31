// This file has been completely decompiled.
package en.mob.boss.death;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DeathSickle extends Entity {
    @:generated public static var __eclids: Array<Int> = [6565, 38538];

    @:s public var move: tool.mv.MvFly;
    @:s public var target: Entity;
    @:s public var baseSpeed: Float = 0.2;
    @:s public var speedMul: Float = 1.0;

    public function new(lvl: pr.Level, x: Float, y: Float, parent: en.Mob, target: Entity) {
        super(lvl, 0, 0);
        this.target = target;
        this.parent = parent;
        this.radius = 19.200000000000003;
        super.set_team(parent._team);
        super.disableAllPhysics();
        super.setPosPixel(x, y);
        this.frict = 1.0;
        this.move = new tool.mv.MvFly(this);
        this.move.speed = this.baseSpeed * this.speedMul;
        this.move.onTargetReached = function() {
        this.move.stop();
        this.dx = 0.0;
        this.dy = 0.0;
        var arg0Cd: tool.Cooldown = this.cd;
        var arg0Cd2: tool.Cooldown = this.cd;
        arg0Cd._setF(748683264, (0.8 + Math.random() * 0.8) * arg0Cd2.baseFps, false);
    };
        var cd2: tool.Cooldown = this.cd;
        var cd2b: tool.Cooldown = this.cd;
        cd2._setF(750780416, cd2b.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var cd3b: tool.Cooldown = this.cd;
        cd3._setF(748683264, (1.1 + Math.random() * 0.19999999999999996) * cd3b.baseFps, false);
        this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/purpleDLC_Death_scytheSmall_spawn.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
    }

    public override function init(): Void {
        super.init();
        if (this.cd.fastCheck.exists(750780416)) {
            this.spr.alpha = 0.0;
            super.set_sprAlpha(0.0);
            var tw = this.tw;
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(750780416);
            var _tween: Tween = tw.create_(function(): Dynamic {
                return this.sprAlpha;
            }, function(_setV: Dynamic): Void {
                this.set_sprAlpha(cast(_setV, Float));
            }, null, 1.0, TType.TEaseOut, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps * 1000.0);
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AdeleSytheProjectile.atlas");
        var var6: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.initSprite(get2, "lanceFaux", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AdeleSytheProjectile0_n.png", hxd.res.Image) : hxd.res.Image)));
        var setFrame2: AnimManager = this.spr.get_anim().play("lanceFaux", null, null).loop(null).setFrame(Std.random((this.spr.lib.groups.get("lanceFaux") : LibGroup).anim.length - 1));
        var var54: Float = 0.8 + Math.random() * 0.3999999999999999;
        if (!setFrame2.destroyed && setFrame2.stack.length > 0) {
            setFrame2.stack[setFrame2.stack.length - 1].speed = var54;
        }
        var deathInf: Rows.MobRow = Data.mob.byId.get("Death");
        super.setGlowColor(cast(deathInf.glowInnerColor, Int), deathInf.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent == null || this.parent.life <= 0) {
            super.destroy();
        }
        if (this.move.hasTarget()) {
            this.move.update();
            return;
        }
        if (!this.cd.fastCheck.exists(748683264) && this.target != null && this.target.life > 0) {
            var target5: Entity = this.target;
            var target2: Entity = this.target;
            var toTarget: tool.FPoint = new tool.FPoint((target5.cx + target5.xr) * 24.0 - (this.cx + this.xr) * 24.0, (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
            toTarget.normalize();
            var move2: tool.mv.MvFly = this.move;
            var target3: Entity = this.target;
            var var64: Float = target3.cx + target3.xr;
            var toTargetX: Float = toTarget.x;
            var var70: Float = 2.5 + Math.random();
            var target4: Entity = this.target;
            move2.gotoPixel(var64 * 24.0 + toTargetX * var70 * 24.0, (target4.cy + target4.yr) * 24.0 - target4.hei * 0.5 + toTarget.y * (2.5 + Math.random()) * 24.0, true);
            return;
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var var43: Bool;
        if (e._targetable && super.isOpponent(e) && this.canHit(e)) {
            var cd2: tool.Cooldown = this.cd;
            var var26: Int = 402653184 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            var var11: Bool;
            if (cd2.fastCheck.exists(var26)) {
                var11 = true;
            } else {
                cd2._setF(var26, cdBaseFps, false);
                var11 = false;
            }
            var43 = !var11;
        } else {
            var43 = false;
        }
        if (var43) {
            var var46: Dynamic = 10;
            var var20: LevelMap = (this._level == null ? null : this._level.map);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var46, var20.mobDmgTier);
            tool.atk.AttackUtils.hit(atk, e);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.kill();
        this._level.fx.deathSickleDestroy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/purpleDLC_Death_scytheSmall_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "appearing") {
            super.set_targetable(true);
            this.hasEntityTouchChecks = true;
        }
    }

    public function canHit(e: Entity): Bool {
        if (!this.destroyed && e.canBeHitBy(this) && this.parent != null) {
            var parent2: Entity = this.parent;
            if (parent2.life > 0) {
                return !parent2.destroyed;
            }
            return false;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.DeathSickle.__eclids;
    }
}
