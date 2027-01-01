// This file has been completely decompiled.
package en;

import shader.NormalMap;

class SuspendedWeight extends Entity {
    @:generated public static var __eclids: Array<Int> = [39158, 38538];

    @:s public var bounces: Int;
    @:s public var rot: Float;
    @:s public var scaleFade: Float;
    @:s public var source: Entity;
    @:s public var weightName: String;
    @:s public var canHit: Bool = false;
    @:s public var detached: Bool = false;
    @:s public var triggered: Bool = false;
    @:s public var alreadyHitEntities: Array<Int>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, _source: Entity) {
        super(lvl, cx, cy);
        this.bounces = 2 + Std.random(2);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.weightName = "BoxWeight";
        var rand: Int = Std.random(3);
        if (rand == 0) {
            this.weightName = "cage";
            this.radius = 72.0;
            this.hei = 132.0;
        } else if (rand == 1) {
            this.weightName = "fishBag";
            this.radius = 48.0;
            this.hei = 127.19999999999999;
        } else {
            this.weightName = "BoxWeight";
            this.radius = 48.0;
            this.hei = 97.19999999999999;
        }
        this.gravity *= 1.5;
        this.baseWeight = 999.0;
        this.source = _source;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2.setF("delayGrav", Math.random() * 0.3 * cd3.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        cd4.setF("alive", (10.0 + Math.random() * 5.0) * cd5.baseFps, false);
        this.detectsWater = false;
    }

    public function overrideSource(_source: Entity): Void {
        this.source = _source;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        var weightName: String = this.weightName;
        switch (weightName) {
            case "BoxWeight":
                super.initSprite(Assets.gameElements, this.weightName, 0.51, 0.89, Const.DP_ROOM_MAIN, null, null, null);
            case "cage":
                super.initSprite(Assets.gameElements, this.weightName, 0.5, 0.95, Const.DP_ROOM_MAIN, null, null, null);
            case "fishBag":
                super.initSprite(Assets.gameElements, this.weightName, 0.525, 0.935, Const.DP_ROOM_MAIN, null, null, null);
            default:
                throw "not existing weightName";
        }
        this.nrmShader = new NormalMap(this.spr.lib.getNormalMapFromSprite(this.spr));
        (cast this.spr.addShader(this.nrmShader) : NormalMap);
        this.spr.blendMode = h2d.BlendMode.None;
    }

    public function trigger(): Void {
        this.triggered = true;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        this.alreadyHitEntities = null;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.canHit) {
            var flag: Bool;
            if (this.alreadyHitEntities != null) {
                var uid: Int = e.__uid;
                var n: Int = -1;
                var n2: Int = -1;
                for (alreadyHitEntity in this.alreadyHitEntities) {
                    n2++;
                    if (alreadyHitEntity == uid) {
                        n = n2;
                        break;
                    }
                }
                flag = n >= 0;
            } else {
                flag = false;
            }
            if (flag) {
                return;
            }
            var a: tool.atk.AttackData;
            if (e._team == this._level.teamMob && Std.is(e, en.Mob)) {
                var value: Float = Const.rollRange([30.0]);
                a = tool.atk.AttackUtils.createFromHeroAndHit(this, value, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast Const.value0("BrokenGroundStun"));
                }
            } else {
                if (this.source != null && Std.is(this.source, en.Mob) && Std.is(e, en.Hero)) {
                    var value9: Float = Const.rollRange([10.0]);
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, value9, null, e);
                }
            }
            if (Std.is(e, en.inter.BreakableTile)) {
                var value17: Float = Const.rollRange([30.0]);
                a = tool.atk.AttackUtils.createFromMobAndHit(this, value17, null, e);
                (cast e : en.inter.BreakableTile).applyAttackResult(a);
                this._level.fx.simpleSmoke((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1447446);
            }
            if (this.alreadyHitEntities == null) {
                this.alreadyHitEntities = ([] : Array<Int>);
            }
            this.alreadyHitEntities.push(e.__uid);
        }
    }

    public override function onTouchGround(): Void {
        if (this.bounces > 0) {
            this.dy = -this.dy * (0.3 + Math.random() * 0.3);
            if (!this.cd.hasSetF("bounceOnce", 99999.0 * this.cd.baseFps, false)) {
                this.dx += (0.03 + Math.random() * 0.22) * (Std.random(2) * 2 - 1);
            } else {
                this.dx += (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
            }
            this.frict = 0.7;
            if (this.weightName == "cage") {
                this._level.lAudio.playEvent(hxd.Res.sfx.env.lighthouse_weight_landing_metal, 0.8, null, null);
            } else {
                if (this.weightName == "fishBag") {
                    this._level.lAudio.playEvent(hxd.Res.sfx.env.lighthouse_weight_landing_wet, 0.8, null, null);
                } else {
                    this._level.lAudio.playEvent(hxd.Res.sfx.env.lighthouse_weight_landing, 0.8, null, null);
                }
            }
            this._level.fx.etheralDoorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 6702080, 2.0, null);
            this._level.fx.etheralDoorExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -1, 6702080, 2.0, null);
        } else {
            this.dy = 0.0;
        }
        this.bounces--;
        if (this.bounces == 0) {
            this.canHit = false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!(Math.abs(this.dx) + Math.abs(this.dy) < 0.3) && this.triggered != false) {
            this.canHit = true;
        } else {
            this.canHit = false;
        }
        this.hasGravity = !this.cd.has("delayGrav") && this.detached;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SuspendedWeight.__eclids;
    }
}
