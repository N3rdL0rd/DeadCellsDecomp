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
        cd2._setF(400556032, Math.random() * 0.3 * cd3.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        var cd5: tool.Cooldown = this.cd;
        cd4._setF(132120576, (10.0 + Math.random() * 5.0) * cd5.baseFps, false);
        this.detectsWater = false;
    }

    public function overrideSource(_source: Entity): Void {
        this.source = _source;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        var weightName2: String = this.weightName;
        switch (weightName2) {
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
            var var13: Bool;
            if (this.alreadyHitEntities != null) {
                var var6: Int;
                var6 = e.__uid;
                var var7: Int;
                var7 = -1;
                var var8: Int;
                var8 = -1;
                for (var10 in this.alreadyHitEntities) {
                    var8++;
                    if (var10 == var6) {
                        var7 = var8;
                        break;
                    }
                }
                var13 = var7 >= 0;
            } else {
                var13 = false;
            }
            if (var13) {
                return;
            }
            var a: tool.atk.AttackData;
            if (e._team == this._level.teamMob && Std.is(e, en.Mob)) {
                var var19: Array<Float>;
                var19 = [30.0];
                var rand: libs.Rand = null;
                var var60: Float;
                if (var19.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var60 = var19[0];
                    } else {
                        var var63: Float;
                        var63 = var19[0];
                        var var24: Float;
                        if (rand == null) {
                            var24 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var var73: Float;
                            var73 = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = var73;
                            var24 = 0.9 + ((Std.int(var73) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var var85: Float;
                        var85 = var63 * var24;
                        var var98: Float = (Type.typeof(var19[0]) == Type.ValueType.TInt ? Std.int((var85 > 0.0 ? var85 + 0.5 : (var85 < 0.0 ? var85 - 0.5 : 0.0))) : var85);
                        var60 = var98;
                    }
                } else {
                    if (rand == null) {
                        var var101: Float;
                        var101 = var19[0];
                        var var120: Float;
                        var120 = var19[1];
                        var60 = var101 + Math.random() * (var120 - var101);
                    } else {
                        var var117: Float;
                        var117 = var19[0];
                        var var125: Float;
                        var125 = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = var125;
                        var60 = var117 + (((Std.int(var125) & 1073741823) : Int) % 10007 / 10007.0) * (var19[1] - var117);
                    }
                }
                a = tool.atk.AttackUtils.createFromHeroAndHit(this, var60, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast 4);
                }
            } else {
                if (this.source != null && Std.is(this.source, en.Mob) && Std.is(e, en.Hero)) {
                    var var160: Array<Float>;
                    var160 = [10.0];
                    var rand: libs.Rand = null;
                    var var172: Float;
                    if (var160.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var172 = var160[0];
                        } else {
                            var var175: Float;
                            var175 = var160[0];
                            var var184: Float;
                            if (rand == null) {
                                var184 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var189: Float;
                                var189 = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = var189;
                                var184 = 0.9 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var202: Float;
                            var202 = var175 * var184;
                            var var218: Float = (Type.typeof(var160[0]) == Type.ValueType.TInt ? Std.int((var202 > 0.0 ? var202 + 0.5 : (var202 < 0.0 ? var202 - 0.5 : 0.0))) : var202);
                            var172 = var218;
                        }
                    } else {
                        if (rand == null) {
                            var var221: Float;
                            var221 = var160[0];
                            var var240: Float;
                            var240 = var160[1];
                            var172 = var221 + Math.random() * (var240 - var221);
                        } else {
                            var var237: Float;
                            var237 = var160[0];
                            var var245: Float;
                            var245 = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = var245;
                            var172 = var237 + (((Std.int(var245) & 1073741823) : Int) % 10007 / 10007.0) * (var160[1] - var237);
                        }
                    }
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, var172, null, e);
                }
            }
            if (Std.is(e, en.inter.BreakableTile)) {
                var var274: Array<Float>;
                var274 = [30.0];
                var rand: libs.Rand = null;
                var var286: Float;
                if (var274.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var286 = var274[0];
                    } else {
                        var var289: Float;
                        var289 = var274[0];
                        var var298: Float;
                        if (rand == null) {
                            var298 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var var303: Float;
                            var303 = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = var303;
                            var298 = 0.9 + ((Std.int(var303) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var var316: Float;
                        var316 = var289 * var298;
                        var var332: Float = (Type.typeof(var274[0]) == Type.ValueType.TInt ? Std.int((var316 > 0.0 ? var316 + 0.5 : (var316 < 0.0 ? var316 - 0.5 : 0.0))) : var316);
                        var286 = var332;
                    }
                } else {
                    if (rand == null) {
                        var var335: Float;
                        var335 = var274[0];
                        var var354: Float;
                        var354 = var274[1];
                        var286 = var335 + Math.random() * (var354 - var335);
                    } else {
                        var var351: Float;
                        var351 = var274[0];
                        var var359: Float;
                        var359 = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = var359;
                        var286 = var351 + (((Std.int(var359) & 1073741823) : Int) % 10007 / 10007.0) * (var274[1] - var351);
                    }
                }
                a = tool.atk.AttackUtils.createFromMobAndHit(this, var286, null, e);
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
            if (!this.cd._hasSetF(404750336, 99999.0 * this.cd.baseFps, false)) {
                this.dx += (0.03 + Math.random() * 0.22) * (Std.random(2) * 2 - 1);
            } else {
                this.dx += (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
            }
            this.frict = 0.7;
            if (this.weightName == "cage") {
                var audioRecv2 = this._level.lAudio;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playEvent((cast loader2.loadCache("sfx/env/lighthouse_weight_landing_metal.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
            } else {
                if (this.weightName == "fishBag") {
                    var audioRecv1 = this._level.lAudio;
                    var loader1: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv1.playEvent((cast loader1.loadCache("sfx/env/lighthouse_weight_landing_wet.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
                } else {
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/env/lighthouse_weight_landing.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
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
        this.hasGravity = !this.cd.fastCheck.exists(400556032) && this.detached;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SuspendedWeight.__eclids;
    }
}
