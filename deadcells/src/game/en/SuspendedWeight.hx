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
                var uid: Int;
                uid = e.__uid;
                var n: Int;
                n = -1;
                var n2: Int;
                n2 = -1;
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
                var values: Array<Float>;
                values = [30.0];
                var rand: libs.Rand = null;
                var value: Float;
                if (values.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        value = values[0];
                    } else {
                        var value2: Float;
                        value2 = values[0];
                        var value3: Float;
                        if (rand == null) {
                            value3 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var seed: Float;
                            seed = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = seed;
                            value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var value4: Float;
                        value4 = value2 * value3;
                        var value5: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                        value = value5;
                    }
                } else {
                    if (rand == null) {
                        var value6: Float;
                        value6 = values[0];
                        var value7: Float;
                        value7 = values[1];
                        value = value6 + Math.random() * (value7 - value6);
                    } else {
                        var value8: Float;
                        value8 = values[0];
                        var seed2: Float;
                        seed2 = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = seed2;
                        value = value8 + (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0) * (values[1] - value8);
                    }
                }
                a = tool.atk.AttackUtils.createFromHeroAndHit(this, value, null, e);
                if (a.isSuccess()) {
                    e.setAffectS(8, cast 4);
                }
            } else {
                if (this.source != null && Std.is(this.source, en.Mob) && Std.is(e, en.Hero)) {
                    var values2: Array<Float>;
                    values2 = [10.0];
                    var rand: libs.Rand = null;
                    var value9: Float;
                    if (values2.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            value9 = values2[0];
                        } else {
                            var value10: Float;
                            value10 = values2[0];
                            var value11: Float;
                            if (rand == null) {
                                value11 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed3: Float;
                                seed3 = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed3;
                                value11 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value12: Float;
                            value12 = value10 * value11;
                            var value13: Float = (Type.typeof(values2[0]) == Type.ValueType.TInt ? Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) : value12);
                            value9 = value13;
                        }
                    } else {
                        if (rand == null) {
                            var value14: Float;
                            value14 = values2[0];
                            var value15: Float;
                            value15 = values2[1];
                            value9 = value14 + Math.random() * (value15 - value14);
                        } else {
                            var value16: Float;
                            value16 = values2[0];
                            var seed4: Float;
                            seed4 = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = seed4;
                            value9 = value16 + (((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0) * (values2[1] - value16);
                        }
                    }
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, value9, null, e);
                }
            }
            if (Std.is(e, en.inter.BreakableTile)) {
                var values3: Array<Float>;
                values3 = [30.0];
                var rand: libs.Rand = null;
                var value17: Float;
                if (values3.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        value17 = values3[0];
                    } else {
                        var value18: Float;
                        value18 = values3[0];
                        var value19: Float;
                        if (rand == null) {
                            value19 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var seed5: Float;
                            seed5 = (rand.seed * 16807.0) % 2147483647.0;
                            rand.seed = seed5;
                            value19 = 0.9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var value20: Float;
                        value20 = value18 * value19;
                        var value21: Float = (Type.typeof(values3[0]) == Type.ValueType.TInt ? Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) : value20);
                        value17 = value21;
                    }
                } else {
                    if (rand == null) {
                        var value22: Float;
                        value22 = values3[0];
                        var value23: Float;
                        value23 = values3[1];
                        value17 = value22 + Math.random() * (value23 - value22);
                    } else {
                        var value24: Float;
                        value24 = values3[0];
                        var seed6: Float;
                        seed6 = (rand.seed * 16807.0) % 2147483647.0;
                        rand.seed = seed6;
                        value17 = value24 + (((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0) * (values3[1] - value24);
                    }
                }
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
