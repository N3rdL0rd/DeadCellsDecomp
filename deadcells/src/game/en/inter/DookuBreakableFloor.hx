// This file has been completely decompiled.
package en.inter;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DookuBreakableFloor extends en.inter.FloatingPlatform {
    @:generated public static var __eclids: Array<Int> = [24137, 35390, 47977, 38538];

    @:s public var killRespawnOffset: Int = 20;
    @:s public var respawnTimeBase: Int = 7;
    @:s public var savedSnappeds: Array<Entity>;
    public var targetTween: Tween;
    public var brightLerp: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, spawnYOffset: Null<Int> = 0, waitTime: Null<Float> = 0.0) {
        super(lvl, x, y, customId, 3.0);
        if (customId == "platformCenter") {
            super.initSize(3, 10, 3, 2);
        }
        if (customId == "platformLeft" || customId == "platformRight") {
            super.initSize(3, 8, 2, 2);
        }
        if (customId == "platformTemporaryLittle") {
            super.initSize(2, 4, 1, 2);
        }
        if (customId == "platformTemporaryMedium") {
            super.initSize(2, 6, 1, 2);
        }
        if (customId == "platformTemporaryBig") {
            super.initSize(2, 8, 1, 2);
        }
        if (spawnYOffset != 0) {
            super.clearCol();
            this.cy += cast(spawnYOffset, Int);
        }
        if (waitTime != (cast 0)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(786432000, cast(waitTime, Float) * this.cd.baseFps, false);
        }
        this.savedSnappeds = new Array();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.blendMode = h2d.BlendMode.None;
    }

    public function target(duration: Float): Void {
        super.setAsNotAStablePos(true);
        this.targetTween = this.tw.create_(function(): Dynamic { return this.brightLerp; }, function(value: Dynamic): Void {
            this.brightLerp = cast(value, Float);
        }, (0 : Float), 0.8, null, duration * 0.9 * 1000.0);
    }

    public function killPf(overrideRespawnTime: Null<Float>, variance: Int = 2, force: Bool = false): Void {
        if ((this._level.game.hero == null || this.cd.fastCheck.exists(834666496)) && !force) {
            return;
        }
        var snappeds2: Array<Entity> = cast this.snappeds;
        for (e in snappeds2) {
            if (e == null) {
                break;
            }
            if (Std.is(e, en.inter.DarknessRemover)) {
                this.savedSnappeds.push(e);
                e.disableAllPhysics(true);
                e.setPosCase(e.cx, 0, e.xr, cast 1);
            }
        }
        var respawnTime: Float = 1.0;
        if (overrideRespawnTime != null) {
            respawnTime = cast(overrideRespawnTime, Float) + Std.random(variance);
        } else {
            respawnTime = this.respawnTimeBase + Std.random(variance);
        }
        this._level.fx.wallFragmentExplosion(super.get_pfCenterX(), super.get_rFootY(), super.get_rFootY() + 1.0, 1997013);
        this._level.fx.stoneExplosion(super.get_pfCenterX(), super.get_rFootY(), 120.0, 1841690, null, null);
        this._level.fx.dispShockWave(super.get_pfCenterX(), super.get_rFootY(), 120.0, null, null);
        this._level.fx.shockwave(super.get_pfCenterX(), super.get_rFootY(), 120.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_platform_destroyed.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        super.clearCol();
        super.setAsNotAStablePos(true);
        this.enabled = false;
        this.spr.set_visible(false);
        super.setPosCase(this.cx, this.cy + this.killRespawnOffset, null, null);
        if (this.targetTween != null) {
            this.targetTween.endWithoutCallbacks();
        }
        this.targetTween = null;
        this.brightLerp = 0.0;
        var sprColor: h3d.Vector = this.spr.color;
        var var100: Null<Float> = 1.0;
        if (var100 == null) {
            var100 = 1.0;
        }
        var var110: Int = Std.int(cast(var100, Float) * 255.0) << 24 | 16777215;
        sprColor.x = (var110 >> 16 & 255) / 255.0;
        sprColor.y = (var110 >> 8 & 255) / 255.0;
        sprColor.z = (var110 & 255) / 255.0;
        sprColor.w = (var110 >>> 24) / 255.0;
        if (respawnTime != 0.0) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(834666496, respawnTime * this.cd.baseFps, false);
        } else {
            this.respawn();
        }
        for (pf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)) {
            if (pf.enabled) {
                return;
            }
        }
        var middlePF: en.inter.DookuBreakableFloor = (pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)[1];
        var middlePFCd: tool.Cooldown = middlePF.cd;
        middlePFCd._unsetK(834666496);
        middlePF.respawn();
    }

    public function respawn(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1623195648, 3.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(834666496);
        super.setAsNotAStablePos(false);
        this.enabled = true;
        this.spr.set_visible(true);
        for (e in this.savedSnappeds) {
            if (e != null) {
                e.enableAllPhysics();
                e.cy = super.get_floorY() - 1;
                e.yr = this.yr;
            }
        }
    }

    public function laserImpactFeedback(): Void {
        this._level.fx.dispShockWave(super.get_pfCenterX(), super.get_rFootY(), 120.0, null, null);
        this._level.fx.shockwave(super.get_pfCenterX(), super.get_rFootY(), 120.0);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "respawn") {
            this.respawn();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.targetTween != null) {
            var brightLerp2: Float = this.brightLerp;
            var var7: Float = 16777215 >>> 16;
            var var8: Float = var7 + ((0 >>> 16) - var7) * brightLerp2;
            var var31: Float = 16777215 >>> 8 & 255;
            var var10: Float = var31 + ((0 >>> 8 & 255) - var31) * brightLerp2;
            var var42: Float = 16777215 & 255;
            var var12: Float = var42 + ((0 & 255) - var42) * brightLerp2;
            var var69: Int = Std.int((var8 > 0.0 ? var8 + 0.5 : (var8 < 0.0 ? var8 - 0.5 : 0.0))) << 16 | Std.int((var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0))) << 8 | Std.int((var12 > 0.0 ? var12 + 0.5 : (var12 < 0.0 ? var12 - 0.5 : 0.0)));
            var sprColor: h3d.Vector = this.spr.color;
            var var17: Null<Float> = 1.0;
            if (var17 == null) {
                var17 = 1.0;
            }
            var var78: Int = Std.int(cast(var17, Float) * 255.0) << 24 | var69;
            sprColor.x = (var78 >> 16 & 255) / 255.0;
            sprColor.y = (var78 >> 8 & 255) / 255.0;
            sprColor.z = (var78 & 255) / 255.0;
            sprColor.w = (var78 >>> 24) / 255.0;
            super.addForce(Math.random() * 0.06 * (Std.random(2) * 2 - 1));
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.targetTween != null) {
            this.targetTween.endWithoutCallbacks();
        }
    }

    public function targetedOrBroken(): Bool {
        if (this.targetTween == null) {
            return this.cd.fastCheck.exists(834666496);
        }
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DookuBreakableFloor.__eclids;
    }
}
